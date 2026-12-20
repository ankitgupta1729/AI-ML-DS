"""Small helpers for this OpenCV course, made to be used from a Jupyter notebook.

show_image(img, title)
    Shows an image (a BGR array from cv2.imread) in a real OpenCV window.

show_images({"title 1": img1, "title 2": img2, ...})
    Shows several images at once, each in its own window, placed side by side.

show_video(path, title)
    Plays a video file in a real OpenCV window at its normal speed.

select_roi(img, title)
    cv2.selectROI in a well-behaved window: drag a rectangle, press ENTER/SPACE,
    get (x, y, w, h) back. Closing the window cancels instead of hanging.

blur_explorer(img, kind="box")
    A window with sliders for the kernel size: drag them and watch the blur
    (box / gaussian / median) update live. Returns the last kernel size.

live_edges(source=0)
    Live Canny edge detection on a webcam (0) or a video file, in one window:
    original + three fixed threshold pairs + two slider-controlled panels.

blend_explorer(img1, img2)
    A window with alpha / beta / gamma sliders for cv2.addWeighted: watch two
    images blend live. Returns the last weights.

live_optical_flow(source=0)
    Live dense optical flow (Farneback) on a webcam (0) or a video file: frame with
    arrows, flow colours, and a motion mask, with a brightness-scale slider.
    flow_to_bgr(flow) and draw_flow_arrows(img, flow) are the drawing helpers it uses;
    they work in a notebook too (no window).

All of them open the window with cv2.imshow in a way that behaves well from a notebook
running in VS Code, especially on macOS:

* The window runs in a short-lived child process. The notebook kernel never
  becomes a GUI app, so no "Python" icon stays in the Dock and nothing is left
  frozen after the window closes.
* The window comes to the front with keyboard focus, so Esc works straight away.
* OpenCV's macOS window has no red close button. It gets one here.
* The window closes on Esc, on q, or on the close button.
* Large images and videos are scaled down to fit the screen. The pixels
  themselves are not changed, because the window has its own zoom.

Running this file directly is how the child process is started. You never need
to do that yourself.
"""

from __future__ import annotations

import json
import os
import subprocess
import sys
import tempfile
import time

import cv2
import numpy as np

ESC = 27


def show_image(img: np.ndarray, title: str = "Image", max_size: int = 1200) -> None:
    """Show `img` (a BGR array, as returned by cv2.imread) in an OpenCV window.

    Blocks until the window is closed with Esc, q or the close button.
    """
    if img is None:
        raise ValueError("img is None - cv2.imread probably could not find the file.")

    # Hand the exact array (any dtype/shape) to the child process through a temp .npy file.
    fd, path = tempfile.mkstemp(suffix=".npy")
    os.close(fd)
    try:
        np.save(path, img)
        _run_child("image", path, title, max_size)
    finally:
        os.remove(path)


def show_images(images: dict, max_size: int = 640, actual_size: bool = False) -> dict:
    """Show several images at once: {"window title": image, ...}.

    Each image gets its own window, and the windows are placed side by side
    (up to 3 per row), shrunk if needed so they all fit on the screen.
    With actual_size=True every image is shown at its real pixel size instead
    (1 image pixel = 1 screen pixel; only shrunk if it can't fit on the screen),
    and the windows overlap like a stack of photos, largest at the back.
    Esc or q closes all of them. The red button closes one
    window, and the call returns once every window is closed.
    """
    if not images:
        raise ValueError("images is empty - pass a dict like {'Original': img}.")
    for title, img in images.items():
        if img is None:
            raise ValueError(f"Image for window {title!r} is None.")

    fd, path = tempfile.mkstemp(suffix=".npz")
    os.close(fd)
    try:
        np.savez(path, *images.values())  # stored as arr_0, arr_1, ... in order
        return _run_child("images", path, json.dumps(list(images)), max_size, int(actual_size))
    finally:
        os.remove(path)


def show_video(path, title: str = "Video", max_size: int = 1200, speed: float = 1.0) -> dict:
    """Play the video file at `path` in an OpenCV window.

    Plays at the file's own frame rate (times `speed`). Blocks until the video
    ends or the window is closed with Esc, q or the close button.

    Returns a summary such as {"frames_shown": 479, "total_frames": 479, "stopped_by": "end"}.
    """
    path = os.fspath(path)
    if not os.path.isfile(path):
        raise FileNotFoundError(f"Video not found: {os.path.abspath(path)}")
    return _run_child("video", path, title, max_size, speed)


def select_roi(img: np.ndarray, title: str = "ROI selector",
               show_crosshair: bool = True, from_center: bool = False) -> tuple[int, int, int, int]:
    """Let the user drag a rectangle on `img` and return it as (x, y, w, h), like cv2.selectROI.

    Drag with the mouse, then press ENTER or SPACE to confirm. Press c (or close
    the window) to cancel, which returns (0, 0, 0, 0). Coordinates are always in
    pixels of the original `img`, even if the window had to be shrunk to fit the screen.
    """
    if img is None:
        raise ValueError("img is None - cv2.imread probably could not find the file.")
    fd, path = tempfile.mkstemp(suffix=".npy")
    os.close(fd)
    try:
        np.save(path, img)
        result = _run_child("roi", path, title, 0, int(show_crosshair), int(from_center))
    finally:
        os.remove(path)
    return tuple(result["roi"])


