#!/bin/bash
# ORIGINAL: llama.cpp RDNA2 patched build (pre-Jul6)
# Model: qwen2.5-7b Q4_K_M
cd /home/tnyi/dev/llama-cpp-rdna2-patch
HSA_OVERRIDE_GFX_VERSION=10.3.0 \
LD_LIBRARY_PATH=/home/tnyi/dev/llama-cpp-rdna2-patch \
./llama-server \
  -m /home/tnyi/models/llama/qwen2.5-7b.Q4_K_M.gguf \
  --host 127.0.0.1 --port 11435 \
  -ngl 99 -fa 1 -c 24576
