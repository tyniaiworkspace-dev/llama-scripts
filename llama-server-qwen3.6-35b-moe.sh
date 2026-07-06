#!/bin/bash
# Qwen3.6-35B-A3B MoE (3B active per token)
# Expert FFN weights offloaded to CPU RAM, attention layers on GPU
# Uses 12GB VRAM for: attention weights + KV cache + active expert compute
# Uses system RAM for: expert FFN weights (~15GB)
cd /home/tnyi/dev/llama.cpp-upstream
HSA_OVERRIDE_GFX_VERSION=10.3.0 \
LD_LIBRARY_PATH=/home/tnyi/dev/llama.cpp-upstream/build/bin \
./build/bin/llama-server \
  -m /home/tnyi/models/qwen3.6-35b/Qwen3.6-35B-A3B-UD-IQ4_NL_XL.gguf \
  --host 127.0.0.1 --port 11438 \
  -ngl -1 -fa 1 -c 65536 \
  --cache-type-k f16 --cache-type-v f16 \
  --batch-size 1024 --ubatch-size 256 \
  -cram 2048
