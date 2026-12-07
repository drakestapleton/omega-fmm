# Live 48-SM Blackwell GB10 (SM121) 0-ULP FP64-on-BF16 (`OM-RNS-HMMA`) + `ss2=5` Eisenstein FMM + Native `DFMA` & Grace-20 NEON Receipt

- **Hardware:** NVIDIA GB10 (SM121, 48 SMs, 192 Tensor Cores, 384 warps) via persistent userspace VFIO v6 daemon (`PID_PRE=194864`, `PID_POST=194864`, `NVIDIA_MODS=0`, zero `nvidia.ko`, zero CUDA, zero C/GCC/Python).
- **Silicon Scope & Fail-Closed Telemetry Gate:**
  - `scope=FULL_WORKLOAD_GPU_PASS`, `workload_kind=gemm`, `payload_bytes=427819008`, `gemm_shape=2048x1024x2048`
  - `RC=0`, `REPEAT_RC=0`, `PID_PRE=194864`, `PID_POST=194864`, `POST_TEST_VEC_RC=0`, `NVIDIA_MODS=0`, `DMESG_BASE=1520`, `DMESG_AFTER=1520`, `XID_DELTA=0`, `fault=0x00000000`
  - **2x Repeatability:** `receipts/gb10_live_spark.txt` and `receipts/gb10_live_spark_repeat.txt` (`2026-12-07T19:13:24Z` -> `2026-12-07T19:13:42Z`, identical bit-exact hashes across both runs).

## 1. Live 48-SM GB10 Dense 17-Prime `OM-RNS-HMMA` FP64 vs Native `DFMA`

| Workload (`gemm_shape`) | `payload_bytes` | `OM-RNS-HMMA` GPU (`us`) | `HMMA` Eff. FP64 (`TF/s`) | End-to-End FP64 (`TF/s`) | `OM-RNS` `ulp_max` | Native `DFMA` (`us`) | Native `DFMA` (`TF/s`) | Native `DFMA` `ulp_max` | Bit-Exact Hash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---|
| `RANDOM_512` (`512x512x512`) | `35651584` | `495` (`hmma=241`) | `1.11` | `0.54` | **`0`** (`0/1024`) | `1387` | `0.19` | `1817` | `0xb51a6691c52b2561` |
| `CANCEL_512` (`512x512x512`) | `35651584` | `495` (`hmma=241`) | `1.11` | `0.54` | **`0`** (`0/1024`) | — | — | — | `0x62fb214265ccb910` |
| `RANDOM_1024` (`1024x1024x1024`) | `142606336` | `2403` (`hmma=1466`) | `1.46` | `0.89` | **`0`** (`0/1024`) | `50582` | `0.04` | `1668` | `0x1efb9f68d043fae5` |
| `CANCEL_1024` (`1024x1024x1024`) | `142606336` | `2390` (`hmma=1462`) | `1.46` | `0.89` | **`0`** (`0/1024`) | `50585` | `0.04` | `8.82e18` | `0x3f2b79dff333e817` |
| `RANDOM_2048x1024x2048` (`2048x1024x2048`) | `427819008` | `8540` (`hmma=5804`) | **`1.48`** | **`1.00`** | **`0`** (`0/1024`) | `205795` | `0.04` | `1555` | `0x9fc744c340f31a9d` |
| **Sustained `1500`-iter `1024x1024x1024`** | `142606336` | `3883 ms` wall (`2207 ms` HMMA) | **`1.45`** | **`0.88`** | **`0`** | — | — | — | `0x1efb9f68d043fae5` |

## 2. Live 48-SM GB10 `ss2=5` Eisenstein FMM (0-ULP FP64)

| Shape | `payload_bytes` | `pre_us` | `hmma85_us` vs `dense_hmma_us` | `post_us` | `garner_us` | `total_gpu_us` | `ulp_max` (`mism`) | Tamper Control (`tamper_mism`) | Hash |
|---|---:|---:|---|---:|---:|---:|---|---|---|
| `B=256` (`512x512x512`) | `44564480` | `208` | `246` vs `244` | `233` | `82` | `769` | **`0`** (`0/262144`) | **`65536`** caught | `0x1f2ec7b6ec3e2ba0` |
| `B=512` (`1024x1024x1024`) | `178257920` | `668` | **`1186` vs `1479`** (`1.25x` HMMA) | `830` | `470` | `3154` | **`0`** (`0/1048576`) | **`262144`** caught | `0x49779fd8f0b6ba45` |

## 3. Negative Controls, SASS Audit & Grace-20 NEON Baseline

- **Executed Negative Controls (`receipts/gb10_live_spark.txt`):**
  - `GB10_NEG_CTRL_15P_UNDERFLOW` (`256x256x256`): `mism=64/64` (15-prime modulus underflow detected).
  - `GB10_NEG_CTRL_1BIT_FLIP` (`256x256x256`): `mism=64/64` (1-bit residue tamper detected).
  - `GB10_PLAIN_BF16_NEG_CTRL` (`256x256x256`, `1024x1024x1024`): `mism=256/256`, `mism=1024/1024`.
- **SM121 SASS Disassembly Audit (`receipts/nvdisasm_audit.txt`):** `8/8` hand-assembled SM121 kernels (`k0_rns_encode` through `k7_copy_cached`) decode with `err=0`, `unk=0`, `align_viol=0`.
- **20-Core Grace NEON FP64 CPU Baseline (`receipts/grace20_fp64_spark.txt`):** Pure `OM-2` `@ng a64 FMLA.2D` (`src/emit_grace_fp64_neon_ir.om`, `src/grace20_fp64_baseline.om`), `PASS` across `256^3..2048x1024x2048` (`0.040-0.077 TF/s` CPU FP64).

## 4. Files Packaged

- `src/gb10_rns_fp64_live.om` — Pure seeded `OM-2` 8-kernel SM121 VFIO live FP64-on-BF16 + `ss2=5` FMM + native `DFMA` engine.
- `src/emit_grace_fp64_neon_ir.om` & `src/grace20_fp64_baseline.om` — Pure seeded `OM-2` 20-core Grace NEON `FMLA.2D` baseline.
- `receipts/gb10_live_spark.txt`, `receipts/gb10_live_spark_repeat.txt`, `receipts/gb10_selftest_spark.txt`, `receipts/grace20_fp64_spark.txt`, `receipts/nvdisasm_audit.txt`.
