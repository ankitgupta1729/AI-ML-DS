"""Real-time webcam face swap (same pipeline as 2.ipynb), shown in an OpenCV window.

Run from a terminal:
    python realtime_faceswap.py                          # default source photo, camera 0
    python realtime_faceswap.py --source faces/me_lookalike.jpg --camera 1

Press q (or Esc) in the window to quit, or close the window.
2.ipynb starts this script as a separate process for its "window" option, so a
problem with the window can never crash the notebook's kernel.
"""
import argparse
import platform
import sys
import threading
import time
from pathlib import Path

import cv2
import dlib
import numpy as np

HERE = Path(__file__).resolve().parent
PREDICTOR_PATH = HERE / "dataset" / "shape_predictor_68_face_landmarks.dat"

frontal_face_detector = dlib.get_frontal_face_detector()
frontal_face_predictor = None  # loaded in main()


# ---------------------------------------------------------------- camera
def camera_backend():
    """The most reliable OpenCV camera backend for this operating system."""
    system = platform.system()
    if system == "Darwin":
        return cv2.CAP_AVFOUNDATION
    if system == "Windows":
        return cv2.CAP_DSHOW          # opens much faster than the default MSMF backend
    return cv2.CAP_ANY


class CameraStream:
    """Reads frames in a background thread.

    cap.read() can block inside OpenCV's C++ code (camera busy, unplugged, or
    still starting). In a background thread that can never freeze the caller,
    and a stall is detected with a timeout instead of hanging forever.
    """

    def __init__(self, index=0):
        self.cap = cv2.VideoCapture(index, camera_backend())
        if not self.cap.isOpened():
            self.cap = cv2.VideoCapture(index)          # fall back to the default backend
        if not self.cap.isOpened():
            raise RuntimeError(
                f"Could not open camera {index}. Allow camera access for the app you run this from "
                "(macOS: System Settings > Privacy & Security > Camera; Windows: Settings > Privacy > Camera), "
                "close other apps that use the camera, or try another camera index.")
        self.frame, self.frame_id, self.stopped = None, 0, False
        self.lock = threading.Lock()
        self.thread = threading.Thread(target=self._reader, daemon=True)
        self.thread.start()

    def _reader(self):
        while not self.stopped:
            ret, frame = self.cap.read()
            if not ret:
                time.sleep(0.02)
                continue
            with self.lock:
                self.frame, self.frame_id = frame, self.frame_id + 1

    def read(self, last_id=0, timeout=5.0):
        """Wait for a frame newer than last_id. Returns (frame, id) or (None, last_id) on timeout."""
        deadline = time.time() + timeout
        while time.time() < deadline:
            with self.lock:
                if self.frame_id != last_id and self.frame is not None:
                    return self.frame.copy(), self.frame_id
            time.sleep(0.003)
        return None, last_id

    def release(self):
        self.stopped = True
        self.thread.join(timeout=2.0)
        self.cap.release()


# ---------------------------------------------------------------- face swap
def get_landmark_points(gray_image, face_rectangle):
    face_landmarks = frontal_face_predictor(gray_image, face_rectangle)
    return [(face_landmarks.part(n).x, face_landmarks.part(n).y) for n in range(68)]


def index_from_array(numpyarray):
    for n in numpyarray[0]:
        return int(n)
    return None


def face_yaw(points):
    """How far the head is turned sideways: nose tip vs. middle of the jaw, divided by face width.
    About 0 = looking at the camera; the sign tells the direction (the two directions have opposite signs)."""
    return (points[30][0] - (points[0][0] + points[16][0]) / 2) / max(points[16][0] - points[0][0], 1)


def load_source_both_ways(path):
    """The source photo prepared twice: as it is and mirrored left-right.
    swap_face() then uses, per frame, the version whose head turns the same way as the person in the frame."""
    image = cv2.imread(str(path))
    if image is None:
        raise FileNotFoundError(f"Could not read {path}")
    return [load_source(path, image), load_source(path, cv2.flip(image, 1))]


def load_source(path, image=None):
    """Source photo prepared once: image, 68 landmarks, triangles as landmark numbers."""
    if image is None:
        image = cv2.imread(str(path))
    if image is None:
        raise FileNotFoundError(f"Could not read {path}")
    gray = cv2.cvtColor(image, cv2.COLOR_BGR2GRAY)
    faces = frontal_face_detector(gray, 1)
    if len(faces) == 0:
        raise ValueError(f"No face found in {path}. Use a clear, front-facing photo.")
    face = max(faces, key=lambda r: r.width() * r.height())
    points = get_landmark_points(gray, face)
    points_array = np.array(points, np.int32)
    subdivisions = cv2.Subdiv2D(cv2.boundingRect(cv2.convexHull(points_array)))
    subdivisions.insert(points)
    triangles = []
    for t in np.array(subdivisions.getTriangleList(), dtype=np.int32):
        corners = [(t[0], t[1]), (t[2], t[3]), (t[4], t[5])]
        indices = [index_from_array(np.where((points_array == c).all(axis=1))) for c in corners]
        if None not in indices:
            triangles.append(indices)
    return image, points, triangles


