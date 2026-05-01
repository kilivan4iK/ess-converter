# WARNO ESS fixed audio package

This package contains a small WARNO ESS to WAV converter.

Audio files are intentionally not stored in this repository. Keep your `.ess` files outside the repo; the converter writes `.wav` files next to the input `.ess` files.

The crackling issue was caused by decoding WARNO stereo ESS files like older bare ESS files. WARNO stereo blocks include a 41-bit separator before the second channel bitstream; skipping that separator fixes the right channel and removes the clipping noise.

The converter also applies a short 80 ms fade-out and adds a 120 ms silent tail to each WAV so voice lines do not stop with a hard cut at the end.

## Files

- `src/WarnoEssToWav.cs` - converter source.
- `bin/WarnoEssToWav.exe` - compiled Windows converter.
- `convert-all.bat` - converts all `.ess` files in the current folder, or in files/folders passed as arguments.
- `convert-drop.bat` - drag-and-drop wrapper for `.ess` files or folders.
- `convert-all.ps1` - PowerShell wrapper for direct converter arguments.

## Usage

### Easy drag-and-drop

Drag one or more `.ess` files, or a folder containing `.ess` files, onto:

```bat
convert-drop.bat
```

### Convert the current folder

Open Command Prompt in the folder containing `.ess` files and run:

```bat
C:\path\to\warno-ess-fixed-audio-package\convert-all.bat
```

The batch file scans the current folder recursively and writes `.wav` files next to each `.ess`.

### Direct converter call

```powershell
.\bin\WarnoEssToWav.exe .\MUSIC_DEFEAT.ess .\MUSIC_VICTORY.ess .\silence_5s.ess
```
