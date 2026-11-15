# Conecta tus herramientas a Strata

Strata ofrece un servidor compatible con las API (interfaces de comunicación entre programas) de OpenAI y Anthropic.
La dirección predeterminada es `http://127.0.0.1:8080`. Usa la dirección que muestre efectivamente tu servidor.
Debes instalar tu herramienta por separado e iniciar un modelo en Strata antes de comprobar la conexión.

## Ver, guardar, comprobar

```sh
strata launch
```

El monitor es la pantalla de seguimiento que `strata launch` abre en el terminal. Pulsa `q`: te preguntará si quieres mantener el servidor en segundo plano o detenerlo. Elige mantenerlo para conectar tus herramientas.
Claude Code y Codex CLI son asistentes de programación en el terminal que se instalan por separado. Prompt es la solicitud en texto que se envía al modelo.

## Claude Code

```sh
strata connect claude-code
strata connect claude-code --write
strata connect claude-code --check
claude -p "tu tarea"
```

`claude` también es un alias de `claude-code` en el comando `strata connect`. Sin `--write`, muestra la configuración; con `--write`, guarda `~/.claude/settings.json` y crea una copia de seguridad del archivo existente. Después, usa `claude -p "tu tarea"` o `claude` para conversar.
El generador configura `ANTHROPIC_BASE_URL` (la dirección de Strata **sin /v1**, normalmente `http://127.0.0.1:8080`), `ANTHROPIC_AUTH_TOKEN` (la clave de tu Strata; no se usa ninguna cuenta de Anthropic), el modelo, `CLAUDE_CODE_MAX_CONTEXT_TOKENS` y `CLAUDE_CODE_MAX_OUTPUT_TOKENS`. Usa los límites de tu servidor que muestra el generador.
El aviso `[claude-code:unrecognized_model]` es inofensivo.

## Codex CLI

```sh
strata connect codex
strata connect codex --write
strata connect codex --check
codex exec --skip-git-repo-check "tu tarea"
```

Sin `--write`, muestra la configuración; con `--write`, guarda `~/.codex/config.toml` y crea una copia de seguridad del archivo existente. Define `STRATA_API_KEY` en el terminal desde el que ejecutarás Codex, con la clave de tu Strata, según la salida del generador. No es una clave de OpenAI. La variable es obligatoria: si el servidor no exige una clave, el código oficial indica que sirve cualquier texto. No publiques tu clave.
El aviso `Model metadata ... not found` es inofensivo.

**Atención:** `--write` cambia la configuración global de la herramienta, que pasa a usar Strata. Para volver atrás, restaura la copia de seguridad creada (el comando indica la ruta); si no había un archivo anterior, elimina solo la configuración creada. Revierte también las variables de entorno que hayas definido.
`--check` comprueba la conexión enviando un prompt y una llamada a una herramienta al servidor elegido; estos comandos son instrucciones para el lector, no se ejecutaron aquí.
`strata connect` sin argumentos muestra las configuraciones disponibles; usa el identificador de la herramienta en el comando. OpenCode, por ejemplo, usa `strata connect opencode`.

## Quién puede acceder

Para empezar, déjalo en `local`.

| Opción de `--access` | Alcance | Precaución |
|---|---|---|
| `local` | Solo este PC, en `127.0.0.1` | Es la opción predeterminada. |
| `lan` | Otros dispositivos de tu red | Usa la dirección LAN que se muestra y la clave generada. |
| `tailscale` | Tu red Tailscale | Tailscale debe estar instalado y conectado. |
| `cloudflare` | Túnel por Internet | Necesita `cloudflared`; conserva la clave. |

Las opciones de acceso pertenecen a `strata launch`. La sintaxis documentada es `--access local|lan|cloudflare|tailscale`: elige un valor, no copies las barras como si fueran un comando.
Fuera del PC, Strata genera una clave. El terminal permite desactivarla, pero avisa que cualquier persona que pueda acceder a la dirección podrá usar el modelo y tus herramientas. **Conserva la clave.**
Para la conexión, la documentación ofrece `--url URL`, `--key KEY` o `--key-env NAME`; esos nombres en mayúsculas son marcadores para tus valores, no variables de entorno listas para usar.
Evita publicar la clave en registros, capturas de pantalla o repositorios. Comprueba el destino antes de enviar documentos.

## La privacidad tiene límites claros

El motor local no cobra por token; la energía y tu equipo siguen corriendo por tu cuenta. Esto no cambia las condiciones comerciales de cada herramienta conectada.
Strata no envía telemetría. Las descargas y actualizaciones usan la red; las búsquedas y páginas, los modelos externos, los túneles y los servidores de herramientas pueden enviar datos al exterior.
Los programas conectados tienen su propio comportamiento de red. No tomes “IA local” como garantía de que todo el conjunto funciona sin Internet.

Fuentes: [docs-oficiais/harness.py.txt](https://github.com/inematds/strata-no-seu-pc/blob/main/docs-oficiais/harness.py.txt), [docs-oficiais/TERMINAL_LAUNCH.md](https://github.com/inematds/strata-no-seu-pc/blob/main/docs-oficiais/TERMINAL_LAUNCH.md) (Connect your apps, Access), [docs-oficiais/INSTALL.md](https://github.com/inematds/strata-no-seu-pc/blob/main/docs-oficiais/INSTALL.md), [docs-oficiais/SAFETY.md](https://github.com/inematds/strata-no-seu-pc/blob/main/docs-oficiais/SAFETY.md), [FATOS.md](https://github.com/inematds/strata-no-seu-pc/blob/main/FATOS.md).
