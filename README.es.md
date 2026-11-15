# 🧠 strata-no-seu-pc

[![strata-no-seu-pc](guia/assets/banner-es.jpg)](https://inematds.github.io/strata-no-seu-pc/guia/es/)

**🇧🇷 [Português](README.md) · 🇺🇸 [English](README.en.md) · 🇪🇸 [Español](README.es.md)**

## Qué es

Quieres usar IA sin pagar por cada pregunta y mantener tus archivos en tu computadora. Strata es un motor gratuito y de código abierto que divide una IA grande entre la tarjeta gráfica, la memoria y el almacenamiento. Este kit te ayuda a elegir un tamaño y conectar tus herramientas con base en la documentación oficial. Necesitas hardware compatible, memoria y espacio para el modelo; si tienes Windows o Mac y solo quieres conversar, puedes usar la aplicación y saltarte la parte técnica.

## 📖 Guía de uso

https://inematds.github.io/strata-no-seu-pc/guia/es/

Kit público y gratuito de INEMA.CLUB. Método: **mostrador y despensa**.
**No ejecutamos nada de esto: es la documentación oficial organizada.** Las cifras son del proyecto o de su comunidad.
[Strata oficial](https://github.com/Niko1221/Strata) — motor de código abierto, licencia MIT; los modelos tienen sus propias licencias.

## Los archivos

- [DICAS.md (en portugués)](DICAS.md): consejos, trampas y problemas frecuentes.
- [TABELA.md (en portugués)](TABELA.md): memoria, tamaños y límites.
- [CONECTAR.md (en portugués)](CONECTAR.md): Claude Code, Codex CLI, OpenCode y acceso con clave.
- [Checklists (en portugués)](checklists/): [antes de instalar (en portugués)](checklists/antes-de-instalar.md), [Windows (en portugués)](checklists/instalar-windows.md), [Linux/Mac (en portugués)](checklists/instalar-linux-mac.md), [DGX Spark (en portugués)](checklists/dgx-spark.md).
- [qual_tamanho.sh (en portugués)](ferramentas/qual_tamanho.sh): lectura de hardware, sin instalación.
- [FATOS.md (en portugués)](FATOS.md) y [docs-oficiais/](docs-oficiais/): fuentes locales.

## El proceso, de principio a fin

1. 🧠 Entiendes la cocina: tarjeta en el mostrador, RAM en la despensa, SSD en el sótano.
2. ⚙️ Script: si lo ejecutas en Bash, lee la RAM, la VRAM de NVIDIA, la arquitectura y el disco; sugiere opciones sin instalar nada.
3. 🧠 Revisas la tabla, el hardware compatible y el espacio; eliges un tamaño con margen.
4. 🧠 Descargas la aplicación o ejecutas el instalador oficial y eliges el modelo. Strata descarga y prepara los archivos.
5. 🧠 Usas `strata connect`, revisas la configuración, autorizas guardarla con una copia de seguridad y verificas la conexión.
6. 🤖 IA: el modelo local responde en tu computadora. Revisas las respuestas y controlas el acceso y las herramientas.
