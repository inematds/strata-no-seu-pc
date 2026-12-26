# 🧠 strata-no-seu-pc

[![strata-no-seu-pc](guia/assets/banner.jpg)](https://inematds.github.io/strata-no-seu-pc/guia/)

**🇧🇷 [Português](README.md) · 🇺🇸 [English](README.en.md) · 🇪🇸 [Español](README.es.md)**

## O que é

Você quer usar IA sem pagar por cada pergunta e manter seus arquivos no seu computador. O Strata é um motor grátis e aberto que divide uma IA grande entre a placa de vídeo, a memória e o armazenamento. Este kit ajuda você a escolher um tamanho e conectar suas ferramentas, com base na documentação oficial. Você precisa de hardware compatível, memória e espaço para o modelo; quem tem Windows ou Mac e só quer conversar pode usar o aplicativo e pular a parte técnica.

## 📖 Guia de uso

https://inematds.github.io/strata-no-seu-pc/guia/

Kit público e gratuito do INEMA.CLUB. Método: **balcão e despensa**.
**Nada aqui foi rodado por nós: é a documentação oficial organizada.** Os números são do projeto ou da comunidade dele.
[Strata oficial](https://github.com/Niko1221/Strata) — motor de código aberto, licença MIT; os modelos têm licenças próprias.

## Os arquivos

- [DICAS.md](DICAS.md): dicas, pegadinhas e problemas frequentes.
- [TABELA.md](TABELA.md): memória, tamanhos e limites.
- [CONECTAR.md](CONECTAR.md): Claude Code, Codex CLI, OpenCode e acesso com chave.
- [Checklists](checklists/): [antes de instalar](checklists/antes-de-instalar.md), [Windows](checklists/instalar-windows.md), [Linux/Mac](checklists/instalar-linux-mac.md), [DGX Spark](checklists/dgx-spark.md).
- [qual_tamanho.sh](ferramentas/qual_tamanho.sh): leitura de hardware, sem instalação.
- [FATOS.md](FATOS.md) e [docs-oficiais/](docs-oficiais/): fontes locais.

## Quanto custa

O guia, o kit e o Strata são gratuitos. A IA roda no seu computador e não cobra por pergunta. Você precisa ter um computador compatível, com memória e espaço em disco, e paga a energia e a internet. Se precisar comprar peças, confira o preço no site oficial.

- **🧠 IA:** A IA local responde no seu computador e não gasta o limite de nenhum plano. Só gasta se você usar uma ferramenta ligada à sua assinatura, e não ao Strata.
- **⚙️ Programa, sem IA:** O script que lê memória, placa e disco, o Strata e a conexão das ferramentas rodam no seu computador, sem cobrança por uso.
- **🔌 Serviço externo:** O endereço local do Strata não cobra por uso. Modelos externos, túneis e outros serviços são opcionais e têm regras próprias. Confira o preço no site oficial.

## O que vem no kit

Este kit serve para você descobrir que tamanho de IA tentar no seu computador, preparar a instalação do Strata e conectar suas ferramentas. Para isso, você recebe:

**As peças principais**

- **[Leitor do seu computador](ferramentas/qual_tamanho.sh)**: lê memória, placa NVIDIA e disco livre e sugere tamanhos de modelo para conferir, sem instalar nada.
- **[Tabela de tamanhos](TABELA.md)**: mostra as opções de modelo para cada faixa de memória, com a conta da sobra e o espaço em disco.
- **[Lista para antes de instalar](checklists/antes-de-instalar.md)**: confere placa, memória, disco, internet e driver (programa que faz a placa funcionar) antes do download.
- **[Listas de instalação por sistema](checklists/)**: guiam a instalação no Windows, no Linux e no Mac, pelo aplicativo ou pelo terminal (janela de comandos).
- **[Lista para o DGX Spark](checklists/dgx-spark.md)**: separa o que roda e o que não roda nesse computador da NVIDIA e traz os comandos oficiais de instalação.
- **[Guia de conexão](CONECTAR.md)**: ensina a ligar Claude Code e Codex ao Strata, a voltar ao que era antes e a controlar quem acessa.

**O que vem junto**

- **[20 dicas e pegadinhas](DICAS.md)**: explicam escolha, instalação, privacidade e erros frequentes, cada uma com a fonte indicada.
- **[Resumo dos fatos](FATOS.md)**: reúne o que a documentação oficial diz sobre tamanhos, placas e velocidades, com a origem dos dados.
- **[Cópia da documentação oficial](docs-oficiais/)**: guarda os textos do projeto Strata para consulta, quase todos em inglês.
- **[Versões em inglês e espanhol](ferramentas/localizar_saida.py)**: trazem a tabela, as dicas, a conexão e as listas; no leitor, a saída traduzida também exige Python 3.

## O processo, do início ao fim

1. 🧠 Você entende a cozinha: placa no balcão, RAM na despensa, SSD no porão.
2. ⚙️ Script: se você o executar em Bash, lê RAM, VRAM NVIDIA, arquitetura e disco; sugere candidatos sem instalar nada.
3. 🧠 Você confere a tabela, o hardware compatível e o espaço; escolhe um tamanho com folga.
4. 🧠 Você baixa o app ou executa o instalador oficial e escolhe o modelo. O Strata faz o download e prepara os arquivos.
5. 🧠 Você usa `strata connect`, revisa a configuração, autoriza a gravação com backup e confere a conexão.
6. 🤖 IA: o modelo local responde no seu computador. Você revisa as respostas e controla o acesso e as ferramentas.

Segundo o README oficial, DeepSeek V4.1-Flash 2.00 bpw na RTX 5070 12 GB + 64 GB de RAM produz 4–6 tokens/s. É uma medição do projeto, não deste kit. ([README](docs-oficiais/strata-README.md)).

O script usa Bash; a saída traduzida com QT_LANG=en ou QT_LANG=es também exige Python 3 instalado. Sem QT_LANG, o padrão é português.

```sh
bash ferramentas/qual_tamanho.sh
```

## Veja também

[Magnitude](https://inematds.github.io/magnitude/guia/): a mesma ideia com outro programa, com um leitor da sua máquina e a comparação entre os dois.
