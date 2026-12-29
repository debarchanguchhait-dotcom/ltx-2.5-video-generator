#!/usr/bin/env bash
set -euo pipefail

# Prepares the official LTX-2 source checkout and Python dependencies.
# Does not download model weights or start generation.

if [[ "$(uname -s)" != "Linux" ]]; then
  echo "This helper targets Linux. Check https://docs.ltx.io for supported alternatives."
  exit 1
fi

PYTHON_BIN="${PYTHON_BIN:-python3}"
command -v "$PYTHON_BIN" >/dev/null 2>&1 || { echo "Install Python 3.12+ first."; exit 1; }
"$PYTHON_BIN" - <<'PY'
import sys
if sys.version_info < (3, 12):
    raise SystemExit("Python 3.12+ required; found " + sys.version.split()[0])
print("Python check passed:", sys.version.split()[0])
PY

if command -v nvidia-smi >/dev/null 2>&1; then
  nvidia-smi
else
  echo "WARNING: nvidia-smi not found. Local generation needs a compatible NVIDIA GPU and driver."
fi

command -v uv >/dev/null 2>&1 || { echo "Install uv: https://docs.astral.sh/uv/getting-started/installation/"; exit 1; }

mkdir -p third_party
if [[ ! -d third_party/LTX-2/.git ]]; then
  git clone https://github.com/Lightricks/LTX-2.git third_party/LTX-2
else
  echo "Using existing upstream checkout."
fi

cd third_party/LTX-2
uv sync --extra natten

echo
echo "Dependencies installed. Accept the model license at:"
echo "https://huggingface.co/Lightricks/LTX-2.5"
echo "Then follow the official model-download and inference steps."
echo "Weights are not downloaded or stored by this script."
