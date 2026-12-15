# Large files

GitHub rejects files over 100 MB, so some files of this course are stored compressed or not stored at all.

## Compressed (rebuild after cloning)

`shape_predictor_68_face_landmarks.dat` (dlib 68-point face landmark model, 100 MB) is stored as `.xz` (63 MB).
Rebuild it from this folder with:

```bash
xz -dk dataset/shape_predictor_68_face_landmarks.dat.xz
xz -dk Resources/code/dataset/shape_predictor_68_face_landmarks.dat.xz
```

## Not stored (download)

- `vox-adv-cpk.pth.tar` (751 MB, First Order Motion Model checkpoint). Compression saves only ~10 %, so it is not
  in git. Download it from the authors' checkpoint folder
  https://drive.google.com/drive/folders/1kZ1gCnpfU0BnpdU47pLM_TQ6RypDDqgw?usp=sharing (or the course folder)
  and put it at `Resources/My Drive/deepfake/first-order-model/samples/vox-adv-cpk.pth.tar`
  (the notebook `Resources/My Drive/deepfake/first-order-model-demo.ipynb` reads it from there).
- `Resources/code/images/samples/results/*_w_audio.mp4` (8 pre-rendered course results, 91-94 MB each). Already
  compressed video, so compression does not help; they are only example outputs. The deepfake notebook generates
  its own results, with audio, in `Resources/My Drive/deepfake/output/`.
