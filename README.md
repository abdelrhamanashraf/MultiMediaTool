# MultiMediaTool (FFmpeg User-Friendly Tool) ✅

A simple, menu-driven batch frontend for FFmpeg that helps you compress videos, extract audio, slice videos, and create GIFs without typing long FFmpeg commands.

---

## Features ✨
- **Compress videos** (All / First / Range)
- **Extract audio** to MP3
- **Slice (trim) a video** by start/end times
- **Create a GIF** from a short segment (palette-based for better colors)

---

## How it works 🔧
- The script checks for `ffmpeg\ffmpeg.exe` next to `MultiMediaTool.bat` and lists supported video files in the current folder: `*.mp4, *.mkv, *.avi, *.mov, *.webm`.
- It presents a numbered menu. You pick an option and follow on-screen prompts.
- Commands used (examples):
  - Compression: `ffmpeg -i <in> -vcodec libx264 -crf 23 -preset medium <out>`
  - Extract audio: `ffmpeg -i <in> -vn -b:a 192k <name>.mp3`
  - Slice: `ffmpeg -i <in> -ss <start> -to <end> -c copy <name>_sliced.mp4`
  - GIF: palette generation + palette use (`palettegen` / `paletteuse`) with `fps=15, scale=500:-1`
- Output files are saved next to source files with suffixes like `_compressed.mp4`, `.mp3`, `_sliced.mp4`, or `.gif`.

---

## Quick start ▶️
1. Download FFmpeg and place `ffmpeg.exe` in a folder named `ffmpeg` next to `MultiMediaTool.bat` (`ffmpeg\ffmpeg.exe`).
2. Put your videos in the same folder as `MultiMediaTool.bat`.
3. Run:
   - Double-click `MultiMediaTool.bat` or run from PowerShell/CMD: `./MultiMediaTool.bat`
4. Choose an option and follow prompts:
   - Compression: pick All / First / Range (e.g., `1-5`).
   - Extract Audio: select a file by number.
   - Slice: enter `HH:MM:SS` times (e.g., `00:01:23`).
   - GIF: enter start `HH:MM:SS` and duration in seconds (e.g., `3`).

---

## Notes & tips ⚠️
- Time inputs for slice/GIF must be `HH:MM:SS`.
- GIF size is set to 500px width and 15 FPS by default—edit the script if you need different values.
- If no supported video files are present, the script reports this and returns to the menu.

---

## Fixes ✏️
- **Bug fixed:** The script's `Compress FIRST Video` flow used an incorrect filename expression (`%~nfirstFile%`), which could create incorrect output names. This has been patched to correctly generate the output filename (e.g., `<originalName>_compressed.mp4`).

---

If you want, I can also add a short troubleshooting section or sample command-line examples for advanced usage—tell me which you'd prefer. 🔧