def blur_explorer(img: np.ndarray, kind: str = "box", ksize: tuple[int, int] = (5, 5),
                  max_ksize: int = 101, title: str | None = None) -> dict:
    """Open a window with kernel-size sliders and show the blurred image live.

    kind: "box" (cv2.blur), "gaussian" (cv2.GaussianBlur) or "median" (cv2.medianBlur).
    Gaussian and median need odd sizes, so even slider values are rounded up to the next odd number;
    median uses one size for both directions (only the width slider is shown).
    Close with Esc, q or the close button. Returns {"kind", "ksize", "stopped_by"}.
    """
    if img is None:
        raise ValueError("img is None - cv2.imread probably could not find the file.")
    if kind not in _BLURS:
        raise ValueError(f"kind must be one of {sorted(_BLURS)}")
    fd, path = tempfile.mkstemp(suffix=".npy")
    os.close(fd)
    try:
        np.save(path, img)
        title = title or f"{kind} blur explorer"
        return _run_child("blur", path, title, 0, kind, ksize[0], ksize[1], max_ksize)
    finally:
        os.remove(path)


_BLURS = {
    "box":      lambda im, w, h: cv2.blur(im, (w, h)),
    "gaussian": lambda im, w, h: cv2.GaussianBlur(im, (w, h), 0),
    "median":   lambda im, w, h: cv2.medianBlur(im, w),
}


def blend_explorer(img1: np.ndarray, img2: np.ndarray, alpha: float = 0.5, beta: float = 0.5,
                   gamma: float = 0, title: str = "blend explorer") -> dict:
    """Open a window with sliders for cv2.addWeighted(img1, alpha, img2, beta, gamma).

    alpha and beta go from 0.00 to 2.00 (slider steps of 0.01), gamma from -100 to +100.
    A "beta = 1 - alpha" switch keeps the two weights summing to 1, the classic cross-fade.
    Both images must have the same size and type. Close with Esc, q or the close button.
    Returns {"alpha", "beta", "gamma", "stopped_by"}.
    """
    for im in (img1, img2):
        if im is None:
            raise ValueError("An image is None - cv2.imread probably could not find the file.")
    if img1.shape != img2.shape or img1.dtype != img2.dtype:
        raise ValueError(f"Both images need the same size and type, got {img1.shape} and {img2.shape}.")
    fd, path = tempfile.mkstemp(suffix=".npz")
    os.close(fd)
    try:
        np.savez(path, img1, img2)
        return _run_child("blend", path, title, 0, alpha, beta, gamma)
    finally:
        os.remove(path)


def live_edges(source=0, pairs=((10, 100), (50, 150), (100, 200)),
               low: int = 50, high: int = 150, width: int = 480, title: str = "Live Canny edges") -> dict:
    """Show a live feed next to Canny edge maps, in a single window (2 x 3 grid).

    source: camera index (0 = built-in webcam) or a video file path (loops forever).
    pairs:  three (threshold1, threshold2) pairs shown side by side, like the lecture.
    low/high: start values of the two sliders, which drive the last two panels
              (plain Canny, and Canny after a 5x5 Gaussian blur).
    width:  width of each panel in pixels.
    Close with Esc, q or the close button. Returns {"frames", "low", "high", "stopped_by", ...}.
    """
    source = source if isinstance(source, int) else os.fspath(source)
    if not isinstance(source, int) and not os.path.isfile(source):
        raise FileNotFoundError(f"Video not found: {os.path.abspath(source)}")
    return _run_child("edges", str(source), title, width, json.dumps([list(p) for p in pairs]), low, high)


def live_optical_flow(source=0, width: int = 640, full_speed: int = 4,
                      title: str = "Dense optical flow") -> dict:
    """Live dense optical flow (Farneback) for a webcam or a video file, in one window.

    Panels: the frame with flow arrows | the flow as HSV colours | moving pixels (speed > 1 px/frame).
    source:     camera index (0 = built-in webcam) or a video file path (loops forever).
    width:      processing width in pixels (smaller = faster).
    full_speed: start value of the slider "full brightness at (px/frame)". 0 = min-max
                normalisation of every frame, as in the lecture.
    Close with Esc, q or the close button. Returns {"frames", "stopped_by", "full_speed", ...}.
    """
    source = source if isinstance(source, int) else os.fspath(source)
    if not isinstance(source, int) and not os.path.isfile(source):
        raise FileNotFoundError(f"Video not found: {os.path.abspath(source)}")
    return _run_child("flow", str(source), title, width, full_speed)


