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

- [DICAS.es.md](DICAS.es.md): consejos, trampas y problemas frecuentes.
- [TABELA.es.md](TABELA.es.md): memoria, tamaños y límites.
- [CONECTAR.es.md](CONECTAR.es.md): Claude Code, Codex CLI, OpenCode y acceso con clave.
- [Checklists](checklists/): [antes de instalar](checklists/antes-de-instalar.es.md), [Windows](checklists/instalar-windows.es.md), [Linux/Mac](checklists/instalar-linux-mac.es.md), [DGX Spark](checklists/dgx-spark.es.md).
- [qual_tamanho.sh (en portugués)](ferramentas/qual_tamanho.sh): lectura de hardware, sin instalación.
- [FATOS.md (en portugués)](FATOS.md) y [docs-oficiais/](docs-oficiais/): fuentes locales.

## Cuánto cuesta

La guía, el kit y Strata son gratuitos. La IA corre en tu computadora y no cobra por pregunta. Necesitas tener una computadora compatible, con memoria y espacio en el almacenamiento, y pagas la energía y el internet. Si necesitas comprar piezas, revisa el precio en el sitio oficial.

- **🧠 IA:** La IA local responde en tu computadora y no gasta el límite de ningún plan. Solo gasta si usas una herramienta vinculada a tu suscripción, y no a Strata.
- **⚙️ Programa, sin IA:** El script que lee la memoria, la tarjeta gráfica y el almacenamiento, Strata y la conexión de las herramientas corren en tu computadora, sin cobro por uso.
- **🔌 Servicio externo:** La dirección local de Strata no cobra por uso. Los modelos externos, los túneles y otros servicios son opcionales y tienen sus propias reglas. Revisa el precio en el sitio oficial.

## Qué incluye el kit

Este kit te ayuda a descubrir qué tamaño de IA probar en tu computadora, preparar la instalación de Strata y conectar tus herramientas. Para eso, recibes lo siguiente:

**Las piezas principales**

- **[Lector de tu computadora](ferramentas/qual_tamanho.sh)**: lee la memoria, la tarjeta gráfica NVIDIA y el espacio libre en disco y sugiere tamaños de modelo para revisar, sin instalar nada.
- **[Tabla de tamaños](TABELA.es.md)**: muestra las opciones de modelo para cada rango de memoria, con el cálculo del margen sobrante y el espacio en disco.
- **[Lista para antes de instalar](checklists/antes-de-instalar.es.md)**: revisa la tarjeta gráfica, la memoria, el disco, el internet y el controlador (programa que hace funcionar la tarjeta) antes de la descarga.
- **[Listas de instalación por sistema](checklists/)**: guían la instalación en Windows, Linux y Mac, con la aplicación o con la terminal (ventana de comandos).
- **[Lista para el DGX Spark](checklists/dgx-spark.es.md)**: separa lo que funciona y lo que no funciona en esta computadora de NVIDIA e incluye los comandos oficiales de instalación.
- **[Guía de conexión](CONECTAR.es.md)**: enseña a conectar Claude Code y Codex con Strata, a volver a como estaba antes y a controlar quién tiene acceso.

**Lo que viene incluido**

- **[20 consejos y trampas comunes](DICAS.es.md)**: explican la elección, la instalación, la privacidad y los errores frecuentes, cada uno con la fuente indicada.
- **[Resumen de los datos (en portugués)](FATOS.md)**: reúne lo que dice la documentación oficial sobre tamaños, tarjetas gráficas y velocidades, con el origen de los datos.
- **[Copia de la documentación oficial](docs-oficiais/)**: guarda los textos del proyecto Strata para consulta, casi todos en inglés.
- **[Versiones en inglés y español](ferramentas/localizar_saida.py)**: incluyen la tabla, los consejos, la conexión y las listas; en el lector, la salida traducida también requiere Python 3.

## El proceso, de principio a fin

1. 🧠 Entiendes la cocina: tarjeta en el mostrador, RAM en la despensa, SSD en el sótano.
2. ⚙️ Script: si lo ejecutas en Bash, lee la RAM, la VRAM de NVIDIA, la arquitectura y el disco; sugiere opciones sin instalar nada.
3. 🧠 Revisas la tabla, el hardware compatible y el espacio; eliges un tamaño con margen.
4. 🧠 Descargas la aplicación o ejecutas el instalador oficial y eliges el modelo. Strata descarga y prepara los archivos.
5. 🧠 Usas `strata connect`, revisas la configuración, autorizas guardarla con una copia de seguridad y verificas la conexión.
6. 🤖 IA: el modelo local responde en tu computadora. Revisas las respuestas y controlas el acceso y las herramientas.

Según el README oficial, DeepSeek V4.1-Flash 2.00 bpw en la RTX 5070 12 GB + 64 GB de RAM produce 4–6 tokens/s. Es una medición del proyecto, no de este kit. ([README](docs-oficiais/strata-README.md)).

El script usa Bash; la salida traducida con QT_LANG=en o QT_LANG=es también requiere tener instalado Python 3. Sin QT_LANG, el idioma predeterminado es portugués.

```sh
QT_LANG=es bash ferramentas/qual_tamanho.sh
```

## Mira también

[Magnitude](https://inematds.github.io/magnitude/guia/es/): la misma idea con otro programa, con un lector de tu computadora y la comparación entre los dos.
