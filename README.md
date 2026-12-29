# LTX-2.5 Video Generator

> **LTX-2.5 only.** This repository is a practical setup scaffold and guide for Lightricks' official LTX-2.5 model. The model implementation and model weights remain upstream; neither is copied into this repository.

## Official resources

- **Code and inference pipelines:** https://github.com/Lightricks/LTX-2
- **LTX-2.5 model weights:** https://huggingface.co/Lightricks/LTX-2.5
- **PyTorch API documentation:** https://docs.ltx.io/open-source-model/integration-tools/pytorch-api

## Requirements

Follow the upstream requirements before attempting local generation:

- Linux with a compatible NVIDIA GPU and driver for the CUDA path
- Python 3.12+
- CUDA 12.7+
- PyTorch 2.7 recommended
- Sufficient GPU memory, system RAM, and disk space for the selected model components

An Android tablet is not a supported local generation target for this GPU-based setup. The scripts in this repository are helpers, not a way to make the model run on unsupported hardware.

## What is in this repository

- `scripts/check_environment.py` — reports OS, Python, NVIDIA driver/GPU visibility, CUDA toolkit visibility, and PyTorch CUDA availability.
- `scripts/setup.sh` — checks basic prerequisites, clones the official upstream repository into `third_party/LTX-2`, and runs the upstream `uv sync --extra natten` setup.
- `prompts/text-to-video.txt` — a sample text-to-video prompt.
- `prompts/image-to-video.txt` — a sample image-to-video prompt.
- `.gitignore` — excludes local environments, model files, and generated outputs.

These helper files have been committed, but **local setup and video generation have not been run or verified in this repository's environment**.

## Setup

1. Install Git, Python 3.12+, an appropriate NVIDIA driver/CUDA 12.7+ environment, and [uv](https://docs.astral.sh/uv/).
2. Clone this repository and enter its directory.
3. Run the read-only environment check:

   ```bash
   python3 scripts/check_environment.py
   ```

4. On a compatible Linux/NVIDIA system, run:

   ```bash
   bash scripts/setup.sh
   ```

   The script clones the official LTX-2 codebase into `third_party/LTX-2` and installs its dependencies. It does not download model weights or generate a video.

5. Read the upstream README and follow its current inference instructions from inside `third_party/LTX-2`.

## Model access and weights

LTX-2.5 weights are hosted on Hugging Face and are subject to the model's license and access conditions. Visit https://huggingface.co/Lightricks/LTX-2.5, review and accept the applicable terms if access is offered, then follow the official download instructions.

The model is distributed as multiple component files. Download only the components required by the pipeline you intend to run, using the exact current filenames and instructions on the model card/upstream README.

**Never commit model weights to this GitHub repository.** Weight files are large and governed by their own license.

## Text-to-video

Use the official LTX-2.5 text-to-video pipeline described in the upstream README. A starter prompt is in `prompts/text-to-video.txt`. Confirm the current pipeline command and required component paths upstream rather than relying on stale copied commands.

## Image-to-video

Use the official LTX-2.5 image-conditioned pipeline described upstream. A starter motion prompt is in `prompts/image-to-video.txt`. Provide an input image through the exact interface documented by the selected upstream pipeline.

## Prompt tips

- Describe the subject, action, setting, lighting, and camera movement.
- Keep motion physically coherent and avoid stacking many unrelated actions into one shot.
- For image-to-video, describe what should move while specifying what must remain consistent.
- Iterate on one or two prompt elements at a time.

## Licensing

The upstream code and model weights have separate licenses. The LTX-2 repository code is Apache-2.0, while LTX-2.5 model weights are governed by the LTX-2.x Community License. Read the complete terms at the upstream repositories before use, especially for commercial use.

## Scope

This project supports **LTX-2.5 only**. It does not include HTML Anime, Remotion, or other video-generation engines. No model weights are stored here.
