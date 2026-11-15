# Qual tamanho cabe no meu PC

No modo normal, escolha pela **RAM: especialistas + cerca de 10 GB para sistema e programas**. Uma placa maior acelera, mas não reduz essa RAM fora do modo pouca RAM. RAM + VRAM é só referência; memória unificada conta uma vez.
**Escolha o maior que cabe com folga na RAM**. A tabela agrupa as estimativas da doc por faixa; não é uma garantia de funcionamento.
Os pesos do modelo não incluem tudo: deixe espaço para sistema, contexto (texto que o modelo considera de uma vez) e outros aplicativos.

Q2_0, IQ2_XS, IQ3_XXS, IQ3_S são tamanhos (pacotes) do mesmo modelo; ISTA-DASLab e Unsloth são quem preparou cada pacote.

| Memória total / máquina | O que considerar | Velocidade relativa e qualidade |
|---|---|---|
| 32 GB totais | 32 GB no total (RAM + VRAM) não comportam nenhum dos quatro pacotes originais por inteiro. Não confunda com 32 GB de RAM mais uma placa, caso da linha seguinte. | A soma sozinha não confirma outro modelo; confira os requisitos de RAM e placa. |
| 40–47 GB totais — PC gamer comum (ex.: 12 GB de placa + 32 GB de RAM = 44 GB) | Com 32 GB de RAM e placa de 12–16 GB, considere **Gyro-S para uso geral** (27,6 GB somando RAM e placa; download 58,5 GB) ou **Coder para código**, no modo pouca RAM. Gyro é um jeito de compactar que usa menos memória e é mais lento. Uma placa de 16 GB leva a soma a 48 GB, mas continua nesse caso. | Gyro-S é o menor, tem qualidade menor e é mais lento. Coder é voltado a código; com placa pequena, a leitura do SSD o deixa bem mais lento. |
| Alternativa: Qwen3.6-35B-A3B | 32 a 52 GB de RAM, conforme o pacote; é requisito de RAM, não da soma RAM + VRAM. | Modelo menor; não extrapole a velocidade dos pacotes Qwen3.8. |
| Alternativa: DeepSeek V4.1-Flash | Placa de 12 GB ou mais + 46–64 GB de RAM + 257 GB de disco para o pacote 2.00 bpw (bits por peso do modelo). O README distingue download de espaço livre: cerca de 265 GB livres. | RTX 3060 12 GB + 46 GB de RAM: 9 a 11 tokens/s de resposta no README, Strata 0.2.5. |
| 48 GB de RAM | Q2_0: 34 GB de especialistas + 10 GB; IQ2_XS: 35,5 GB + 10 GB. Sobra = RAM lida − especialistas − 10 GB. Com 46 GB lidos: 2 GB / 0,5 GB. Se menor que 3 GB: cabe apertado: prefira o menor, ou feche programas. | Q2_0: mais rápido, boa. IQ2_XS: rápido, melhor. |
| 64 GB de RAM | IQ3_XXS: 43 GB de especialistas + 10 GB; IQ3_S: 50 GB + 10 GB. Sobra = RAM lida − especialistas − 10 GB. Com 62,5 GB lidos: 9,5 GB / 2,5 GB. Se menor que 3 GB: cabe apertado: prefira o menor, ou feche programas. IQ3_S com pouca coisa aberta. | IQ3_XXS: mais lento, ótima. IQ3_S: o mais lento, a melhor. |
| 96 GB de RAM | Os quatro ISTA-DASLab são candidatos. Unsloth UD-IQ4_XS pede ~72 GB de RAM; UD-Q4_K_XL, ~88 GB de RAM. A soma não substitui esse requisito. | Na R9700 de 32 GB: UD-Q4_K_XL 63 tokens/s em narrativa e 87 em código; IQ3_S na mesma placa: 75 e 95. UD-IQ4_XS não tem linha de velocidade nessa tabela. Medições históricas, motores anteriores a 0.1.45.3 (MODELS.md); não são promessa para um PC de 96 GB. |
| 128+ GB de RAM | ISTA-DASLab com mais espaço para o sistema. Compare Unsloth pela RAM real: Q8_0 ainda pede ~136 GB de RAM, não basta ter 128 GB no total. | IQ3_S empata com o modelo cheio nos testes publicados; não é garantia para toda tarefa. |
| DGX Spark | 128 GB unificados, contados uma vez. IQ3_S ou NVFP4 (formato de 4 bits da NVIDIA para placas novas); só terminal. DGX Spark é um computador compacto da NVIDIA com 128 GB de memória unificada. Q2_0 e Gyro não rodam no Linux ARM64 (arquitetura de processador ARM de 64 bits). | IQ3_S: cerca de 46 tokens/s, medidos pelo projeto nesse equipamento. |
| Mac Apple Silicon | Memória unificada conta uma vez. macOS 15 ou mais novo; confira o pacote compatível e o plano. Mac Intel não é suportado pelo pacote Mac. | Não transferir a velocidade de uma placa NVIDIA para o Mac. |

A doc diz literalmente: With 64 GB of RAM every size fits (IQ3_S with little else open). With 48 GB, Q2_0 and IQ2_XS fit. (MODELS.md).

## A divisão importa

