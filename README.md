# LTX-2.5 Video Generator

> **Project Guide & Integration Wrapper** — This repository is a setup and usage guide for Lightricks LTX-2.5 AI video generation. The actual model implementation and weights remain in the official upstream repository and are **not** committed here.

## Upstream Resources

| Resource | Link |
|----------|------|
| Official Codebase | https://github.com/Lightricks/LTX-2 |
| Model Weights (Hugging Face) | https://huggingface.co/Lightricks/LTX-2.5 |

**Important:** This project does **not** include the model implementation or weights. All code and weights belong to the official upstream repositories listed above.

## Prerequisites

Before you begin, ensure your system meets the following requirements from the upstream LTX-2 project:

- **Python:** 3.12 or later
- **CUDA:** 12.7 or later
- **PyTorch:** 2.7 (recommended)
- **GPU:** A capable NVIDIA GPU is required for local generation. LTX-2.5 is a large-scale video generation model that demands significant GPU memory and compute. It cannot run on an Android tablet or other low-resource devices.

## Gated Model Weights

The LTX-2.5 model weights are **gated** on Hugging Face. This means:

1. You must have a Hugging Face account.
2. You must visit https://huggingface.co/Lightricks/LTX-2.5 and accept the license agreement.
3. After acceptance, you can download the weights using the official tooling.

## Setup

Follow the official LTX-2 repository instructions to set up the environment:

1. Clone the upstream repository:
   ```bash
   git clone https://github.com/Lightricks/LTX-2.git
   cd LTX-2
   ```

2. Install dependencies (refer to the upstream README for exact commands).

3. Download the model weights after accepting the license on Hugging Face.

## Text-to-Video

Generate video from a text prompt using the LTX-2.5 model. Follow the official upstream documentation for:

- Command-line usage
- Python API calls
- Configuration options (resolution, frame count, seed, etc.)

Refer to https://github.com/Lightricks/LTX-2 for the latest text-to-video workflows and examples.

## Image-to-Video

Generate video from an input image using the LTX-2.5 model. Follow the official upstream documentation for:

- Image conditioning setup
- Motion and style parameters
- Output configuration

Refer to https://github.com/Lightricks/LTX-2 for the latest image-to-video workflows and examples.

## Prompt Tips

- Be specific and descriptive in your text prompts to get better results.
- Include details about camera motion, lighting, style, and subject movement.
- Iterate on prompts — small changes can significantly affect output quality.
- For image-to-video, ensure input images are high quality and properly sized.
- Experiment with different seeds to explore variations of the same prompt.

## Licensing

- **Model weights:** Gated on Hugging Face. You must accept the license at https://huggingface.co/Lightricks/LTX-2.5 before downloading.
- **Code:** Follow the licensing terms in the upstream repository at https://github.com/Lightricks/LTX-2.
- **This repository:** Contains only setup guides and integration notes. No model weights or proprietary code are committed here.

## Important Notes

- **Model weights are NOT committed to this repository.** You must obtain them from the official Hugging Face page after accepting the license.
- This project focuses exclusively on **LTX-2.5**. No other animation or video engines (HTML Anime, Remotion, etc.) are included or supported.
- Local generation requires a capable NVIDIA GPU. There is no support for running on Android tablets or similar devices.
- Always refer to the official upstream documentation for the most up-to-date setup instructions, API changes, and best practices.