def keep_own_mouth(swapped, original, landmark_points, face_width):
    # put the person's REAL mouth opening (teeth, tongue) from the webcam frame back on top of the swap.
    # landmarks 60-67 are the inner edge of the lips, so this area is exactly the mouth opening.
    inner_lips = cv2.convexHull(np.array(landmark_points[60:68], np.int32))
    mouth_mask = np.zeros(original.shape[:2], np.uint8)
    cv2.fillConvexPoly(mouth_mask, inner_lips, 255)
    grow = max(3, face_width // 40)                           # a bit bigger than the opening, scaled to the face
    mouth_mask = cv2.dilate(mouth_mask, np.ones((grow, grow), np.uint8))
    soft = cv2.GaussianBlur(mouth_mask, (0, 0), grow / 2).astype(np.float32)[..., None] / 255.0   # feathered edge
    return (original * soft + swapped * (1 - soft)).astype(np.uint8)


def swap_face(destination_image, source, keep_mouth=True):
    """source: one prepared source (from load_source) or a list of them (from load_source_both_ways)."""
    gray = cv2.cvtColor(destination_image, cv2.COLOR_BGR2GRAY)
    height, width, channels = destination_image.shape
    faces = frontal_face_detector(gray)
    if len(faces) == 0:
        return destination_image, 0
    face = max(faces, key=lambda r: r.width() * r.height())
    dest_points = get_landmark_points(gray, face)
    if isinstance(source, list):   # pick the version of the source photo turned the same way as this face
        yaw = face_yaw(dest_points)
        source = min(source, key=lambda s: abs(face_yaw(s[1]) - yaw))
    source_image, source_points, triangles = source
    dest_hull = cv2.convexHull(np.array(dest_points, np.int32))
    canvas = np.zeros((height, width, channels), np.uint8)

    for tri in triangles:
        src_pts = np.array([source_points[i] for i in tri], np.int32)
        (x, y, w, h) = cv2.boundingRect(src_pts)
        cropped_source = source_image[y:y + h, x:x + w]
        src_rel = np.float32(src_pts - [x, y])

        dst_pts = np.array([dest_points[i] for i in tri], np.int32)
        (x, y, w, h) = cv2.boundingRect(dst_pts)
        if x < 0 or y < 0 or x + w > width or y + h > height or w == 0 or h == 0:
            continue
        dst_rel = dst_pts - [x, y]
        tri_mask = np.zeros((h, w), np.uint8)
        cv2.fillConvexPoly(tri_mask, dst_rel, 255)

        matrix = cv2.getAffineTransform(src_rel, np.float32(dst_rel))
        warped = cv2.warpAffine(cropped_source, matrix, (w, h),
                                flags=cv2.INTER_LINEAR, borderMode=cv2.BORDER_REFLECT_101)
        warped = cv2.bitwise_and(warped, warped, mask=tri_mask)

        area = canvas[y:y + h, x:x + w]
        _, empty = cv2.threshold(cv2.cvtColor(area, cv2.COLOR_BGR2GRAY), 1, 255, cv2.THRESH_BINARY_INV)
        warped = cv2.bitwise_and(warped, warped, mask=empty)
        canvas[y:y + h, x:x + w] = cv2.add(area, warped)

    face_mask = np.zeros_like(gray)
    cv2.fillConvexPoly(face_mask, dest_hull, 255)
    without_face = cv2.bitwise_and(destination_image, destination_image, mask=cv2.bitwise_not(face_mask))
    with_face = cv2.add(without_face, canvas)
    holes = (face_mask > 0) & ~(cv2.cvtColor(canvas, cv2.COLOR_BGR2GRAY) > 0)
    with_face[holes] = destination_image[holes]
    if keep_mouth:
        with_face = keep_own_mouth(with_face, destination_image, dest_points, dest_points[16][0] - dest_points[0][0])

    (x, y, w, h) = cv2.boundingRect(dest_hull)
    if x <= 0 or y <= 0 or x + w >= width or y + h >= height:
        return with_face, len(faces)
    try:
        return cv2.seamlessClone(with_face, destination_image, face_mask,
                                 (x + w // 2, y + h // 2), cv2.NORMAL_CLONE), len(faces)
    except cv2.error:
        return with_face, len(faces)


def prepare_frame(frame, frame_width, mirror):
    scale = frame_width / frame.shape[1]
    if scale < 1:
        frame = cv2.resize(frame, None, fx=scale, fy=scale, interpolation=cv2.INTER_AREA)
    return cv2.flip(frame, 1) if mirror else frame


def open_video_writer(path, fps, size):
    """MP4 writer: H.264 ('avc1', plays in browsers/VS Code) if available, else 'mp4v'."""
    for codec in ("avc1", "mp4v"):
        writer = cv2.VideoWriter(str(path), cv2.VideoWriter_fourcc(*codec), fps, size)
        if writer.isOpened():
            return writer, codec
    raise RuntimeError(f"Could not create a video writer for {path}")


def draw_status(frame, faces, fps):
    text = f"faces: {faces}   fps: {fps:.1f}   (q = quit)"
    cv2.putText(frame, text, (10, 25), cv2.FONT_HERSHEY_SIMPLEX, 0.6, (0, 0, 0), 3)
    cv2.putText(frame, text, (10, 25), cv2.FONT_HERSHEY_SIMPLEX, 0.6, (255, 255, 255), 1)
    return frame


# ---------------------------------------------------------------- main loop
def main():
    global frontal_face_predictor
    parser = argparse.ArgumentParser(description="Real-time webcam face swap")
    parser.add_argument("--source", default=str(HERE / "faces" / "lookalike.jpg"), help="photo of the face to paste")
    parser.add_argument("--camera", type=int, default=0, help="camera index (0 = default webcam)")
    parser.add_argument("--video", default=None, help="use a video file instead of the webcam")
    parser.add_argument("--width", type=int, default=640, help="frames are resized to this width")
    parser.add_argument("--no-mirror", action="store_true", help="don't flip the image like a mirror")
    parser.add_argument("--no-own-mouth", action="store_true", help="don't keep your own teeth/mouth opening")
    parser.add_argument("--output", default=None, help="also save the swapped video to this .mp4 file")
    parser.add_argument("--max-seconds", type=float, default=None, help="stop automatically")
    parser.add_argument("--no-window", action="store_true", help="process without showing a window (testing)")
    args = parser.parse_args()

    if not PREDICTOR_PATH.exists():
        sys.exit(f"Missing {PREDICTOR_PATH}. Run the first cell of 2.ipynb to download it.")
    frontal_face_predictor = dlib.shape_predictor(str(PREDICTOR_PATH))
    source = load_source_both_ways(args.source)
    print(f"source: {Path(args.source).name} (+ mirrored) | triangles: {len(source[0][2])}", flush=True)

    video = cv2.VideoCapture(args.video) if args.video else None
    camera = None if video else CameraStream(args.camera)
    window = "14: Final Video"
    writer = None
    out_fps = (video.get(cv2.CAP_PROP_FPS) if video else 0) or 25
    frames, faces_seen, frame_id, fps = 0, 0, 0, 0.0
    start = last = time.perf_counter()
    try:
        while True:
            if video:
                ok, frame = video.read()
                if not ok:
                    break
            else:
                frame, frame_id = camera.read(frame_id, timeout=5.0)
                if frame is None:
                    print("The camera stopped delivering frames (is another app using it?).", flush=True)
                    break
            output, faces = swap_face(prepare_frame(frame, args.width, not args.no_mirror), source,
                                      keep_mouth=not args.no_own_mouth)
            faces_seen += faces > 0
            if args.output:
                if writer is None:
                    writer, _ = open_video_writer(args.output, out_fps, (output.shape[1], output.shape[0]))
                writer.write(output)
            now = time.perf_counter()
            fps = 1 / max(now - last, 1e-6) if frames == 0 else 0.9 * fps + 0.1 / max(now - last, 1e-6)
            last = now
            frames += 1
            if not args.no_window:
                cv2.imshow(window, draw_status(output, faces, fps))
                key = cv2.waitKey(1) & 0xFF
                if key in (ord("q"), 27):                          # q or Esc
                    break
                if cv2.getWindowProperty(window, cv2.WND_PROP_VISIBLE) < 1:   # window closed with X
                    break
            if args.max_seconds and now - start >= args.max_seconds:
                break
    except KeyboardInterrupt:
        pass
    finally:
        if camera:
            camera.release()
        if video:
            video.release()
        if writer:
            writer.release()
        if not args.no_window:
            cv2.destroyAllWindows()
            for _ in range(5):
                cv2.waitKey(1)                                     # lets macOS really close the window
    elapsed = time.perf_counter() - start
    print(f"frames: {frames} | frames with a face: {faces_seen} | average fps: {frames / max(elapsed, 1e-6):.1f}",
          flush=True)


if __name__ == "__main__":
    main()
