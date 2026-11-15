# What size fits on my PC

In normal mode, choose based on **RAM: experts + about 10 GB for the system and programs**. A larger GPU makes it faster, but does not reduce that RAM requirement outside low-RAM mode. RAM + VRAM is only a reference; unified memory is counted once.
**Choose the largest that fits comfortably in RAM**. The table groups the documentation’s estimates by range; it is not a guarantee that it will work.
The model weights don’t include everything: leave space for the system, context (the text the model considers at once), and other applications.

Q2_0, IQ2_XS, IQ3_XXS, IQ3_S are sizes (packages) of the same model; ISTA-DASLab and Unsloth are the ones who prepared each package.

| Total memory / machine | What to consider | Relative speed and quality |
|---|---|---|
| 32 GB total | 32 GB total (RAM + VRAM) cannot fit any of the four original packages in full. Don’t confuse this with 32 GB of RAM plus a GPU, which is the case in the next row. | The total alone doesn’t confirm another model; check the RAM and GPU requirements. |
| 40–47 GB total — typical gaming PC (e.g., 12 GB GPU + 32 GB RAM = 44 GB) | With 32 GB of RAM and a 12–16 GB GPU, consider **Gyro-S for general use** (27,6 GB combining RAM and GPU; 58,5 GB download) or **Coder for code**, in low-RAM mode. Gyro is a way of compressing that uses less memory and is slower. A 16 GB GPU brings the total to 48 GB, but it still falls into this case. | Gyro-S is the smallest, has lower quality, and is slower. Coder is aimed at code; with a small GPU, reading from the SSD makes it much slower. |
| Alternative: Qwen3.6-35B-A3B | 32 to 52 GB of RAM, depending on the package; this is a RAM requirement, not the RAM + VRAM total. | Smaller model; don’t extrapolate the speed of Qwen3.8 packages. |
| Alternative: DeepSeek V4.1-Flash | GPU with 12 GB or more + 46–64 GB of RAM + 257 GB of disk for the 2.00 bpw package (bits per model weight). The README distinguishes download size from free space: about 265 GB free. | RTX 3060 12 GB + 46 GB RAM: 9 to 11 response tokens/s in the README, Strata 0.2.5. |
| 48 GB RAM | Q2_0: 34 GB for experts + 10 GB; IQ2_XS: 35.5 GB + 10 GB. Headroom = read RAM − experts − 10 GB. With 46 GB read: 2 GB / 0.5 GB. If under 3 GB: fits tightly: prefer the smaller one, or close programs. | Q2_0: faster, good. IQ2_XS: fast, better. |
| 64 GB RAM | IQ3_XXS: 43 GB for experts + 10 GB; IQ3_S: 50 GB + 10 GB. Headroom = read RAM − experts − 10 GB. With 62.5 GB read: 9.5 GB / 2.5 GB. If under 3 GB: fits tightly: prefer the smaller one, or close programs. IQ3_S with few things open. | IQ3_XXS: slower, great. IQ3_S: slowest, best. |
| 96 GB RAM | The four ISTA-DASLab packages are candidates. Unsloth UD-IQ4_XS requires ~72 GB of RAM; UD-Q4_K_XL, ~88 GB of RAM. The total does not replace this requirement. | On the 32 GB R9700: UD-Q4_K_XL gets 63 tokens/s for narrative and 87 for code; IQ3_S on the same card: 75 and 95. UD-IQ4_XS has no speed entry in this table. Historical measurements, engines earlier than 0.1.45.3 (MODELS.md); these are not a promise for a 96 GB PC. |
| 128+ GB RAM | ISTA-DASLab with more room for the system. Compare Unsloth against actual RAM: Q8_0 still requires ~136 GB of RAM, so 128 GB total is not enough. | IQ3_S ties the full model in published tests; this is not a guarantee for every task. |
| DGX Spark | 128 GB unified, counted once. IQ3_S or NVFP4 (NVIDIA’s 4-bit format for newer GPUs); terminal only. DGX Spark is a compact NVIDIA computer with 128 GB of unified memory. Q2_0 and Gyro don’t run on Linux ARM64 (64-bit ARM processor architecture). | IQ3_S: about 46 tokens/s, measured by the project on this machine. |
| Apple Silicon Mac | Unified memory is counted once. macOS 15 or later; check the compatible package and plan. The Mac package does not support Intel Macs. | Don’t transfer NVIDIA GPU speed figures to the Mac. |

The docs state literally: With 64 GB of RAM every size fits (IQ3_S with little else open). With 48 GB, Q2_0 and IQ2_XS fit. (MODELS.md).

## The split matters

| Package | Experts in RAM | RAM with ~10 GB spare |
|---|---:|---:|
| Q2_0 | 34 GB | ~44 GB |
| IQ2_XS | 35,5 GB | ~45,5 GB |
| IQ3_XXS | 43 GB | ~53 GB |
| IQ3_S | 50 GB | ~60 GB |
| Coder | 23 GB | ~33 GB |