def flow_to_bgr(flow: np.ndarray, full_speed: float = 4.0) -> np.ndarray:
    """Colour-code a dense flow field: hue = direction, brightness = speed.

    full_speed: speed (pixels per frame) that becomes full brightness; faster is clipped.
                0 = scale each frame from its own min to max (the lecture's NORM_MINMAX).
    """
    mag, ang = cv2.cartToPolar(flow[..., 0], flow[..., 1])          # ang in radians, 0 .. 2*pi
    hsv = np.zeros((*flow.shape[:2], 3), np.uint8)
    hsv[..., 0] = (ang * 180 / np.pi / 2).astype(np.uint8)          # OpenCV hue is 0 .. 179
    hsv[..., 1] = 255
    if full_speed > 0:
        hsv[..., 2] = np.clip(mag / full_speed * 255, 0, 255).astype(np.uint8)
    else:
        hsv[..., 2] = cv2.normalize(mag, None, 0, 255, cv2.NORM_MINMAX).astype(np.uint8)
    return cv2.cvtColor(hsv, cv2.COLOR_HSV2BGR)


def draw_flow_arrows(img: np.ndarray, flow: np.ndarray, step: int = 16, scale: float = 3.0,
                     min_speed: float = 0.5) -> np.ndarray:
    """Draw one arrow every `step` pixels showing the flow (lengthened `scale` times)."""
    out = img.copy() if img.ndim == 3 else cv2.cvtColor(img, cv2.COLOR_GRAY2BGR)
    h, w = flow.shape[:2]
    for y in range(step // 2, h, step):
        for x in range(step // 2, w, step):
            fx, fy = flow[y, x]
            if fx * fx + fy * fy >= min_speed * min_speed:
                cv2.arrowedLine(out, (x, y), (int(x + fx * scale), int(y + fy * scale)),
                                (0, 255, 0), 1, cv2.LINE_AA, tipLength=0.3)
    return out


FARNEBACK = dict(pyr_scale=0.5, levels=3, winsize=15, iterations=3, poly_n=5, poly_sigma=1.2, flags=0)


def _run_child(mode: str, *args) -> dict:
    result = subprocess.run(
        [sys.executable, os.path.abspath(__file__), mode, *map(str, args)],
        stdout=subprocess.PIPE,  # the child reports back as one marked JSON line
        text=True,
        check=True,
    )
    # OpenCV may print its own messages (selectROI does), in any order, so look for our marker
    for line in reversed(result.stdout.splitlines()):
        if line.startswith(_RESULT_MARKER):
            return json.loads(line[len(_RESULT_MARKER):])
    return {}


_RESULT_MARKER = "CV_HELPERS_RESULT "


# --------------------------------------------------------------------------
# Everything below runs inside the child process.
# --------------------------------------------------------------------------

def _macos_fix_windows() -> None:
    """macOS only: hide the Dock icon, bring the window to the front, add a close button.

    Uses the Objective-C runtime through ctypes, so no extra packages are needed.
    """
    import ctypes
    import ctypes.util

    objc = ctypes.cdll.LoadLibrary(ctypes.util.find_library("objc"))
    objc.objc_getClass.restype = ctypes.c_void_p
    objc.sel_registerName.restype = ctypes.c_void_p

    def send(obj, selector, *args, restype=ctypes.c_void_p, argtypes=()):
        fn = ctypes.cast(
            objc.objc_msgSend,
            ctypes.CFUNCTYPE(restype, ctypes.c_void_p, ctypes.c_void_p, *argtypes),
        )
        return fn(obj, objc.sel_registerName(selector.encode()), *args)

    app = send(objc.objc_getClass(b"NSApplication"), "sharedApplication")
    # 1 = NSApplicationActivationPolicyAccessory: the app may show windows but gets no Dock icon.
    send(app, "setActivationPolicy:", 1, restype=ctypes.c_bool, argtypes=(ctypes.c_long,))
    # Take focus away from VS Code so key presses reach the window.
    send(app, "activateIgnoringOtherApps:", True, restype=None, argtypes=(ctypes.c_bool,))

    windows = send(app, "windows")
    for i in range(send(windows, "count", restype=ctypes.c_ulong)):
        win = send(windows, "objectAtIndex:", i, argtypes=(ctypes.c_ulong,))
        # Keep the window object alive after closing, so OpenCV can still query it.
        send(win, "setReleasedWhenClosed:", False, restype=None, argtypes=(ctypes.c_bool,))
        mask = send(win, "styleMask", restype=ctypes.c_ulong)
        # 2 = NSWindowStyleMaskClosable. OpenCV leaves it out, so there is no red button.
        send(win, "setStyleMask:", mask | 2, restype=None, argtypes=(ctypes.c_ulong,))
        send(win, "makeKeyAndOrderFront:", None, restype=None, argtypes=(ctypes.c_void_p,))


def _screen_area() -> tuple[int, int]:
    """Usable screen size (width, height) in window coordinates, without menu bar / Dock / taskbar."""
    try:
        if sys.platform == "darwin":
            import ctypes
            import ctypes.util

            class _Rect(ctypes.Structure):
                _fields_ = [("x", ctypes.c_double), ("y", ctypes.c_double),
                            ("w", ctypes.c_double), ("h", ctypes.c_double)]

            objc = ctypes.cdll.LoadLibrary(ctypes.util.find_library("objc"))
            objc.objc_getClass.restype = ctypes.c_void_p
            objc.sel_registerName.restype = ctypes.c_void_p
            send = objc.objc_msgSend
            screen = ctypes.cast(send, ctypes.CFUNCTYPE(ctypes.c_void_p, ctypes.c_void_p, ctypes.c_void_p))(
                objc.objc_getClass(b"NSScreen"), objc.sel_registerName(b"mainScreen"))
            rect = ctypes.cast(send, ctypes.CFUNCTYPE(_Rect, ctypes.c_void_p, ctypes.c_void_p))(
                screen, objc.sel_registerName(b"visibleFrame"))
            if rect.w > 0 and rect.h > 0:
                return int(rect.w), int(rect.h)
        elif sys.platform == "win32":
            import ctypes
            user32 = ctypes.windll.user32
            return user32.GetSystemMetrics(16), user32.GetSystemMetrics(17)  # full-screen client area
    except Exception:
        pass
    return 1920, 1040  # sensible fallback (e.g. Linux)


def _open_window(title: str, first_frame: np.ndarray, max_size: int,
                 position: tuple[int, int] | None = None, fix_mac: bool = True,
                 fit: tuple[int, int] | None = None, native: bool = False) -> tuple[int, int]:
    """Create a resizable window sized to fit the screen and show the first frame.

    `fit` = (width, height) the picture must fit inside; by default the whole screen.
    `native=True` shows the picture at its real pixel size (ignoring max_size).
    Returns the window's (width, height) on screen.
    """
    # WINDOW_NORMAL lets us size the window. KEEPRATIO keeps the picture from stretching.
    cv2.namedWindow(title, cv2.WINDOW_NORMAL | cv2.WINDOW_KEEPRATIO)
    h, w = first_frame.shape[:2]
    if fit is None:
        sw, sh = _screen_area()
        fit = (sw - 80, sh - 80)  # leave room for the title bar and a margin
    if native:
        # window sizes are in screen points; a Retina screen has 2 pixels per point
        scale = min(1.0 / _backing_scale(), fit[0] / w, fit[1] / h)
    else:
        scale = min(1.0, max_size / max(h, w), fit[0] / w, fit[1] / h)
    size = (int(w * scale), int(h * scale))
    cv2.imshow(title, first_frame)
    cv2.waitKey(1)  # let the window appear first...
    # ...then size and place it. On macOS the first imshow resets the window to the
    # image's own size, so resizing before it has no effect.
    cv2.resizeWindow(title, *size)
    if position is not None:
        cv2.moveWindow(title, *position)
    cv2.waitKey(1)

    if fix_mac:
        _apply_platform_fixes()
    return size


def _apply_platform_fixes() -> None:
    if sys.platform == "darwin":
        try:
            _macos_fix_windows()
        except Exception as exc:  # the window still works, just without the extras
            print(f"(macOS window tweaks skipped: {exc})", file=sys.stderr)


def _window_is_open(title: str) -> bool:
    try:
        return cv2.getWindowProperty(title, cv2.WND_PROP_VISIBLE) >= 1
    except cv2.error:  # some backends raise once the window is gone
        return False


def _close_windows() -> None:
    cv2.destroyAllWindows()
    cv2.waitKey(1)  # process the close event (needed on macOS)


def _run_image(img: np.ndarray, title: str, max_size: int) -> dict:
    _open_window(title, img, max_size)
    # Poll in small steps instead of waitKey(0). That way a click on the close
    # button is noticed too, not only a key press.
    while True:
        key = cv2.waitKey(50) & 0xFF
        if key in (ESC, ord("q")):
            stopped_by = "key"
            break
        if not _window_is_open(title):
            stopped_by = "closed"
            break
    _close_windows()
    return {"stopped_by": stopped_by}


def _run_images(images: list, titles: list, max_size: int, actual_size: bool = False) -> dict:
    if actual_size:
        return _run_images_actual(images, titles)
    # Lay the windows out in a grid (up to 3 per row) that fits on the screen.
    n = len(images)
    per_row = min(3, n)
    rows = -(-n // per_row)  # ceiling division
    screen_w, screen_h = _screen_area()
    margin, gap, title_bar = 20, 12, 32
    cell_w = (screen_w - 2 * margin - gap * (per_row - 1)) // per_row
    cell_h = (screen_h - 2 * margin - (gap + title_bar) * rows) // rows

    x, y, row_h = margin, margin, 0
    for i, (title, img) in enumerate(zip(titles, images)):
        if i and i % per_row == 0:  # start a new row
            x, y, row_h = margin, y + row_h + title_bar + gap, 0
        w, h = _open_window(title, img, max_size, position=(x, y), fix_mac=False, fit=(cell_w, cell_h))
        x += w + gap
        row_h = max(row_h, h)
    _apply_platform_fixes()  # once, after every window exists
    return _wait_for_windows(titles)


def _run_images_actual(images: list, titles: list) -> dict:
    """Real pixel size, cascaded: the biggest window goes at the back, smaller ones on top."""
    screen_w, screen_h = _screen_area()
    margin, step = 20, 50
    order = sorted(range(len(images)), key=lambda i: images[i].shape[0] * images[i].shape[1], reverse=True)
    for k, i in enumerate(order):
        x = y = margin + step * k
        fit = (screen_w - x - margin, screen_h - y - margin - 32)
        _open_window(titles[i], images[i], 0, position=(x, y), fix_mac=False, fit=fit, native=True)
    _apply_platform_fixes()
    return _wait_for_windows(titles)


def _wait_for_windows(titles: list) -> dict:
    while True:
        key = cv2.waitKey(50) & 0xFF
        if key in (ESC, ord("q")):
            stopped_by = "key"
            break
        if not any(_window_is_open(t) for t in titles):
            stopped_by = "closed"
            break
    _close_windows()
    return {"windows": len(titles), "stopped_by": stopped_by}


def _run_video(path: str, title: str, max_size: int, speed: float) -> dict:
    cap = cv2.VideoCapture(path)
    if not cap.isOpened():
        raise SystemExit(f"OpenCV could not open the video: {path}")

    fps = cap.get(cv2.CAP_PROP_FPS) or 30.0  # some files report 0 fps
    total = int(cap.get(cv2.CAP_PROP_FRAME_COUNT))
    frame_time = 1.0 / (fps * speed)  # seconds each frame should stay on screen

    shown, stopped_by = 0, "end"
    next_due = time.perf_counter()
    while True:
        ret, frame = cap.read()
        if not ret:  # end of the video (or a broken frame): stop before imshow fails
            break
        if shown == 0:
            _open_window(title, frame, max_size)
        else:
            cv2.imshow(title, frame)
        shown += 1

        # Wait until it is time for the next frame. Decoding takes time too, so
        # we wait only for what is left instead of a fixed waitKey(delay).
        next_due += frame_time
        wait_ms = max(1, int((next_due - time.perf_counter()) * 1000))
        key = cv2.waitKey(wait_ms) & 0xFF
        if key in (ESC, ord("q")):
            stopped_by = "key"
            break
        if not _window_is_open(title):
            stopped_by = "closed"
            break

    cap.release()
    _close_windows()
    return {"frames_shown": shown, "total_frames": total, "fps": round(fps, 3), "stopped_by": stopped_by}


def _backing_scale() -> float:
    """Screen pixels per window point (2.0 on Retina Macs, 1.0 elsewhere)."""
    if sys.platform != "darwin":
        return 1.0
    try:
        import ctypes
        import ctypes.util
        objc = ctypes.cdll.LoadLibrary(ctypes.util.find_library("objc"))
        objc.objc_getClass.restype = ctypes.c_void_p
        objc.sel_registerName.restype = ctypes.c_void_p
        send = objc.objc_msgSend
        screen = ctypes.cast(send, ctypes.CFUNCTYPE(ctypes.c_void_p, ctypes.c_void_p, ctypes.c_void_p))(
            objc.objc_getClass(b"NSScreen"), objc.sel_registerName(b"mainScreen"))
        factor = ctypes.cast(send, ctypes.CFUNCTYPE(ctypes.c_double, ctypes.c_void_p, ctypes.c_void_p))(
            screen, objc.sel_registerName(b"backingScaleFactor"))
        return factor if factor > 0 else 1.0
    except Exception:
        return 1.0


def _macos_cancel_when_closed(stop) -> None:
    """macOS only: cv2.selectROI ignores the window's close button and would wait forever.

    This watchdog thread notices when the window is closed and sends the 'c' key
    (selectROI's own "cancel" key) to this process, so selectROI returns.
    """
    import ctypes
    import ctypes.util
    import threading

    objc = ctypes.cdll.LoadLibrary(ctypes.util.find_library("objc"))
    objc.objc_getClass.restype = ctypes.c_void_p
    objc.sel_registerName.restype = ctypes.c_void_p

    def send(obj, selector, *args, restype=ctypes.c_void_p, argtypes=()):
        fn = ctypes.cast(objc.objc_msgSend,
                         ctypes.CFUNCTYPE(restype, ctypes.c_void_p, ctypes.c_void_p, *argtypes))
        return fn(obj, objc.sel_registerName(selector.encode()), *args)

    app = send(objc.objc_getClass(b"NSApplication"), "sharedApplication")
    windows = send(app, "windows")
    if not send(windows, "count", restype=ctypes.c_ulong):
        return
    win = send(windows, "objectAtIndex:", 0, argtypes=(ctypes.c_ulong,))

    cg = ctypes.cdll.LoadLibrary(ctypes.util.find_library("CoreGraphics"))
    cg.CGEventCreateKeyboardEvent.restype = ctypes.c_void_p
    cg.CGEventCreateKeyboardEvent.argtypes = [ctypes.c_void_p, ctypes.c_uint16, ctypes.c_bool]
    cg.CGEventPostToPid.argtypes = [ctypes.c_int, ctypes.c_void_p]
    KEY_C = 8  # macOS virtual key code of the letter c

    def watch():
        while not stop.is_set():
            if not send(win, "isVisible", restype=ctypes.c_bool):
                for down in (True, False):
                    cg.CGEventPostToPid(os.getpid(), cg.CGEventCreateKeyboardEvent(None, KEY_C, down))
                return
            stop.wait(0.1)

    threading.Thread(target=watch, daemon=True).start()


def _run_roi(img: np.ndarray, title: str, show_crosshair: bool, from_center: bool) -> dict:
    import threading

    # selectROI shows the image 1:1 (it can't use a zoomable window), so shrink a
    # copy for display if it wouldn't fit, and scale the answer back afterwards.
    sw, sh = _screen_area()
    density = _backing_scale()
    h, w = img.shape[:2]
    scale = min(1.0, (sw * density - 80) / w, (sh * density - 120) / h)
    shown = img if scale >= 1.0 else cv2.resize(img, (int(w * scale), int(h * scale)), interpolation=cv2.INTER_AREA)

    cv2.namedWindow(title, cv2.WINDOW_AUTOSIZE)  # selectROI reuses this window
    cv2.imshow(title, shown)
    cv2.waitKey(1)
    cv2.moveWindow(title, 20, 20)
    _apply_platform_fixes()

    stop = threading.Event()
    if sys.platform == "darwin":
        try:
            _macos_cancel_when_closed(stop)
        except Exception as exc:
            print(f"(close-button watchdog skipped: {exc})", file=sys.stderr)

    x, y, rw, rh = cv2.selectROI(title, shown, show_crosshair, from_center)
    stop.set()
    _close_windows()

    if rw == 0 or rh == 0:
        return {"roi": [0, 0, 0, 0], "cancelled": True, "display_scale": round(scale, 3)}
    # map from the displayed copy back to the original image, staying inside its bounds
    x0, y0 = int(round(x / scale)), int(round(y / scale))
    x1, y1 = min(w, int(round((x + rw) / scale))), min(h, int(round((y + rh) / scale)))
    return {"roi": [x0, y0, x1 - x0, y1 - y0], "cancelled": False, "display_scale": round(scale, 3)}


def _effective_ksize(kind: str, w: int, h: int) -> tuple[int, int]:
    w, h = max(1, w), max(1, h)                      # a 0x0 kernel is not allowed
    if kind in ("gaussian", "median"):
        w, h = w | 1, h | 1                          # these need odd sizes: 4 -> 5, 6 -> 7, ...
    if kind == "median":
        h = w                                        # medianBlur takes a single (square) size
    return w, h


def _run_blur(img: np.ndarray, title: str, kind: str, kw: int, kh: int, max_ksize: int) -> dict:
    blur = _BLURS[kind]
    cv2.namedWindow(title, cv2.WINDOW_NORMAL | cv2.WINDOW_KEEPRATIO)
    cv2.createTrackbar("kernel width", title, kw, max_ksize, lambda v: None)
    if kind != "median":
        cv2.createTrackbar("kernel height", title, kh, max_ksize, lambda v: None)
    # leave room for the slider rows above the picture, and pin the window to the top-left
    sw, sh = _screen_area()
    n_sliders = 1 if kind == "median" else 2
    _open_window(title, img, 1200, position=(20, 20), fit=(sw - 80, sh - 100 - 45 * n_sliders))

    # caption size scaled to the image, so it stays readable after the window is shrunk
    font_scale = max(0.6, img.shape[1] / 900)
    thickness = max(1, int(font_scale * 2))
    last, shown = None, (kw, kh)
    stopped_by = "key"
    while True:
        w = cv2.getTrackbarPos("kernel width", title)
        h = cv2.getTrackbarPos("kernel height", title) if kind != "median" else w
        if (w, h) != last:
            last = (w, h)
            shown = _effective_ksize(kind, w, h)
            out = blur(img, *shown)
            out = out if out.ndim == 3 else cv2.cvtColor(out, cv2.COLOR_GRAY2BGR)
            caption = {"box": f"cv2.blur(img, {shown})",
                       "gaussian": f"cv2.GaussianBlur(img, {shown}, 0)",
                       "median": f"cv2.medianBlur(img, {shown[0]})"}[kind]
            org = (int(20 * font_scale), int(45 * font_scale))
            cv2.putText(out, caption, org, cv2.FONT_HERSHEY_SIMPLEX, font_scale, (0, 0, 0), thickness * 3, cv2.LINE_AA)
            cv2.putText(out, caption, org, cv2.FONT_HERSHEY_SIMPLEX, font_scale, (255, 255, 255), thickness, cv2.LINE_AA)
            cv2.imshow(title, out)
        key = cv2.waitKey(30) & 0xFF
        if key in (ESC, ord("q")):
            break
        if not _window_is_open(title):
            stopped_by = "closed"
            break
    _close_windows()
    return {"kind": kind, "ksize": list(shown), "stopped_by": stopped_by}


def _run_blend(img1: np.ndarray, img2: np.ndarray, title: str, alpha: float, beta: float, gamma: float) -> dict:
    cv2.namedWindow(title, cv2.WINDOW_NORMAL | cv2.WINDOW_KEEPRATIO)
    cv2.createTrackbar("alpha x100", title, int(round(alpha * 100)), 200, lambda v: None)
    cv2.createTrackbar("beta x100", title, int(round(beta * 100)), 200, lambda v: None)
    cv2.createTrackbar("gamma +100", title, int(round(gamma)) + 100, 200, lambda v: None)
    cv2.createTrackbar("beta = 1 - alpha", title, 0, 1, lambda v: None)
    sw, sh = _screen_area()
    _open_window(title, img1, 1200, position=(20, 20), fit=(sw - 80, sh - 100 - 45 * 4))

    font_scale = max(0.6, img1.shape[1] / 1000)
    thickness = max(1, int(font_scale * 2))
    last, weights = None, (alpha, beta, gamma)
    stopped_by = "key"
    while True:
        a = cv2.getTrackbarPos("alpha x100", title) / 100
        linked = cv2.getTrackbarPos("beta = 1 - alpha", title) == 1
        if linked:
            b = round(1 - min(a, 1.0), 2)
            cv2.setTrackbarPos("beta x100", title, int(round(b * 100)))   # show the linked value on its slider
        else:
            b = cv2.getTrackbarPos("beta x100", title) / 100
        g = cv2.getTrackbarPos("gamma +100", title) - 100
        if (a, b, g) != last:
            last = weights = (a, b, g)
            out = cv2.addWeighted(img1, a, img2, b, g)
            caption = f"cv2.addWeighted(img1, {a:.2f}, img2, {b:.2f}, {g})"
            org = (int(20 * font_scale), int(45 * font_scale))
            cv2.putText(out, caption, org, cv2.FONT_HERSHEY_SIMPLEX, font_scale, (0, 0, 0), thickness * 3, cv2.LINE_AA)
            cv2.putText(out, caption, org, cv2.FONT_HERSHEY_SIMPLEX, font_scale, (255, 255, 255), thickness, cv2.LINE_AA)
            cv2.imshow(title, out)
        key = cv2.waitKey(30) & 0xFF
        if key in (ESC, ord("q")):
            break
        if not _window_is_open(title):
            stopped_by = "closed"
            break
    _close_windows()
    return {"alpha": weights[0], "beta": weights[1], "gamma": weights[2], "stopped_by": stopped_by}


def _label(img: np.ndarray, text: str) -> np.ndarray:
    out = img if img.ndim == 3 else cv2.cvtColor(img, cv2.COLOR_GRAY2BGR)
    cv2.putText(out, text, (8, 24), cv2.FONT_HERSHEY_SIMPLEX, 0.6, (0, 0, 0), 4, cv2.LINE_AA)
    cv2.putText(out, text, (8, 24), cv2.FONT_HERSHEY_SIMPLEX, 0.6, (0, 255, 255), 1, cv2.LINE_AA)
    return out


def _run_edges(source: str, title: str, width: int, pairs: list, low: int, high: int) -> dict:
    is_camera = source.isdigit()
    cap = cv2.VideoCapture(int(source) if is_camera else source)
    if not cap.isOpened():
        msg = ("Could not open the camera. On macOS allow camera access for VS Code in "
               "System Settings > Privacy & Security > Camera, then restart VS Code."
               if is_camera else f"Could not open the video: {source}")
        return {"error": msg, "frames": 0}
    fps = cap.get(cv2.CAP_PROP_FPS) or 30.0
    frame_time = 0.0 if is_camera else 1.0 / fps     # a camera already delivers frames in real time

    cv2.namedWindow(title, cv2.WINDOW_NORMAL | cv2.WINDOW_KEEPRATIO)
    cv2.createTrackbar("threshold1 (low)", title, low, 500, lambda v: None)
    cv2.createTrackbar("threshold2 (high)", title, high, 500, lambda v: None)

    frames, stopped_by, opened = 0, "key", False
    next_due = time.perf_counter()
    while True:
        ok, frame = cap.read()
        if not ok:
            if is_camera:
                stopped_by = "camera stopped"
                break
            cap.set(cv2.CAP_PROP_POS_FRAMES, 0)      # video file: loop
            continue
        h = round(frame.shape[0] * width / frame.shape[1])
        small = cv2.resize(frame, (width, h), interpolation=cv2.INTER_AREA)
        lo, hi = cv2.getTrackbarPos("threshold1 (low)", title), cv2.getTrackbarPos("threshold2 (high)", title)

        panels = [_label(small.copy(), "Live Feed")]
        for a, b in pairs:
            panels.append(_label(cv2.Canny(small, a, b), f"Canny({a}, {b})"))
        panels.append(_label(cv2.Canny(small, lo, hi), f"sliders: Canny({lo}, {hi})"))
        blurred = cv2.GaussianBlur(small, (5, 5), 0)
        panels.append(_label(cv2.Canny(blurred, lo, hi), f"blur 5x5 + Canny({lo}, {hi})"))
        grid = np.vstack([np.hstack(panels[:3]), np.hstack(panels[3:])])

        if not opened:
            sw, sh = _screen_area()
            _open_window(title, grid, 10_000, position=(10, 10), fit=(sw - 40, sh - 190))
            opened = True
        else:
            cv2.imshow(title, grid)
        frames += 1

        next_due += frame_time
        wait_ms = max(1, int((next_due - time.perf_counter()) * 1000)) if frame_time else 1
        key = cv2.waitKey(wait_ms) & 0xFF
        if key in (ESC, ord("q")):
            break
        if not _window_is_open(title):
            stopped_by = "closed"
            break
    cap.release()
    _close_windows()
    return {"frames": frames, "low": lo, "high": hi, "stopped_by": stopped_by,
            "source": "camera" if is_camera else source}


def _run_flow(source: str, title: str, width: int, full_speed: int) -> dict:
    is_camera = source.isdigit()
    cap = cv2.VideoCapture(int(source) if is_camera else source)
    if not cap.isOpened():
        msg = ("Could not open the camera. On macOS allow camera access for VS Code in "
               "System Settings > Privacy & Security > Camera, then restart VS Code."
               if is_camera else f"Could not open the video: {source}")
        return {"error": msg, "frames": 0}
    fps = cap.get(cv2.CAP_PROP_FPS) or 30.0
    frame_time = 0.0 if is_camera else 1.0 / fps
    slider = "full brightness at (px/frame), 0 = min-max"

    cv2.namedWindow(title, cv2.WINDOW_NORMAL | cv2.WINDOW_KEEPRATIO)
    cv2.createTrackbar(slider, title, full_speed, 20, lambda v: None)

    prev_gray, frames, stopped_by, opened = None, 0, "key", False
    next_due = time.perf_counter()
    while True:
        ok, frame = cap.read()
        if not ok:
            if is_camera:
                stopped_by = "camera stopped"
                break
            cap.set(cv2.CAP_PROP_POS_FRAMES, 0)      # video file: loop
            prev_gray = None                          # don't compute flow across the jump
            continue
        h = round(frame.shape[0] * width / frame.shape[1])
        small = cv2.resize(frame, (width, h), interpolation=cv2.INTER_AREA)
        gray = cv2.cvtColor(small, cv2.COLOR_BGR2GRAY)
        if prev_gray is None:
            prev_gray = gray
            continue
        flow = cv2.calcOpticalFlowFarneback(prev_gray, gray, None, **FARNEBACK)
        prev_gray = gray                              # the next frame is compared with THIS one

        fs = cv2.getTrackbarPos(slider, title)
        speed = np.hypot(flow[..., 0], flow[..., 1])
        moving = np.uint8(speed > 1.0) * 255
        panels = [_label(draw_flow_arrows(small, flow), "frame + flow arrows"),
                  _label(flow_to_bgr(flow, fs), "flow: colour = direction, brightness = speed"),
                  _label(moving, f"moving (> 1 px/frame): {np.mean(moving > 0):.0%}")]
        grid = np.hstack(panels)

        if not opened:
            sw, sh = _screen_area()
            _open_window(title, grid, 10_000, position=(10, 10), fit=(sw - 40, sh - 190))
            opened = True
        else:
            cv2.imshow(title, grid)
        frames += 1

        next_due += frame_time
        wait_ms = max(1, int((next_due - time.perf_counter()) * 1000)) if frame_time else 1
        key = cv2.waitKey(wait_ms) & 0xFF
        if key in (ESC, ord("q")):
            break
        if not _window_is_open(title):
            stopped_by = "closed"
            break
    cap.release()
    _close_windows()
    return {"frames": frames, "stopped_by": stopped_by, "full_speed": fs if frames else full_speed,
            "source": "camera" if is_camera else source}


if __name__ == "__main__":
    _mode, _path, _title, _max = sys.argv[1], sys.argv[2], sys.argv[3], int(sys.argv[4])
    if _mode == "flow":
        _summary = _run_flow(_path, _title, _max, int(sys.argv[5]))
    elif _mode == "image":
        _summary = _run_image(np.load(_path), _title, _max)
    elif _mode == "edges":
        _summary = _run_edges(_path, _title, _max, json.loads(sys.argv[5]), int(sys.argv[6]), int(sys.argv[7]))
    elif _mode == "blend":
        with np.load(_path) as _data:
            _a, _b = _data["arr_0"], _data["arr_1"]
        _summary = _run_blend(_a, _b, _title, float(sys.argv[5]), float(sys.argv[6]), float(sys.argv[7]))
    elif _mode == "blur":
        _summary = _run_blur(np.load(_path), _title, sys.argv[5], int(sys.argv[6]), int(sys.argv[7]), int(sys.argv[8]))
    elif _mode == "roi":
        _summary = _run_roi(np.load(_path), _title, bool(int(sys.argv[5])), bool(int(sys.argv[6])))
    elif _mode == "images":
        with np.load(_path) as _data:
            _arrays = [_data[f"arr_{i}"] for i in range(len(_data.files))]
        _summary = _run_images(_arrays, json.loads(_title), _max, bool(int(sys.argv[5])))
    else:
        _summary = _run_video(_path, _title, _max, float(sys.argv[5]))
    print(_RESULT_MARKER + json.dumps(_summary), flush=True)
