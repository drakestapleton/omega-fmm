<p align="center"><img src="assets/profile.jpg" width="240" alt="omega-fmm emblem" /></p>

# `omega-fmm` — Loop 3 Permissionless Scoreboards: Fast Matrix Multiplication, Tensor Rank & Exact FP64-on-BF16 Silicon Bridge

> **Machine-Native Habitat & Loop 3 Positioning (Permissionless Scoreboards, Not Gatekeepers):** Zero cold-outreach pitches to skeptical maintainers and zero waiting in line for journal peer review. `omega-fmm` is the tensor-rank and exact matrix-multiplication scoreboard engine inside the **Machine-Native Habitat & Closed-Loop Compounding** stack — external credibility comes strictly from self-verifying, permissionless wins on the canonical University of Lille FMM leaderboard (`71/71` live-unbeaten schemes, `-3,336` multiplications) and reproducible single-command offline verification challenges (`sh scripts/verify_omega_fmm.sh`) paired with live 48-SM Blackwell GB10 silicon execution (`XID_DELTA=0`, `0 ULP`).
>
> **Non-Negotiable Epistemic Floor:** `0 sorry`, `0 native_decide`, `-DwarningAsError=true`, mandatory load-bearing negative controls and mutation kills (`16/16` Lean 4 `neg_ctrl_*` refuted + `2/2` Brent-equation tamper kills), multi-node bit-exact parity across `44/44` 672-byte `OMSC01` capsules, `XID_DELTA=0` on live GB10 silicon (`FULL_WORKLOAD_GPU_PASS`), and explicit `OPEN` / `NOT_QUALIFIED` boundaries (never conflating unexecuted hardware paths with passing verdicts). Nothing for sale, no login, no telemetry.

## What This Unlocks
Think of matrix multiplication as the engine block inside scientific simulation, neural networks, and numerical linear algebra: every multiplication saved inside a small base tile multiplies across every level of recursion. `omega-fmm` packages **71 live-unbeaten Fast Matrix Multiplication (FMM) world records** against the University of Lille FMM table (**`-3,336` total multiplications saved**, zero ties, zero losses as of the `2026-12-06` live audit), an **uncharted `n = 6` strict-ternary atlas**, and a **live 48-SM Blackwell GB10 0-ULP FP64-on-BF16 Eisenstein-RNS + `ss2=5` FMM engine** (`24.10x` end-to-end / `35.46x` HMMA speedup over native SM121 `DFMA`, `1.25x` HMMA speedup on `ss2=5` at `B=512`, `0 ULP`) — all backed by **100% pure seeded Omega (`OM-2`) exact verifiers** (zero C, zero `gcc`, zero CUDA, zero Python runtime dependencies), **Lean 4 formal theorems** (`0 sorry`, `0 native_decide`, standard core axioms), and **44 live Zenodo `OMSC01` capsules**.

> **Honest Scope:** The asymptotic matrix multiplication exponent $\omega$ remains open (`2 <= omega < 2.371552`), and open base-rank conjectures (e.g., exact rank of $4 \times 4$ over $\mathbb{Z}$) remain explicitly open unless unconditionally proved. Every claim in this repository is scoped strictly to the exact integer Brent equations verified here, the archived Lean 4 theorems, and the hardware/audit receipts in `receipts/` and `experiments/`.

---

## Flagship Verified Milestones

