# halcyon-sm86

给 Ampere（sm_86，RTX 30 系笔记本）编 [Skyrayss/halcyon](https://github.com/Skyrayss/halcyon) 的 `strata-poly`。

上游 Release 只提供 `sm_120 + CUDA 13.1` 的二进制，其它显卡要自己编译。这个仓库用 GitHub Actions 替你编。

## 用

去 [Releases](../../releases) 下载 `strata-poly-sm86-cuda13.1.tar.gz`，解压后：

```bash
tar xzf strata-poly-sm86-cuda13.1.tar.gz -C halcyon-bin
./halcyon-bin/run.sh --help
```

`run.sh` 会把同目录的 `lib/`（cudart 等）加到 `LD_LIBRARY_PATH`。

## 已知限制

- `--kv nvfp4` 在 sm_86 上**没有 kernel 实例**（上游 CMake 只给 `12x → 12xa` 生成 FP4 实例），运行时会被跳过，需要换其他 KV 格式。
- FP8 MMA 是 Ada（sm_89）才有，sm_86 走 graceful skip。
- Qwen4 的 QSA / GDN kernel 官方标注 SM80+，sm_86 走 `__byte_perm` 降级路径，可用。

## 自己编

见 `.github/workflows/build.yml`，改 `-DCMAKE_CUDA_ARCHITECTURES` 即可。
