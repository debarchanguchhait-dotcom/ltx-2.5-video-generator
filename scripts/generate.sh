#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
UPSTREAM_DIR="$ROOT_DIR/third_party/LTX-2"
MODEL_DIR="$ROOT_DIR/models/ltx-2.5"
OUTPUT_DIR="$ROOT_DIR/outputs"
MODE="${1:-}"
shift || true

usage() {
  cat <<'EOF'
Usage:
  bash scripts/generate.sh t2v "Your detailed video prompt"
  bash scripts/generate.sh i2v "Your motion prompt" path/to/input-image.jpg

Optional environment variables:
  SEED=42
  NUM_FRAMES=121
  OUTPUT=outputs/my-video.mp4

Frames must satisfy num_frames % 8 == 1. Width/height defaults are set by
the upstream pipeline. This script uses the official LTX-2.5 distilled path.
EOF
}

if [[ "$MODE" != "t2v" && "$MODE" != "i2v" ]]; then
  usage
  exit 2
fi

PROMPT="${1:-}"
IMAGE_PATH="${2:-}"
if [[ -z "$PROMPT" ]]; then
  echo "A prompt is required."
  usage
  exit 2
fi
if [[ "$MODE" == "i2v" && -z "$IMAGE_PATH" ]]; then
  echo "Image-to-video requires an input image path."
  usage
  exit 2
fi
if [[ "$MODE" == "i2v" && ! -f "$IMAGE_PATH" ]]; then
  echo "Input image not found: $IMAGE_PATH"
  exit 1
fi
if [[ "$MODE" == "i2v" ]]; then
  IMAGE_PATH="$(cd "$(dirname "$IMAGE_PATH")" && pwd)/$(basename "$IMAGE_PATH")"
fi

if [[ ! -d "$UPSTREAM_DIR" ]]; then
  echo "Upstream code is missing. Run: bash scripts/setup.sh"
  exit 1
fi

FILES=(
  "diffusion_models/ltx-2.5-22b-distilled-transformer-bf16.safetensors"
  "text_encoders/gemma4-12b-with-proj-ltx-2.5-bf16.safetensors"
  "vae/ltx-2.5-video-vae-bf16.safetensors"
  "vae/ltx-2.5-audio-vae-bf16.safetensors"
  "model_patches/ltx-2.5-duration-head-bf16.safetensors"
  "latent_upscale_models/ltx-2.5-latent-spatial-upscaler-x2-bf16-1.0.safetensors"
)
for file in "${FILES[@]}"; do
  if [[ ! -f "$MODEL_DIR/$file" ]]; then
    echo "Missing model component: $MODEL_DIR/$file"
    echo "Run: bash scripts/download_models.sh"
    exit 1
  fi
done

SEED="${SEED:-42}"
NUM_FRAMES="${NUM_FRAMES:-121}"
OUTPUT="${OUTPUT:-outputs/ltx25-${MODE}.mp4}"
if (( NUM_FRAMES % 8 != 1 )); then
  echo "NUM_FRAMES must satisfy NUM_FRAMES % 8 == 1 (for example 121)."
  exit 2
fi

mkdir -p "$OUTPUT_DIR"
case "$OUTPUT" in
  /*) OUTPUT_PATH="$OUTPUT" ;;
  *) OUTPUT_PATH="$ROOT_DIR/$OUTPUT" ;;
esac
mkdir -p "$(dirname "$OUTPUT_PATH")"

cd "$UPSTREAM_DIR"
ARGS=(
  --transformer-path "$MODEL_DIR/${FILES[0]}"
  --text-encoder-path "$MODEL_DIR/${FILES[1]}"
  --video-vae-path "$MODEL_DIR/${FILES[2]}"
  --audio-vae-path "$MODEL_DIR/${FILES[3]}"
  --duration-head-path "$MODEL_DIR/${FILES[4]}"
  --spatial-upsampler-path "$MODEL_DIR/${FILES[5]}"
  --num-frames "$NUM_FRAMES"
  --prompt "$PROMPT"
  --seed "$SEED"
  --output-path "$OUTPUT_PATH"
)

if [[ "$MODE" == "i2v" ]]; then
  ARGS+=(--image "$IMAGE_PATH" 0 1.0)
fi

uv run python -m ltx_pipelines.distilled "${ARGS[@]}"
echo "Generation finished: $OUTPUT_PATH"
