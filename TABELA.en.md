# What size fits on my PC

Choose based on the detected RAM. The sum of RAM + VRAM is only a reference; unified memory is counted once. The ranges are contiguous: 30–45.9 means 30 ≤ RAM < 46, including readings such as 45.99. These are conservative kit groupings, not new official requirements.

| Memory | Detected RAM | Options (text identical to the Portuguese script) |
|---|---|---|
| RAM + discrete graphics card | <30 GB | Sem indicação automática segura |
| RAM + discrete graphics card | 30–45,9 GB | Gyro-S; Coder |
| RAM + discrete graphics card | 46–61,9 GB | Q2_0; IQ2_XS |
| RAM + discrete graphics card | 62–93,9 GB | IQ3_XXS; IQ3_S |
| RAM + discrete graphics card | 94–125,9 GB | Q2_0; IQ2_XS; IQ3_XXS; IQ3_S; UD-IQ4_XS; UD-Q4_K_XL |
| RAM + discrete graphics card | ≥126 GB | Q2_0; IQ2_XS; IQ3_XXS; IQ3_S; UD-IQ4_XS; UD-Q4_K_XL; UD-Q5_K_XL; UD-Q6_K_XL |
| Unified: Mac / DGX Spark | <30 GB | Sem indicação automática segura |
| Unified: Mac / DGX Spark | 30–45,9 GB | Sem indicação automática segura |
| Unified: Mac / DGX Spark | 46–61,9 GB | IQ2_XS (Mac) |
| Unified: Mac / DGX Spark | 62–93,9 GB | IQ3_XXS (Mac); IQ3_S (Mac) |
| Unified: Mac / DGX Spark | 94–125,9 GB | IQ3_S (Mac ou DGX Spark de 128 GB); NVFP4 (somente DGX Spark de 128 GB) |
| Unified: Mac / DGX Spark | ≥126 GB | IQ3_S (Mac ou DGX Spark de 128 GB); NVFP4 (somente DGX Spark de 128 GB) |

Estimated headroom: detected RAM − experts − 10 GB. Experts: Q2_0 34; IQ2_XS 35,5; IQ3_XXS 43; IQ3_S 50; Coder 23; Unsloth UD-IQ4_XS 72, UD-Q4_K_XL 88, UD-Q5_K_XL 108 and UD-Q6_K_XL 118 GB. Headroom below 3 GB: “fits tightly”; a negative value won’t fit in normal mode. In the 30–45.9 range, a compatible GPU with at least 12 GB is required; Coder uses little RAM and SSD space, with a speed loss. For Gyro-S, the documentation only gives combined memory: reference headroom = RAM + VRAM − 27,6 − 10 GB; this does not confirm how memory is divided between the two.

Unified memory: the same ranges, without adding VRAM. Mac requires Apple Silicon and macOS 15+; check the package in the plan. Spark options apply only to the documented DGX Spark with 128 GB nominal memory, even if the system reads 125 GB. Other ARM systems are unconfirmed. On Spark, NVFP4 uses a 68 GB expert file with mmap: RAM − 68 − 10 is only a reference, because context, cache and table also compete for memory. Q2_0 and Gyro do not run on Spark.

Disk: Q2_0, IQ2_XS and IQ3_XXS have a combined download range of 66–76 GB; the script compares against 76 GB. IQ3_S: 84 GB is a DGX Spark reference, not a universal figure for x86; confirm with --plan after installing. Gyro-S: 58,5 GB. Coder: ~58,6 GB, kit estimate (29,6 + ~29). Unsloth: 94/111/158/169 GB in the order listed; NVFP4: 128 GB. Reserve extra space for auxiliary files and preparation. IQ3_S requires few things to be open; Q8_0 is not included in the automatic list: ~136 GB for experts alone.

Fontes / Sources / Fuentes: [MODELS.md](docs-oficiais/MODELS.md), [DGX_SPARK_LINUX.md](docs-oficiais/DGX_SPARK_LINUX.md), [FATOS.md](FATOS.md).
