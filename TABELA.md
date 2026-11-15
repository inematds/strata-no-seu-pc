# Qual tamanho cabe no meu PC

Escolha pela RAM lida. A soma RAM + VRAM é apenas referência; memória unificada conta uma vez. As faixas são contíguas: 30–45,9 significa 30 ≤ RAM < 46, inclusive leituras como 45,99. São grupos conservadores do kit, não novos requisitos oficiais.

| Memória | RAM lida | Opções (texto idêntico ao script em português) |
|---|---|---|
| RAM + placa separada | <30 GB | Sem indicação automática segura |
| RAM + placa separada | 30–45,9 GB | Gyro-S; Coder |
| RAM + placa separada | 46–61,9 GB | Q2_0; IQ2_XS |
| RAM + placa separada | 62–93,9 GB | IQ3_XXS; IQ3_S |
| RAM + placa separada | 94–125,9 GB | Q2_0; IQ2_XS; IQ3_XXS; IQ3_S; UD-IQ4_XS; UD-Q4_K_XL |
| RAM + placa separada | ≥126 GB | Q2_0; IQ2_XS; IQ3_XXS; IQ3_S; UD-IQ4_XS; UD-Q4_K_XL; UD-Q5_K_XL; UD-Q6_K_XL |
| Unificada: Mac / DGX Spark | <30 GB | Sem indicação automática segura |
| Unificada: Mac / DGX Spark | 30–45,9 GB | Sem indicação automática segura |
| Unificada: Mac / DGX Spark | 46–61,9 GB | IQ2_XS (Mac) |
| Unificada: Mac / DGX Spark | 62–93,9 GB | IQ3_XXS (Mac); IQ3_S (Mac) |
| Unificada: Mac / DGX Spark | 94–125,9 GB | IQ3_S (Mac ou DGX Spark de 128 GB); NVFP4 (somente DGX Spark de 128 GB) |
| Unificada: Mac / DGX Spark | ≥126 GB | IQ3_S (Mac ou DGX Spark de 128 GB); NVFP4 (somente DGX Spark de 128 GB) |

Sobra estimada: RAM lida − especialistas − 10 GB. Especialistas: Q2_0 34; IQ2_XS 35,5; IQ3_XXS 43; IQ3_S 50; Coder 23; Unsloth UD-IQ4_XS 72, UD-Q4_K_XL 88, UD-Q5_K_XL 108 e UD-Q6_K_XL 118 GB. Sobra menor que 3 GB: “cabe apertado”; negativa não cabe no modo normal. Na faixa 30–45,9, é preciso GPU compatível de pelo menos 12 GB; Coder usa pouca RAM e SSD, com perda de velocidade. Para Gyro-S, a doc só dá memória conjunta: sobra de referência = RAM + VRAM − 27,6 − 10 GB; isso não confirma a divisão entre as duas memórias.

Memória unificada: as mesmas faixas, sem somar VRAM. Mac exige Apple Silicon e macOS 15+; confira o pacote no plano. As opções Spark só valem para o DGX Spark documentado de 128 GB nominais, mesmo se o sistema ler 125 GB. Outro ARM não está confirmado. No Spark, NVFP4 usa arquivo de especialistas de 68 GB com mmap: RAM − 68 − 10 é só referência, pois contexto, cache e tabela também disputam memória. Q2_0 e Gyro não rodam no Spark.

Disco: Q2_0, IQ2_XS e IQ3_XXS têm faixa conjunta de download de 66–76 GB; o script compara com 76 GB. IQ3_S: 84 GB é referência do DGX Spark, não número universal para x86; confirme com --plan após instalar. Gyro-S: 58,5 GB. Coder: ~58,6 GB, estimativa do kit (29,6 + ~29). Unsloth: 94/111/158/169 GB na ordem da lista; NVFP4: 128 GB. Reserve espaço extra para auxiliares e preparação. IQ3_S pede pouca coisa aberta; Q8_0 não entra na lista automática: ~136 GB só de especialistas.

Fontes / Sources / Fuentes: [MODELS.md](docs-oficiais/MODELS.md), [DGX_SPARK_LINUX.md](docs-oficiais/DGX_SPARK_LINUX.md), [FATOS.md](FATOS.md).
