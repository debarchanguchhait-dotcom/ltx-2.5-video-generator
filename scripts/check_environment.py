#!/usr/bin/env python3
"""Read-only environment diagnostics for local LTX-2.5 setup."""
import platform
import shutil
import subprocess
import sys

def run(command):
    try:
        result = subprocess.run(command, capture_output=True, text=True, check=False)
        return (result.stdout or result.stderr).strip().splitlines()[:3]
    except OSError as exc:
        return [str(exc)]

print("LTX-2.5 environment check")
print(f"OS: {platform.platform()}")
print(f"Python: {sys.version.split()[0]}")
if sys.version_info < (3, 12):
    print("WARNING: upstream requires Python 3.12+.")

if shutil.which("nvidia-smi"):
    print("NVIDIA GPU:")
    for line in run(["nvidia-smi", "--query-gpu=name,memory.total,driver_version", "--format=csv,noheader"]):
        print(f"  {line}")
else:
    print("NVIDIA GPU: nvidia-smi not found")

if shutil.which("nvcc"):
    print("CUDA toolkit:")
    for line in run(["nvcc", "--version"]):
        print(f"  {line}")
else:
    print("CUDA toolkit: nvcc not found")

try:
    import torch
    print(f"PyTorch: {torch.__version__}")
    print(f"PyTorch CUDA build: {torch.version.cuda}")
    print(f"CUDA available to PyTorch: {torch.cuda.is_available()}")
    if torch.cuda.is_available():
        print(f"GPU device: {torch.cuda.get_device_name(0)}")
except ImportError:
    print("PyTorch: not installed in this Python environment")
