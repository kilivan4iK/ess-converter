# WARNO ESS fixed audio package

This package contains a small WARNO ESS to WAV converter and the converted WAV files from:

- `MUSIC_DEFEAT.ess`
- `MUSIC_VICTORY.ess`
- `silence_5s.ess`

The crackling issue was caused by decoding WARNO stereo ESS files like older bare ESS files. WARNO stereo blocks include a 41-bit separator before the second channel bitstream; skipping that separator fixes the right channel and removes the clipping noise.

## Files

- `src/WarnoEssToWav.cs` - converter source.
- `bin/WarnoEssToWav.exe` - compiled Windows converter.
- `converted_wav/*.wav` - fixed WAV output.

## Usage

From the directory containing `.ess` files:

```powershell
.\bin\WarnoEssToWav.exe .\MUSIC_DEFEAT.ess .\MUSIC_VICTORY.ess .\silence_5s.ess
```

The converter writes `.wav` files next to each input `.ess`.
