#!/bin/bash
PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
VENV_PYTHON="$PROJECT_ROOT/../3Dmodeling_venv/bin/python"

export PYTHONPATH="$PYTHONPATH:$PROJECT_ROOT/src"

# Use HF mirror for faster / more reliable model downloads
export HF_ENDPOINT=https://hf-mirror.com
export HF_HOME="/Users/antoniotablero/Documents/huggingface_models"
export PYTORCH_ENABLE_MPS_FALLBACK=1

# Defaulting to a smaller model (LARGE instead of GIANT) to save disk space
# GIANT requires ~6.7GB, LARGE requires ~1.4GB
DEFAULT_MODEL="depth-anything/DA3-LARGE-1.1"

"$VENV_PYTHON" "$PROJECT_ROOT/src/depth_anything_3/app/gradio_app.py" --port 7860 --model-dir "$DEFAULT_MODEL"
