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
