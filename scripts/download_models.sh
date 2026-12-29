#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
MODEL_DIR="$ROOT_DIR/models/ltx-2.5"
mkdir -p "$MODEL_DIR"

if ! command -v hf >/dev/null 2>&1; then
  echo "Hugging Face CLI is missing. From third_party/LTX-2 run: uv pip install huggingface_hub[cli]"
  exit 1
fi

echo "This downloads the official LTX-2.5 distilled components (large files)."
echo "First accept the model terms at https://huggingface.co/Lightricks/LTX-2.5"
echo "Then authenticate with: hf auth login"
read -r -p "Have you accepted the model terms and logged in? [y/N] " answer
case "$answer" in
  y|Y|yes|YES) ;;
  *) echo "Stopped. Complete the model access steps, then run this script again."; exit 1 ;;
esac

hf download Lightricks/LTX-2.5 \
  diffusion_models/ltx-2.5-22b-distilled-transformer-bf16.safetensors \
  text_encoders/gemma4-12b-with-proj-ltx-2.5-bf16.safetensors \
  vae/ltx-2.5-video-vae-bf16.safetensors \
  vae/ltx-2.5-audio-vae-bf16.safetensors \
  model_patches/ltx-2.5-duration-head-bf16.safetensors \
  latent_upscale_models/ltx-2.5-latent-spatial-upscaler-x2-bf16-1.0.safetensors \
  --local-dir "$MODEL_DIR"

echo "Model components downloaded to: $MODEL_DIR"
echo "No model weights were added to Git."
