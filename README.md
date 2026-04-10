# Athena Voice Print

Voice conversion tool for preparing voice samples for Athena TTS (XTTS v2).

## Output Format

All voice samples are converted to the following format:
- **Sample Rate**: 22050 Hz
- **Channels**: Mono (1 channel)
- **Codec**: PCM 16-bit signed little-endian
- **Container**: WAV

This format is optimized for XTTS v2 voice cloning.

## Audio Requirements

For best voice cloning results, source audio should meet these criteria:

### Duration
- **Minimum**: 6 seconds
- **Recommended**: 10-15 seconds
- **Maximum**: 30 seconds

Longer samples don't necessarily improve quality and increase processing time.

### Audio Quality
- **No background noise** - Record in a quiet environment or use noise reduction
- **No music or sound effects** - Pure voice only
- **No interruptions** - Continuous speech without pauses longer than 1 second
- **Consistent volume** - Avoid volume spikes or drops
- **Clear articulation** - Normal speaking pace, clear pronunciation

### Recording Tips
- Use a decent microphone (even phone recordings work if clean)
- Keep consistent distance from microphone
- Avoid room echo/reverb
- Record in a single take if possible
- Natural speech is better than exaggerated performance

## Usage

### Prerequisites

- `ffmpeg` installed and available in PATH
- `make` (standard on macOS/Linux)

### Converting Voice Samples

1. Place your source audio files (MP3 or WAV) in the `clips/` directory
2. Run the conversion:

```bash
make
```

3. Converted files will be in the `dist/` directory

### Other Commands

```bash
# Show info about source files
make info

# Verify output file formats
make verify

# Clean output directory
make clean
```

## Directory Structure

```
athena-voice-print/
├── clips/          # Source audio files (MP3, WAV) - gitignored
├── dist/           # Converted output files - gitignored
├── Makefile
├── README.md
└── .gitignore
```

## Example Workflow

```bash
# 1. Add your voice samples
cp ~/Downloads/my_voice.mp3 clips/

# 2. Convert to proper format
make

# 3. Verify the output
make verify

# 4. Use the converted file
# dist/my_voice.wav is ready for Athena TTS
```
