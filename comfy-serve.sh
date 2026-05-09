#cd $HOME/ComfyUI/

python -m venv .venv
source .venv/bin/activate

git pull

uv pip install --upgrade pip
uv pip install -r requirements.txt

HSA_OVERRIDE_GFX_VERSION=11.0.0 \
TORCH_ROCM_AOTRITON_ENABLE_EXPERIMENTAL=1 \
MIOPEN_WORKSPACE_MAX_SIZE=75497472 \
#LD_LIBRARY_PATH="../zluda:$LD_LIBRARY_PATH" \
#LD_LIBRARY_PATH="$LD_LIBRARY_PATH:/nix/store/*zstd*/lib:/nix/store/*libgl*/lib:/nix/store/*glib*/lib:/nix/store/*zluda*/lib" \
#LD_LIBRARY_PATH=$(nix-build -E 'with import <nixpkgs> {}; stdenv.cc.cc.lib' --no-out-link)/lib:/nix/store/*zluda*/lib:$LD_LIBRARY_PATH \
#LD_LIBRARY_PATH="$LD_LIBRARY_PATH:/run/opengl-driver/lib/:/nix/store/*zluda*/lib" \
python main.py \
    --listen \
    --enable-manager \
    --use-pytorch-cross-attention \
    --output-directory /share/FTP/AI_bits/
