#!/bin/bash
# NEW BUILD (Jul 6): upstream llama.cpp b9878 + RDNA2 FA fix
# Model: Qwen3.5-9B UD-Q5_K_XL — 6.3GB, ~44 tok/s
cd /home/tnyi/dev/llama.cpp-upstream
HSA_OVERRIDE_GFX_VERSION=10.3.0 \
LD_LIBRARY_PATH=/home/tnyi/dev/llama.cpp-upstream/build/bin \
./build/bin/llama-server \
  -m /home/tnyi/models/qwen3.5/Qwen3.5-9B-UD-Q5_K_XL.gguf \
  --host 127.0.0.1 --port 11436 \
  -ngl -1 -fa 1 -c 65536 \
  --cache-type-k f16 --cache-type-v f16 \
  --batch-size 1024 --ubatch-size 256 \
  -cram 2048