These thresholds also guide the script between the 48/64 GB ranges; 32 GB with a suitable GPU is the special low-RAM case for Coder.
The documentation calls for about 10 GB beyond the experts for the system and programs. A larger GPU makes it faster, but does not reduce that RAM requirement outside low-RAM mode.
That’s why 48 GB total is not the same as 48 GB of RAM. The speed scale above compares the original packages with one another, not computers.

## Unsloth: more bits, more RAM

Quantization means storing the model’s numbers with fewer bits (units of information). More bits can preserve the numbers better, but use more memory.
The documentation’s recommendation starts with ISTA-DASLab, then Unsloth, Gyro, and others, depending on compatibility. Setup may select another option.

| Package | Download | RAM for all experts | Same first token choice as Q8_0 |
|---|---:|---:|---:|
| UD-IQ4_XS | 94 GB | ~72 GB | 88,9% |
| UD-Q4_K_XL | 111 GB | ~88 GB | 93,1% |
| UD-Q5_K_XL | 158 GB | ~108 GB | 94,6% |
| UD-Q6_K_XL | 169 GB | ~118 GB | 94,6% |
| Q8_0 | 188 GB | ~136 GB | 100% |

A token is a piece of text. The percentage measures agreement on the first token choice, not an overall intelligence score.
IQ3_S scores 87,7% in this comparison; Q8_0 is the reference.

## Low-RAM mode

With 32 GB of RAM and a 24 GB GPU, the documentation describes Q2_0, IQ2_XS, and Coder. With 32 GB of RAM and a 12–16 GB GPU, it describes Coder.
Setup keeps in RAM what is not on the GPU and reads files as needed. With a small GPU, more experts come from the SSD, making it much slower.
Setup selects this mode. **There is no `--low-ram` flag in `strata launch`.**

## Disk is not memory

An SSD is storage; NVMe is a fast SSD interface. Don’t confuse Q2_0’s 37,6 GB of memory with download size.
The three smallest original packages download 66–76 GB, excluding auxiliary files; IQ3_S on DGX Spark downloads 84 GB. Unsloth reaches 188 GB.
Leave extra space for preparation and auxiliary files; the documentation does not set a universal disk-space buffer.

Download on an x86 PC: for IQ3_S/IQ3_XXS, --plan shows the download size. MODELS.md gives 66–76 GB as the combined range for the three smallest original packages, without specifying an individual figure for IQ3_XXS. The 84 GB for IQ3_S is a DGX Spark reference. Reserve extra space for helpers and preparation.

For unrecognized shared memory, use `QT_UNIFICADA=1 bash ferramentas/qual_tamanho.sh` to count RAM once.

Sources: [docs-oficiais/MODELS.md](https://github.com/inematds/strata-no-seu-pc/blob/main/docs-oficiais/MODELS.md) (Pick by memory, Will it fit?, Unsloth), [docs-oficiais/INSTALL.md](https://github.com/inematds/strata-no-seu-pc/blob/main/docs-oficiais/INSTALL.md), [docs-oficiais/DGX_SPARK_LINUX.md](https://github.com/inematds/strata-no-seu-pc/blob/main/docs-oficiais/DGX_SPARK_LINUX.md) and [FATOS.md](https://github.com/inematds/strata-no-seu-pc/blob/main/FATOS.md). Figures were measured by the project and its community, not by us.

Kit margin for MemTotal (the memory the system sees, slightly less than the installed amount): ≥30 is in the 32 GB tier of the table; ≥46 in the 48 GB tier; ≥62 in the 64 GB tier; ≥94 in the 96 GB tier; ≥126 in the 128 GB tier. The tier organizes the options; headroom uses the read RAM. On Linux ARM with unified memory, 125 GB read may represent a 128 GB Spark: confirm the device.

Less than 30 GB of detected RAM — Below the docs’ minimum (nominally 32 GB with a suitable GPU). No safe automatic recommendation. — Adding VRAM does not meet this minimum.

30–43.9 GB of detected RAM — With a GPU of at least 12 GB, Gyro-S or Coder; with a 24 GB GPU, Q2_0/IQ2_XS also in low-RAM mode. With a GPU under 12 GB (e.g., 40 GB RAM + 8 GB VRAM), no safe automatic recommendation. — SSD reads are slower; check compatibility.

The script shows both options in the tier: Q2_0/IQ2_XS at 48 GB and IQ3_XXS/IQ3_S at 64 GB. Estimated headroom = read RAM − experts − 10 GB. If headroom is under 3 GB: “fits tightly: prefer the smaller one, or close programs”. In the 64 GB tier: IQ3_S with few things open. Headroom is an estimate, not measured free memory.
