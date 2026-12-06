# omega-fmm

**Fast Matrix Multiplication (FMM) & Tensor Rank Frontier**

## What This Unlocks
Standalone Pure Seeded Omega (OM-2) + 1-PFLOP GB10 + Lean 4 verification suite attacking fast matrix multiplication tensor rank, 4x4 obstructions, F4/char-0 structured decompositions, and silicon lowering.

> **Honest Scope:** All open conjectures remain explicitly open unless unconditionally proved. Every claim in this repository is scoped strictly to the formally verified Lean 4 theorems, pure seeded `OM-2` witnesses, and hardware/audit receipts archived here.

This repository is a dedicated standalone mirror of the **Fast Matrix Multiplication (FMM) & Tensor Rank Frontier** track from [`omega-principia`](https://interplane.io/drakestapleton/omega-principia), preserving canonical Owl Library of Liberty numbering while making every paper, Lean proof, pure-`.om` source, and receipt directly browsable.

## Track Summary
- **3-Node `OMSC01` Capsules (`.omp`):** 37
- **Live Zenodo Publications:** 37
- **Lean 4 Proof Files (`.lean`):** 57
- **Pure Seeded `OM-2` Source Files (`.om`):** 153
- **Tracked Archive Files:** 755

## Archived Papers & Live Zenodo DOIs
| Paper Stem | Capsule (`.omp`) | Live Zenodo DOI |
| :--- | :--- | :--- |
| `char0_ternary_dyadic_structured_fmm_lean4` | `paper/char0_ternary_dyadic_structured_fmm_lean4.omp` | [10.5281/zenodo.24802784](https://zenodo.org/records/24802784) |
doi=10.5281/zenodo.24802784
url=https://zenodo.org/records/24802784
| `f2eps_border_rank_collider_structured_fmm_lean4` | `paper/f2eps_border_rank_collider_structured_fmm_lean4.omp` | [10.5281/zenodo.24800319](https://zenodo.org/records/24800319) |
doi=10.5281/zenodo.24800319
url=https://zenodo.org/records/24800319
| `fmm_2x2xp_shared_u_quad_world_records` | `paper/fmm_2x2xp_shared_u_quad_world_records.omp` | [10.5281/zenodo.24766138](https://zenodo.org/records/24766138) |
doi=10.5281/zenodo.24766138
url=https://zenodo.org/records/24766138
| `fmm_2x3xp_hyperoctahedral_triple_records` | `paper/fmm_2x3xp_hyperoctahedral_triple_records.omp` | [10.5281/zenodo.24766227](https://zenodo.org/records/24766227) |
doi=10.5281/zenodo.24766227
url=https://zenodo.org/records/24766227
| `fmm_3x3x10_r69_cr258_world_record` | `paper/fmm_3x3x10_r69_cr258_world_record.omp` | [10.5281/zenodo.24766118](https://zenodo.org/records/24766118) |
doi=10.5281/zenodo.24766118
url=https://zenodo.org/records/24766118
| `fmm_3x3x9_r63_cr207_world_record` | `paper/fmm_3x3x9_r63_cr207_world_record.omp` | [10.5281/zenodo.24766104](https://zenodo.org/records/24766104) |
doi=10.5281/zenodo.24766104
url=https://zenodo.org/records/24766104
| `fmm_4x5x5_r76_cr251_world_record` | `paper/fmm_4x5x5_r76_cr251_world_record.omp` | [10.5281/zenodo.24766114](https://zenodo.org/records/24766114) |
doi=10.5281/zenodo.24766114
url=https://zenodo.org/records/24766114
| `fmm_concavity_nonbinary_twin_sextant_monograph` | `paper/fmm_concavity_nonbinary_twin_sextant_monograph.omp` | [10.5281/zenodo.24767972](https://zenodo.org/records/24767972) |
doi=10.5281/zenodo.24767972
url=https://zenodo.org/records/24767972
| `fmm_exact_n6_structured_schemes_z_f2_lean4` | `paper/fmm_exact_n6_structured_schemes_z_f2_lean4.omp` | [10.5281/zenodo.24768646](https://zenodo.org/records/24768646) |
doi=10.5281/zenodo.24768646
url=https://zenodo.org/records/24768646
| `fmm_four_unbeaten_lille_world_records_zt_gb10_hmma_lean4` | `paper/fmm_four_unbeaten_lille_world_records_zt_gb10_hmma_lean4.omp` | [10.5281/zenodo.24785485](https://zenodo.org/records/24785485) |
doi=10.5281/zenodo.24785485
url=https://zenodo.org/records/24785485
| `fmm_multi_axis_4way_quadrant_world_records` | `paper/fmm_multi_axis_4way_quadrant_world_records.omp` | [10.5281/zenodo.24767267](https://zenodo.org/records/24767267) |
doi=10.5281/zenodo.24767267
url=https://zenodo.org/records/24767267
| `fmm_multi_kernel_two_sided_universality_records` | `paper/fmm_multi_kernel_two_sided_universality_records.omp` | [10.5281/zenodo.24767274](https://zenodo.org/records/24767274) |
doi=10.5281/zenodo.24767274
url=https://zenodo.org/records/24767274
| `fmm_octant_3axis_8way_quad_world_records` | `paper/fmm_octant_3axis_8way_quad_world_records.omp` | [10.5281/zenodo.24767295](https://zenodo.org/records/24767295) |
doi=10.5281/zenodo.24767295
url=https://zenodo.org/records/24767295
| `fmm_parametric_6c_plus_r_quad_world_records` | `paper/fmm_parametric_6c_plus_r_quad_world_records.omp` | [10.5281/zenodo.24767259](https://zenodo.org/records/24767259) |
doi=10.5281/zenodo.24767259
url=https://zenodo.org/records/24767259
| `fmm_six_lille_world_records_dyadic_collapse_lean4` | `paper/fmm_six_lille_world_records_dyadic_collapse_lean4.omp` | [10.5281/zenodo.24772322](https://zenodo.org/records/24772322) |
doi=10.5281/zenodo.24772322
url=https://zenodo.org/records/24772322
| `fmm_six_lille_world_records_nonunit_quadrant_lean4` | `paper/fmm_six_lille_world_records_nonunit_quadrant_lean4.omp` | [10.5281/zenodo.24772755](https://zenodo.org/records/24772755) |
doi=10.5281/zenodo.24772755
url=https://zenodo.org/records/24772755
| `fmm_six_lille_world_records_twin_isorank_dyadic_lean4` | `paper/fmm_six_lille_world_records_twin_isorank_dyadic_lean4.omp` | [10.5281/zenodo.24773104](https://zenodo.org/records/24773104) |
doi=10.5281/zenodo.24773104
url=https://zenodo.org/records/24773104
| `fmm_six_lille_world_records_twosided_dyadic_lean4` | `paper/fmm_six_lille_world_records_twosided_dyadic_lean4.omp` | [10.5281/zenodo.24773093](https://zenodo.org/records/24773093) |
doi=10.5281/zenodo.24773093
url=https://zenodo.org/records/24773093
| `fmm_six_lille_world_records_universal_ring_zt_lean4` | `paper/fmm_six_lille_world_records_universal_ring_zt_lean4.omp` | [10.5281/zenodo.24773101](https://zenodo.org/records/24773101) |
doi=10.5281/zenodo.24773101
url=https://zenodo.org/records/24773101
| `fmm_strict_rank_9x16x32_2685_world_records` | `paper/fmm_strict_rank_9x16x32_2685_world_records.omp` | [10.5281/zenodo.24766882](https://zenodo.org/records/24766882) |
doi=10.5281/zenodo.24766882
url=https://zenodo.org/records/24766882
| `fmm_zt_additions_collider` | `paper/fmm_zt_additions_collider.omp` | [10.5281/zenodo.24738562](https://zenodo.org/records/24738562) |
doi=10.5281/zenodo.24738562
url=https://zenodo.org/records/24738562
| `fmm_zt_additions_wave2_collider` | `paper/fmm_zt_additions_wave2_collider.omp` | [10.5281/zenodo.24739269](https://zenodo.org/records/24739269) |
doi=10.5281/zenodo.24739269
url=https://zenodo.org/records/24739269
| `fmm_zt_silicon_lowering_grace20_neon_gb10_hmma_lean4` | `paper/fmm_zt_silicon_lowering_grace20_neon_gb10_hmma_lean4.omp` | [10.5281/zenodo.24784940](https://zenodo.org/records/24784940) |
doi=10.5281/zenodo.24784940
url=https://zenodo.org/records/24784940
| `gb10_batched_48sm_fmm_hmma_speedup_lean4` | `paper/gb10_batched_48sm_fmm_hmma_speedup_lean4.omp` | [10.5281/zenodo.24802118](https://zenodo.org/records/24802118) |
doi=10.5281/zenodo.24802118
url=https://zenodo.org/records/24802118
| `gb10_sm121_ozaki_rns_fused_fmm_lean4` | `paper/gb10_sm121_ozaki_rns_fused_fmm_lean4.omp` | [10.5281/zenodo.24805125](https://zenodo.org/records/24805125) |
doi=10.5281/zenodo.24805125
url=https://zenodo.org/records/24805125
| `matmul4x4_hensel_collider` | `paper/matmul4x4_hensel_collider.omp` | [10.5281/zenodo.24729880](https://zenodo.org/records/24729880) |
doi=10.5281/zenodo.24729880
url=https://zenodo.org/records/24729880
| `matmul_dyadic_world_records` | `paper/matmul_dyadic_world_records.omp` | [10.5281/zenodo.24733821](https://zenodo.org/records/24733821) |
doi=10.5281/zenodo.24733821
url=https://zenodo.org/records/24733821
| `matmul_tensor_rank_and_lower_bound_breakthrough` | `paper/matmul_tensor_rank_and_lower_bound_breakthrough.omp` | [10.5281/zenodo.24737762](https://zenodo.org/records/24737762) |
doi=10.5281/zenodo.24737762
url=https://zenodo.org/records/24737762
| `matmul_universal_lb` | `paper/matmul_universal_lb.omp` | [10.5281/zenodo.24732045](https://zenodo.org/records/24732045) |
doi=10.5281/zenodo.24732045
url=https://zenodo.org/records/24732045
| `om_ozaki_fp32_bf16_hmma_fmm_stability_lean4` | `paper/om_ozaki_fp32_bf16_hmma_fmm_stability_lean4.omp` | [10.5281/zenodo.24803317](https://zenodo.org/records/24803317) |
doi=10.5281/zenodo.24803317
url=https://zenodo.org/records/24803317
| `strassen_laderman_asymptotic_exponent_hierarchy_lean4` | `paper/strassen_laderman_asymptotic_exponent_hierarchy_lean4.omp` | [10.5281/zenodo.24771430](https://zenodo.org/records/24771430) |
doi=10.5281/zenodo.24771430
url=https://zenodo.org/records/24771430
| `su3_gb10_v6_full_lat16_million_matmul` | `paper/su3_gb10_v6_full_lat16_million_matmul.omp` | [10.5281/zenodo.24892506](https://zenodo.org/records/24892506) |
doi=10.5281/zenodo.24892506
url=https://zenodo.org/records/24892506
| `universal_alder_strassen_triangular_matrix_rank_lean4` | `paper/universal_alder_strassen_triangular_matrix_rank_lean4.omp` | [10.5281/zenodo.24771229](https://zenodo.org/records/24771229) |
doi=10.5281/zenodo.24771229
url=https://zenodo.org/records/24771229
| `universal_fmm_duality_brockett_dobkin_lean4` | `paper/universal_fmm_duality_brockett_dobkin_lean4.omp` | [10.5281/zenodo.24770064](https://zenodo.org/records/24770064) |
doi=10.5281/zenodo.24770064
url=https://zenodo.org/records/24770064
| `universal_structured_fmm_bounds_dual_dichotomy_lean4` | `paper/universal_structured_fmm_bounds_dual_dichotomy_lean4.omp` | [10.5281/zenodo.24793763](https://zenodo.org/records/24793763) |
doi=10.5281/zenodo.24793763
url=https://zenodo.org/records/24793763
| `winograd_exact_rank_2x2x2_arbitrary_field_lean4` | `paper/winograd_exact_rank_2x2x2_arbitrary_field_lean4.omp` | [10.5281/zenodo.24768281](https://zenodo.org/records/24768281) |
doi=10.5281/zenodo.24768281
url=https://zenodo.org/records/24768281
| `winograd_fiduccia_zalcstein_poly_rank_dichotomy_lean4` | `paper/winograd_fiduccia_zalcstein_poly_rank_dichotomy_lean4.omp` | [10.5281/zenodo.24770430](https://zenodo.org/records/24770430) |

## Reproducing & Verifying Locally
```sh
shasum -a 256 -c docs/evidence/SHA256SUMS.txt
for f in paper/*.omp; do omega-inspector verify-capsule "$f" --json; done
```

## License & Author
- **Author:** M. Drake Stapleton (ORCID [0009-0002-6890-7111](https://orcid.org/0009-0002-6890-7111))
- **License:** `Apache-2.0 WITH LLVM-exception` (see [LICENSE](LICENSE) and [NOTICE](NOTICE)).