| Pacote | Especialistas na RAM | RAM com ~10 GB de folga |
|---|---:|---:|
| Q2_0 | 34 GB | ~44 GB |
| IQ2_XS | 35,5 GB | ~45,5 GB |
| IQ3_XXS | 43 GB | ~53 GB |
| IQ3_S | 50 GB | ~60 GB |
| Coder | 23 GB | ~33 GB |

Esses limiares também orientam o script entre as faixas de 48/64 GB; 32 GB com GPU adequada é o caso especial de pouca RAM do Coder.
A doc pede cerca de 10 GB além dos especialistas para sistema e programas. Uma placa maior acelera, mas não reduz essa RAM fora do modo pouca RAM.
Por isso, 48 GB somados não são o mesmo que 48 GB de RAM. A escala de velocidade acima compara os pacotes originais entre si, não computadores.

## Unsloth: mais bits, mais RAM

Quantização é guardar os números do modelo com menos bits (unidades de informação). Mais bits podem preservar melhor os números, mas ocupam mais memória.
A recomendação da doc começa por ISTA-DASLab, depois Unsloth, Gyro e outros, conforme compatibilidade. O setup pode selecionar outra opção.

| Pacote | Download | RAM para todos os especialistas | Mesma primeira escolha de token que Q8_0 |
|---|---:|---:|---:|
| UD-IQ4_XS | 94 GB | ~72 GB | 88,9% |
| UD-Q4_K_XL | 111 GB | ~88 GB | 93,1% |
| UD-Q5_K_XL | 158 GB | ~108 GB | 94,6% |
| UD-Q6_K_XL | 169 GB | ~118 GB | 94,6% |
| Q8_0 | 188 GB | ~136 GB | 100% |

Token é um pedaço de texto. A porcentagem mede concordância na primeira escolha de token, não uma nota geral de inteligência.
IQ3_S marca 87,7% nessa comparação; o Q8_0 é a referência.

## Modo pouca RAM

Com 32 GB de RAM e GPU de 24 GB, a doc descreve Q2_0, IQ2_XS e Coder. Com 32 GB de RAM e GPU de 12–16 GB, descreve Coder.
O setup mantém na RAM o que não está na placa e lê os arquivos conforme precisa. Com placa pequena, mais especialistas vêm do SSD e fica muito mais lento.
Esse modo é escolhido pelo setup. **Não existe flag `--low-ram` em `strata launch`.**

## Disco não é memória

SSD é armazenamento; NVMe é uma interface de SSD rápida. Não confunda 37,6 GB de memória do Q2_0 com download.
Os três menores pacotes originais baixam 66–76 GB, fora os auxiliares; IQ3_S no DGX Spark baixa 84 GB. Unsloth chega a 188 GB.
Deixe espaço extra para preparação e arquivos auxiliares; a doc não fixa uma folga universal de disco.

Download em PC x86: para IQ3_S/IQ3_XXS, o --plan mostra o tamanho do download. MODELS.md informa 66–76 GB como faixa conjunta dos três menores pacotes originais, sem fixar um número individual para IQ3_XXS. Os 84 GB de IQ3_S são referência do DGX Spark. Reserve espaço extra para auxiliares e preparação.

Em memória compartilhada não reconhecida, use `QT_UNIFICADA=1 bash ferramentas/qual_tamanho.sh` para contar a RAM uma vez.

Fontes: [docs-oficiais/MODELS.md](https://github.com/inematds/strata-no-seu-pc/blob/main/docs-oficiais/MODELS.md) (Pick by memory, Will it fit?, Unsloth), [docs-oficiais/INSTALL.md](https://github.com/inematds/strata-no-seu-pc/blob/main/docs-oficiais/INSTALL.md), [docs-oficiais/DGX_SPARK_LINUX.md](https://github.com/inematds/strata-no-seu-pc/blob/main/docs-oficiais/DGX_SPARK_LINUX.md) e [FATOS.md](https://github.com/inematds/strata-no-seu-pc/blob/main/FATOS.md). Números medidos pelo projeto e pela comunidade dele, não por nós.

Margem do kit para MemTotal (a memória que o sistema enxerga, um pouco menor que a instalada): ≥30 fica na faixa de 32 GB da tabela; ≥46 na de 48; ≥62 na de 64; ≥94 na de 96; ≥126 na de 128. A faixa organiza as opções; a sobra usa a RAM lida. No Linux ARM com memória unificada, 125 GB lidos podem representar um Spark de 128 GB: confirme o equipamento.

Menos de 30 GB de RAM lidos — Abaixo do mínimo da doc (32 GB nominais com GPU adequada). Sem indicação automática segura. — Somar VRAM não resolve esse mínimo.

30–43,9 GB de RAM lidos — Com GPU de pelo menos 12 GB, Gyro-S ou Coder; com GPU de 24 GB, Q2_0/IQ2_XS também no modo pouca RAM. Com GPU menor que 12 GB (ex.: 40 GB RAM + 8 GB VRAM), sem indicação automática segura. — Leitura do SSD é mais lenta; confira compatibilidade.

O script mostra as duas opções da faixa: Q2_0/IQ2_XS em 48 GB e IQ3_XXS/IQ3_S em 64 GB. Sobra estimada = RAM lida − especialistas − 10 GB. Se a sobra for menor que 3 GB: “cabe apertado: prefira o menor, ou feche programas”. Na faixa de 64 GB: IQ3_S com pouca coisa aberta. A sobra é uma estimativa, não a memória livre medida.
