
apt-get update && apt-get install -y zlib1g-dev libxml2-dev pkg-config htop nvtop git wget
# I may need to run:
export PATH="$HOME/.local/bin:$PATH"

# install uv

curl -LsSf https://astral.sh/uv/install.sh | sh
uv venv --python=3.12
source .venv/bin/activate

git clone https://github.com/triton-lang/triton
cd triton/
uv pip install -r python/requirements.txt
uv pip install -e . --verbose --no-build-isolation
uv pip install -e python/triton_kernels
cd ..
git clone https://github.com/openai/gpt-oss.git
cd gpt-oss

uv pip install -e '.[triton]'
export PYTORCH_CUDA_ALLOC_CONF=expandable_segments:True
python -m gpt_oss.generate --backend triton gpt-oss-120b/original/

# these instructions come from:

# https://github.com/openai/gpt-oss?tab=readme-ov-file#reference-triton-implementation-single-gpu

# ignore:

# apt update
# apt install -y tmux
# pip install 'transformers[serving]' aiohttp rich
# transformers serve
# # in a separate window
# transformers chat localhost:8000 --model-name-or-path openai/gpt-oss-120b

# in azure:

