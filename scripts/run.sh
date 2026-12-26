#!/usr/bin/env bash
# 用法: ./run.sh <strata-poly 的参数>
# 优先用同目录 lib/ 里的 CUDA 库；也可在 NixOS 上用 nix shell 提供 cudart
DIR=$(cd "$(dirname "$0")" && pwd)
if [ -d "$DIR/lib" ]; then
  export LD_LIBRARY_PATH="$DIR/lib:${LD_LIBRARY_PATH:-}"
fi
exec "$DIR/strata-poly" "$@"
