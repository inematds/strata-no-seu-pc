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

- [DICAS.md (in Portuguese)](DICAS.md): tips, pitfalls, and common problems.
- [TABELA.md (in Portuguese)](TABELA.md): memory, sizes, and limits.
- [CONECTAR.md (in Portuguese)](CONECTAR.md): Claude Code, Codex CLI, OpenCode, and access with a key.
- [Checklists (in Portuguese)](checklists/): [before installing (in Portuguese)](checklists/antes-de-instalar.md), [Windows (in Portuguese)](checklists/instalar-windows.md), [Linux/Mac (in Portuguese)](checklists/instalar-linux-mac.md), [DGX Spark (in Portuguese)](checklists/dgx-spark.md).
- [qual_tamanho.sh (in Portuguese)](ferramentas/qual_tamanho.sh): hardware readout, no installation.
- [FATOS.md (in Portuguese)](FATOS.md) and [docs-oficiais/](docs-oficiais/): local sources.

## The process, from start to finish

1. 🧠 Understand the kitchen: graphics card on the counter, RAM in the pantry, SSD in the basement.
2. ⚙️ Script: if you run it in Bash, it reads RAM, NVIDIA VRAM, architecture, and disk; it suggests candidates without installing anything.
3. 🧠 Check the table, compatible hardware, and available space; choose a size with room to spare.
4. 🧠 Download the app or run the official installer and choose a model. Strata downloads and prepares the files.
5. 🧠 Run `strata connect`, review the configuration, authorize saving with a backup, and check the connection.
6. 🤖 AI: the local model responds on your computer. Review the responses and control access and tools.
