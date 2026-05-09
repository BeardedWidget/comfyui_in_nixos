#cd $HOME/ComfyUI/

python -m venv .venv
source .venv/bin/activate

git pull

uv pip install --upgrade pip
uv pip install -r requirements.txt

HSA_OVERRIDE_GFX_VERSION=11.0.0 \
TORCH_ROCM_AOTRITON_ENABLE_EXPERIMENTAL=1 \
MIOPEN_WORKSPACE_MAX_SIZE=75497472 \
python main.py \
    --listen \
    --enable-manager \
    --use-pytorch-cross-attention \
    --output-directory /share/FTP/AI_bits/
