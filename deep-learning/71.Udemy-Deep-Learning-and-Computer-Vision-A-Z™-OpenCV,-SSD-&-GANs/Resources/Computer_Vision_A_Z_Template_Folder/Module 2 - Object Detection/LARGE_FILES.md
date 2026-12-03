# Large files

GitHub rejects files over 100 MB, so these are stored compressed or split.

Rebuild them in this folder:

```bash
xz -dk "Code for Mac and Linux/ssd300_mAP_77.43_v2.pth.xz"
cat P23-Code-for-Mac-and-Linux-1.zip.part-* > P23-Code-for-Mac-and-Linux-1.zip
cat P23-Code-for-Windows-1.zip.part-* > P23-Code-for-Windows-1.zip
cat P23-Module2-Homework-Challenge-Detect-Epic-Horses-galloping-in-Monument-Valley-1.zip.part-* > P23-Module2-Homework-Challenge-Detect-Epic-Horses-galloping-in-Monument-Valley-1.zip
```
