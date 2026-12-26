# 🧠 strata-no-seu-pc

[![strata-no-seu-pc](guia/assets/banner-en.jpg)](https://inematds.github.io/strata-no-seu-pc/guia/en/)

**🇧🇷 [Português](README.md) · 🇺🇸 [English](README.en.md) · 🇪🇸 [Español](README.es.md)**

## What it is

You want to use AI without paying for every question and keep your files on your computer. Strata is a free, open-source engine that splits a large AI model across your graphics card, memory, and storage. This kit helps you choose a size and connect your tools, based on the official documentation. You need compatible hardware, memory, and space for the model; if you have Windows or Mac and just want to chat, you can use the app and skip the technical section.

## 📖 User guide

https://inematds.github.io/strata-no-seu-pc/guia/en/

Free public kit from INEMA.CLUB. Method: **counter and pantry**.
**We did not run anything here: this is the organized official documentation.** Figures come from the project or its community.
[Official Strata](https://github.com/Niko1221/Strata) — open-source engine, MIT license; models have their own licenses.

## Files

- [DICAS.en.md](DICAS.en.md): tips, pitfalls, and common problems.
- [TABELA.en.md](TABELA.en.md): memory, sizes, and limits.
- [CONECTAR.en.md](CONECTAR.en.md): Claude Code, Codex CLI, OpenCode, and access with a key.
- [Checklists](checklists/): [before installing](checklists/antes-de-instalar.en.md), [Windows](checklists/instalar-windows.en.md), [Linux/Mac](checklists/instalar-linux-mac.en.md), [DGX Spark](checklists/dgx-spark.en.md).
- [qual_tamanho.sh (in Portuguese)](ferramentas/qual_tamanho.sh): hardware readout, no installation.
- [FATOS.md (in Portuguese)](FATOS.md) and [docs-oficiais/](docs-oficiais/): local sources.

## How much it costs

The guide, the kit, and Strata are free. The AI runs on your computer and doesn't charge per question. You need compatible hardware, with memory and storage space, and you pay for electricity and internet. If you need to buy parts, check the price on the official website.

- **🧠 AI:** The local AI responds on your computer and doesn't use up the limit of any plan. It only uses it up if you use a tool connected to your subscription rather than to Strata.
- **⚙️ Software, no AI:** The script that reads your memory, graphics card, and storage, Strata itself, and the connection to your tools all run on your computer, with no usage charges.
- **🔌 External service:** Strata's local address doesn't charge for usage. External models, tunnels, and other services are optional and have their own rules. Check the price on the official website.

## What’s in the kit

This kit helps you figure out what size of AI to try on your computer, prepare the Strata installation, and connect your tools. Here’s what you get:

**The main pieces**

- **[Computer reader](ferramentas/qual_tamanho.sh)**: reads your memory, NVIDIA graphics card, and free storage and suggests model sizes to check, without installing anything.
- **[Size table](TABELA.en.md)**: shows the model options for each memory range, with the leftover headroom calculation and the storage space needed.
- **[Pre-install checklist](checklists/antes-de-instalar.en.md)**: checks your graphics card, memory, storage, internet, and driver (the program that makes the card work) before the download.
- **[Install checklists by system](checklists/)**: guide the installation on Windows, Linux, and Mac, through the app or the terminal (command window).
- **[DGX Spark checklist](checklists/dgx-spark.en.md)**: sorts out what runs and what doesn't on this NVIDIA computer and includes the official installation commands.
- **[Connection guide](CONECTAR.en.md)**: teaches you to connect Claude Code and Codex to Strata, to go back to how things were before, and to control who has access.

**What comes with it**

- **[20 tips and gotchas](DICAS.en.md)**: explain choosing a size, installation, privacy, and common errors, each with its source cited.
- **[Fact summary (in Portuguese)](FATOS.md)**: gathers what the official documentation says about sizes, graphics cards, and speeds, with the source of the data.
- **[Copy of the official documentation](docs-oficiais/)**: keeps the Strata project texts for reference, almost all of them in English.
- **[English and Spanish versions](ferramentas/localizar_saida.py)**: include the table, the tips, the connection guide, and the checklists; in the reader, the translated output also requires Python 3.

## The process, from start to finish

1. 🧠 Understand the kitchen: graphics card on the counter, RAM in the pantry, SSD in the basement.
2. ⚙️ Script: if you run it in Bash, it reads RAM, NVIDIA VRAM, architecture, and disk; it suggests candidates without installing anything.
3. 🧠 Check the table, compatible hardware, and available space; choose a size with room to spare.
4. 🧠 Download the app or run the official installer and choose a model. Strata downloads and prepares the files.
5. 🧠 Run `strata connect`, review the configuration, authorize saving with a backup, and check the connection.
6. 🤖 AI: the local model responds on your computer. Review the responses and control access and tools.

According to the official README, DeepSeek V4.1-Flash 2.00 bpw on an RTX 5070 12 GB + 64 GB RAM produces 4–6 tokens/s. This is a project measurement, not a measurement of this kit. ([README](docs-oficiais/strata-README.md)).

The script uses Bash; translated output with QT_LANG=en or QT_LANG=es also requires Python 3 to be installed. Without QT_LANG, the default is Portuguese.

```sh
QT_LANG=en bash ferramentas/qual_tamanho.sh
```

## See also

[Magnitude](https://inematds.github.io/magnitude/guia/en/): the same idea with another program, with a checker for your computer and a comparison of the two.