| Milestone | Headline Result | Verification Artifact |
| :--- | :--- | :--- |
| **71 Live-Unbeaten Lille FMM World Records** | **71 / 71** strictly beat `fmm.univ-lille.fr` (`2026-12-06`), **`-3,336`** total multiplications saved (`46` over $\mathbb{Z}_T = \{-1,0,+1\}$, `25` over $\mathbb{Z}[1/2]$ at exact scale `64`) | [`lille_71_world_records.csv`](experiments/impact_pack_2026/packets/lille_fmm_71_unbeaten/lille_71_world_records.csv), [`fmm-schema.json`](experiments/impact_pack_2026/packets/lille_fmm_71_unbeaten/fmm-schema.json), [`DIFF_VS_LIVE_20261206.md`](experiments/impact_pack_2026/packets/lille_fmm_71_unbeaten/DIFF_VS_LIVE_20261206.md) |
| **Flagship `<9, 16, 32: 2676>` (`Z_T`)** | **`-80` multiplications** vs live Lille `2756`; all **`21,233,664`** exact integer Brent equations verified `bad = 0` (`144` errors caught on 1-entry sign-flip tamper) | [`WR_9x16x32_r2676_ZT.txt`](experiments/impact_pack_2026/packets/lille_fmm_71_unbeaten/WR_9x16x32_r2676_ZT.txt), [`verify_fmm_brent_gemm.om`](experiments/impact_pack_2026/verify_fmm_brent_gemm.om) |
| **Flagship `<9, 16, 19: 1674>` (`Z_T`)** | **`-28` multiplications** vs live Lille `1702`; all **`7,485,696`** exact integer Brent equations verified `bad = 0` (`12` errors caught on tamper) + exact `256x64x512` GEMM parity | [`WR_9x16x19_r1674_ZT.txt`](experiments/impact_pack_2026/packets/lille_fmm_71_unbeaten/WR_9x16x19_r1674_ZT.txt), [`verify_fmm_brent_gemm.om`](experiments/impact_pack_2026/verify_fmm_brent_gemm.om) |
| **Uncharted `n = 6` Strict-Ternary Atlas** | Exact characteristic-0 and $\mathbb{F}_2$ structured schemes & low-growth ternary decompositions (`n = 3, 4, 5, 6`) | [`Char0N6TernaryAtlas.lean`](proofs/Char0N6TernaryAtlas.lean), [`fmm_exact_n6_structured_schemes_z_f2_lean4.omp`](paper/fmm_exact_n6_structured_schemes_z_f2_lean4.omp) |
| **`0-ULP` FP64-on-BF16 Eisenstein-RNS Bridge (Formal + Live 48-SM GB10)** | **Live 48-SM Blackwell GB10 (`SM121`, Zero-CUDA VFIO v6):** `1.48 TF/s` effective FP64 `HMMA` (`1.00 TF/s` e2e), **`24.10x` e2e / `35.46x` HMMA** speedup over native `DFMA` (`0 ULP` vs `1555..8.82e18 ULP`), **`1.25x` HMMA** speedup on live `ss2=5` Eisenstein FMM (`B=512`, `0 ULP`), `scope=FULL_WORKLOAD_GPU_PASS`, `workload_kind=gemm`, `payload_bytes=427819008`, `gemm_shape=2048x1024x2048`, `XID_DELTA=0` | [10.5281/zenodo.24957917](https://zenodo.org/records/24957917), [`RECEIPT.md`](experiments/gb10_fp64_live/RECEIPT.md), [`OmegaRnsFp64OnBf16Hmma.lean`](proofs/OmegaRnsFp64OnBf16Hmma.lean), [`OmegaRnsHmmaBridge.lean`](proofs/OmegaRnsHmmaBridge.lean), [`gb10_live_48sm_fp64_on_bf16_hmma_ss2_fmm_lean4.omp`](paper/gb10_live_48sm_fp64_on_bf16_hmma_ss2_fmm_lean4.omp) |

---

## One-Command Offline Verification

```sh
sh scripts/verify_omega_fmm.sh
```

This standalone script verifies:
1. Canonical `Apache-2.0 WITH LLVM-exception` `LICENSE` digest (`c4cdd93a...`) and zero C/C++/CUDA files (`.c`/`.h`/`.cu`).
2. JSON integrity of `fmm-schema.json` and all 71 unbeaten rows (`-3,336` mults) in `lille_71_world_records.csv`.
3. Cryptographic integrity of all **44 / 44** `OMSC01` capsules (`paper/*.omp`) via `omega-inspector verify-capsule`.
4. Static hazard scan (`omega-inspector scan --strict`, `rc=0 CLEAN`) and live native compilation + execution of `experiments/impact_pack_2026/verify_fmm_brent_gemm.om` (**`28,719,360` exact integer Brent equations**, `bad=0`, `2/2` tamper negative controls caught, plus `256x64x512` exact GEMM spec).
5. Full repository checksum manifest `docs/evidence/SHA256SUMS.txt` (`100% OK`).

---

## Formal Lean 4 Verification (`#print axioms` & Broken-Model Negative Controls)

Standalone zero-Mathlib Lean 4 proofs in `proofs/` (`proofs/OmegaRnsFp64OnBf16Hmma.lean`, `proofs/Char0N6TernaryAtlas.lean`, `experiments/fmm_silicon_lowering/lean/FmmBlockLifting.lean`) compile cleanly under Lean `4.32.2` (`rc=0`) with:
- `sorry_count: 0`, `native_decide_count: 0`
- `axioms: [propext, Classical.choice, Quot.sound]` (`[]` axiom-free on finite RNS modulus checks, `[propext]` on `Char0N6TernaryAtlas`, `[propext, Quot.sound]` on `FmmBlockLifting`)
- **Broken-model negative controls refuted (`16/16 PASS`):** `neg_ctrl_bf16_257_loses_lsb`, `neg_ctrl_fp32_2pow24_plus1_loses_lsb`, `neg_ctrl_fp64_2pow53_plus1_loses_lsb`, `neg_ctrl_hmma_k1166_loses_exactness`, `neg_ctrl_15p_fails_k64_uncancelled`, `neg_ctrl_16p_uncancelled_k1024_exceeds_m16`, `neg_ctrl_ss2_fp64_drop_term0_fails`, `neg_ctrl_kt6_tern_drop0`, `neg_ctrl_uk6_tern_drop0`, `neg_ctrl_kk6_tern_drop0`, `neg_ctrl_kk6_wrong_tgt`, and `5/5` `FmmBlockLifting.neg_ctrl_*`.

## Track Summary
- **`OMSC01` Capsules (`.omp`):** 44
- **Live Zenodo Publications:** 44
- **Lean 4 Proof Files (`.lean`):** 73
- **Pure Seeded `OM-2` Source Files (`.om`):** 171
- **Upstream Lille FMM Packet:** `71/71` unbeaten schemes (`-3,336` mults) + `fmm-schema.json`

## Archived Papers & Live Zenodo DOIs

| Paper Stem | Capsule (`.omp`) | Live Zenodo DOI |
| :--- | :--- | :--- |
| `char0_ternary_dyadic_structured_fmm_lean4` | `paper/char0_ternary_dyadic_structured_fmm_lean4.omp` | [10.5281/zenodo.24802784](https://zenodo.org/records/24802784) |
| `char0_ternary_n34_low_growth_bf16_ozaki_lean4` | `paper/char0_ternary_n34_low_growth_bf16_ozaki_lean4.omp` | [10.5281/zenodo.24804491](https://zenodo.org/records/24804491) |
| `f2eps_border_rank_collider_structured_fmm_lean4` | `paper/f2eps_border_rank_collider_structured_fmm_lean4.omp` | [10.5281/zenodo.24800319](https://zenodo.org/records/24800319) |
| `fmm_2x2xp_shared_u_quad_world_records` | `paper/fmm_2x2xp_shared_u_quad_world_records.omp` | [10.5281/zenodo.24766138](https://zenodo.org/records/24766138) |
| `fmm_2x3xp_hyperoctahedral_triple_records` | `paper/fmm_2x3xp_hyperoctahedral_triple_records.omp` | [10.5281/zenodo.24766227](https://zenodo.org/records/24766227) |
| `fmm_3x3x10_r69_cr258_world_record` | `paper/fmm_3x3x10_r69_cr258_world_record.omp` | [10.5281/zenodo.24766118](https://zenodo.org/records/24766118) |
| `fmm_3x3x9_r63_cr207_world_record` | `paper/fmm_3x3x9_r63_cr207_world_record.omp` | [10.5281/zenodo.24766104](https://zenodo.org/records/24766104) |
| `fmm_4x5x5_r76_cr251_world_record` | `paper/fmm_4x5x5_r76_cr251_world_record.omp` | [10.5281/zenodo.24766114](https://zenodo.org/records/24766114) |
| `fmm_concavity_nonbinary_twin_sextant_monograph` | `paper/fmm_concavity_nonbinary_twin_sextant_monograph.omp` | [10.5281/zenodo.24767972](https://zenodo.org/records/24767972) |
| `fmm_exact_n6_structured_schemes_z_f2_lean4` | `paper/fmm_exact_n6_structured_schemes_z_f2_lean4.omp` | [10.5281/zenodo.24768646](https://zenodo.org/records/24768646) |
| `fmm_four_unbeaten_lille_world_records_zt_gb10_hmma_lean4` | `paper/fmm_four_unbeaten_lille_world_records_zt_gb10_hmma_lean4.omp` | [10.5281/zenodo.24785485](https://zenodo.org/records/24785485) |
| `fmm_multi_axis_4way_quadrant_world_records` | `paper/fmm_multi_axis_4way_quadrant_world_records.omp` | [10.5281/zenodo.24767267](https://zenodo.org/records/24767267) |
| `fmm_multi_kernel_two_sided_universality_records` | `paper/fmm_multi_kernel_two_sided_universality_records.omp` | [10.5281/zenodo.24767274](https://zenodo.org/records/24767274) |
| `fmm_octant_3axis_8way_quad_world_records` | `paper/fmm_octant_3axis_8way_quad_world_records.omp` | [10.5281/zenodo.24767295](https://zenodo.org/records/24767295) |
| `fmm_parametric_6c_plus_r_quad_world_records` | `paper/fmm_parametric_6c_plus_r_quad_world_records.omp` | [10.5281/zenodo.24767259](https://zenodo.org/records/24767259) |
| `fmm_six_lille_world_records_dyadic_collapse_lean4` | `paper/fmm_six_lille_world_records_dyadic_collapse_lean4.omp` | [10.5281/zenodo.24772322](https://zenodo.org/records/24772322) |
| `fmm_six_lille_world_records_nonunit_quadrant_lean4` | `paper/fmm_six_lille_world_records_nonunit_quadrant_lean4.omp` | [10.5281/zenodo.24772755](https://zenodo.org/records/24772755) |
| `fmm_six_lille_world_records_twin_isorank_dyadic_lean4` | `paper/fmm_six_lille_world_records_twin_isorank_dyadic_lean4.omp` | [10.5281/zenodo.24773104](https://zenodo.org/records/24773104) |
| `fmm_six_lille_world_records_twosided_dyadic_lean4` | `paper/fmm_six_lille_world_records_twosided_dyadic_lean4.omp` | [10.5281/zenodo.24773093](https://zenodo.org/records/24773093) |
| `fmm_six_lille_world_records_universal_ring_zt_lean4` | `paper/fmm_six_lille_world_records_universal_ring_zt_lean4.omp` | [10.5281/zenodo.24773101](https://zenodo.org/records/24773101) |
| `fmm_strict_rank_9x16x32_2685_world_records` | `paper/fmm_strict_rank_9x16x32_2685_world_records.omp` | [10.5281/zenodo.24766882](https://zenodo.org/records/24766882) |
| `fmm_zt_additions_collider` | `paper/fmm_zt_additions_collider.omp` | [10.5281/zenodo.24738562](https://zenodo.org/records/24738562) |
| `fmm_zt_additions_wave2_collider` | `paper/fmm_zt_additions_wave2_collider.omp` | [10.5281/zenodo.24739269](https://zenodo.org/records/24739269) |
| `fmm_zt_silicon_lowering_grace20_neon_gb10_hmma_lean4` | `paper/fmm_zt_silicon_lowering_grace20_neon_gb10_hmma_lean4.omp` | [10.5281/zenodo.24784940](https://zenodo.org/records/24784940) |
| `gb10_batched_48sm_fmm_hmma_speedup_lean4` | `paper/gb10_batched_48sm_fmm_hmma_speedup_lean4.omp` | [10.5281/zenodo.24802118](https://zenodo.org/records/24802118) |
| `gb10_live_48sm_fp64_on_bf16_hmma_ss2_fmm_lean4` | `paper/gb10_live_48sm_fp64_on_bf16_hmma_ss2_fmm_lean4.omp` | [10.5281/zenodo.24957917](https://zenodo.org/records/24957917) |
| `gb10_sm121_ozaki_rns_fused_fmm_lean4` | `paper/gb10_sm121_ozaki_rns_fused_fmm_lean4.omp` | [10.5281/zenodo.24805125](https://zenodo.org/records/24805125) |
| `matmul4x4_hensel_collider` | `paper/matmul4x4_hensel_collider.omp` | [10.5281/zenodo.24729880](https://zenodo.org/records/24729880) |
| `matmul_dyadic_world_records` | `paper/matmul_dyadic_world_records.omp` | [10.5281/zenodo.24733821](https://zenodo.org/records/24733821) |
| `matmul_tensor_rank_and_lower_bound_breakthrough` | `paper/matmul_tensor_rank_and_lower_bound_breakthrough.omp` | [10.5281/zenodo.24737762](https://zenodo.org/records/24737762) |
| `matmul_universal_lb` | `paper/matmul_universal_lb.omp` | [10.5281/zenodo.24732045](https://zenodo.org/records/24732045) |
| `om_ozaki_fp32_bf16_hmma_fmm_stability_lean4` | `paper/om_ozaki_fp32_bf16_hmma_fmm_stability_lean4.omp` | [10.5281/zenodo.24803317](https://zenodo.org/records/24803317) |
| `omega_finite_to_ieee_rns_witt_bridge_lean4` | `paper/omega_finite_to_ieee_rns_witt_bridge_lean4.omp` | [10.5281/zenodo.24803608](https://zenodo.org/records/24803608) |
| `omega_rns_fp64_on_bf16_hmma_lean4` | `paper/omega_rns_fp64_on_bf16_hmma_lean4.omp` | [10.5281/zenodo.24807457](https://zenodo.org/records/24807457) |
| `omega_rns_hmma_cutoff_bridge_lean4` | `paper/omega_rns_hmma_cutoff_bridge_lean4.omp` | [10.5281/zenodo.24804634](https://zenodo.org/records/24804634) |
| `phase5_knockouts_1pflop` | `paper/phase5_knockouts_1pflop.omp` | [10.5281/zenodo.24908513](https://zenodo.org/records/24908513) |
| `sieve_erdos_1pflop` | `paper/sieve_erdos_1pflop.omp` | [10.5281/zenodo.24903539](https://zenodo.org/records/24903539) |
| `strassen_laderman_asymptotic_exponent_hierarchy_lean4` | `paper/strassen_laderman_asymptotic_exponent_hierarchy_lean4.omp` | [10.5281/zenodo.24771430](https://zenodo.org/records/24771430) |
| `su3_gb10_v6_full_lat16_million_matmul` | `paper/su3_gb10_v6_full_lat16_million_matmul.omp` | [10.5281/zenodo.24892506](https://zenodo.org/records/24892506) |
| `universal_alder_strassen_triangular_matrix_rank_lean4` | `paper/universal_alder_strassen_triangular_matrix_rank_lean4.omp` | [10.5281/zenodo.24771229](https://zenodo.org/records/24771229) |
| `universal_fmm_duality_brockett_dobkin_lean4` | `paper/universal_fmm_duality_brockett_dobkin_lean4.omp` | [10.5281/zenodo.24770064](https://zenodo.org/records/24770064) |
| `universal_structured_fmm_bounds_dual_dichotomy_lean4` | `paper/universal_structured_fmm_bounds_dual_dichotomy_lean4.omp` | [10.5281/zenodo.24793763](https://zenodo.org/records/24793763) |
| `winograd_exact_rank_2x2x2_arbitrary_field_lean4` | `paper/winograd_exact_rank_2x2x2_arbitrary_field_lean4.omp` | [10.5281/zenodo.24768281](https://zenodo.org/records/24768281) |
| `winograd_fiduccia_zalcstein_poly_rank_dichotomy_lean4` | `paper/winograd_fiduccia_zalcstein_poly_rank_dichotomy_lean4.omp` | [10.5281/zenodo.24770430](https://zenodo.org/records/24770430) |

## Ecosystem Links
- **Umbrella Proof Library:** [`omega-principia`](https://github.com/drakestapleton/omega-principia)
- **Sibling Standalone Math Repos:** [`omega-math`](https://github.com/drakestapleton/omega-math) (Analytic Number Theory Phase-7/8 Prime Gaps & Open Erdos #302 + Zero-Alloc NTT Big-Math) · [`omega-qecc`](https://github.com/drakestapleton/omega-qecc) (QECC & 2D qLDPC Codes) · [`omega-combinatorics`](https://github.com/drakestapleton/omega-combinatorics) (Legendre Pairs & Butson Hadamard) · [`omega-atsp`](https://github.com/drakestapleton/omega-atsp) (Exact ATSP)

## License & Author
- **Author:** M. Drake Stapleton (ORCID [0009-0002-6890-7111](https://orcid.org/0009-0002-6890-7111))
- **License:** `Apache-2.0 WITH LLVM-exception` (see [LICENSE](LICENSE) and [NOTICE](NOTICE)).
