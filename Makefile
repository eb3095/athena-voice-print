.PHONY: all clean setup

CLIPS_DIR := ./clips
DIST_DIR := ./dist

# Target format: 22050 Hz, mono, 16-bit PCM WAV (XTTS v2 compatible)
SAMPLE_RATE := 22050
CHANNELS := 1

# Find all mp3 and wav files in clips directory
MP3_FILES := $(wildcard $(CLIPS_DIR)/*.mp3)
WAV_FILES := $(wildcard $(CLIPS_DIR)/*.wav)

# Output files in dist directory
OUTPUT_FILES := $(patsubst $(CLIPS_DIR)/%.mp3,$(DIST_DIR)/%.wav,$(MP3_FILES)) \
                $(patsubst $(CLIPS_DIR)/%.wav,$(DIST_DIR)/%.wav,$(WAV_FILES))

all: setup $(OUTPUT_FILES)
	@echo "Conversion complete. Output files in $(DIST_DIR)/"
	@ls -la $(DIST_DIR)/

setup:
	@mkdir -p $(CLIPS_DIR)
	@mkdir -p $(DIST_DIR)

# Convert MP3 to WAV
$(DIST_DIR)/%.wav: $(CLIPS_DIR)/%.mp3
	@echo "Converting $< -> $@"
	ffmpeg -y -i "$<" -ar $(SAMPLE_RATE) -ac $(CHANNELS) -acodec pcm_s16le "$@"

# Convert/normalize WAV files
$(DIST_DIR)/%.wav: $(CLIPS_DIR)/%.wav
	@echo "Converting $< -> $@"
	ffmpeg -y -i "$<" -ar $(SAMPLE_RATE) -ac $(CHANNELS) -acodec pcm_s16le "$@"

clean:
	rm -rf $(DIST_DIR)/*.wav

info:
	@echo "Clips directory: $(CLIPS_DIR)"
	@echo "Output directory: $(DIST_DIR)"
	@echo "Target sample rate: $(SAMPLE_RATE) Hz"
	@echo "Target channels: $(CHANNELS) (mono)"
	@echo ""
	@echo "Source files found:"
	@ls -la $(CLIPS_DIR)/ 2>/dev/null || echo "  No files in clips directory"

verify:
	@echo "Verifying output files..."
	@for f in $(DIST_DIR)/*.wav; do \
		echo "$$f:"; \
		ffprobe -hide_banner -show_entries stream=sample_rate,channels,codec_name -of default=noprint_wrappers=1 "$$f" 2>/dev/null; \
		echo ""; \
	done
