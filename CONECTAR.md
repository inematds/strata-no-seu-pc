# Ligue suas ferramentas ao Strata

O Strata oferece um servidor compatível com API (interface de comunicação entre programas) OpenAI e Anthropic.
O endereço padrão é `http://127.0.0.1:8080`. Use o endereço efetivamente mostrado pelo seu servidor.
Você precisa instalar sua ferramenta separadamente e iniciar um modelo no Strata antes de conferir a conexão.

## Veja, grave, confira

```sh
strata launch
```

No monitor, pressione `q` e escolha manter o servidor em segundo plano. De volta ao terminal:

```sh
strata connect
```

`strata connect` lista Claude Code, Codex CLI, OpenCode, oh-my-pi (`omp`), pi, Hermes Agent, OpenClaw e DeepSeek Harness.
Escolha a ferramenta na lista e use a configuração que ele imprime: arquivo, ambiente, endereço, chave, modelo e contexto (texto que o modelo considera de uma vez).
O exemplo completo publicado pela doc é o OpenCode:

```sh
strata connect opencode
strata connect opencode --write
strata connect opencode --check
strata connect opencode --check --output json
```

- Sem `--write`, mostra a configuração. Com `--write`, pergunta antes de gravar e faz backup de tudo que substituir.
- `--check` envia um prompt e uma chamada de ferramenta no formato usado pelo cliente. É uma chamada ao servidor escolhido; não foi executada por nós.
- O resultado só passa se ambas as verificações passarem. A versão da ferramenta conferida pelo fornecedor não comprova seu servidor: são campos separados no monitor.

## Claude Code, Codex CLI e os demais

Use a saída de `strata connect` para a ferramenta escolhida. Não transplante o arquivo do OpenCode para Claude Code ou Codex.
A doc não mostra identificadores de comando para Claude Code ou Codex CLI. Rode `strata connect` sem nada e escolha **Claude Code** na lista; para Codex, escolha **Codex CLI**. Não deduza identificadores a partir desses nomes.
Claude Code precisa de `CLAUDE_CODE_MAX_CONTEXT_TOKENS` (limite do texto que o modelo considera de uma vez); `strata connect` preenche isso na configuração gerada. A doc também destaca `limit.input` para OpenCode.
Ela não fornece neste trecho um valor universal nem um arquivo completo para Claude Code ou Codex; deixe o gerador preencher a configuração do seu servidor.
Hermes precisa da configuração específica para janelas abaixo de 64K. OpenClaw pede Node 24.16 ou mais novo.

## Quem pode acessar

| Opção de `--access` | Alcance | Cuidado |
|---|---|---|
| `local` | Só este PC, em `127.0.0.1` | É o padrão. |
| `lan` | Outros dispositivos da sua rede | Use o endereço LAN mostrado e a chave gerada. |
| `tailscale` | Sua rede Tailscale | Tailscale precisa estar instalado e conectado. |
| `cloudflare` | Túnel pela internet | Precisa de `cloudflared`; mantenha a chave. |

As opções de acesso pertencem a `strata launch`. A sintaxe documentada é `--access local|lan|cloudflare|tailscale`: escolha um valor, não copie as barras como comando.
Fora do PC, Strata gera uma chave. O terminal permite desativá-la, mas avisa que qualquer pessoa que alcance o endereço pode usar o modelo e suas ferramentas. **Mantenha a chave.**
Para a conexão, a doc oferece `--url URL`, `--key KEY` ou `--key-env NAME`; esses nomes em maiúsculas são lugares para seus valores, não variáveis de ambiente prontas.
Evite publicar a chave em logs, capturas ou repositórios. Confira o destino antes de enviar documentos.

## Privacidade tem limites claros

O motor local não cobra por token; a energia e seu equipamento continuam por sua conta. Isso não muda as regras comerciais de cada ferramenta conectada.
O Strata não envia telemetria. Downloads e atualizações usam a rede; buscas e páginas, modelos externos, túneis e servidores de ferramentas podem enviar dados para fora.
Os programas conectados têm comportamento de rede próprio. Não trate “IA local” como garantia de que todo o conjunto trabalha sem internet.

Fontes: `docs-oficiais/TERMINAL_LAUNCH.md` (Connect your apps, Access), `docs-oficiais/INSTALL.md`, `docs-oficiais/SAFETY.md`, `FATOS.md`.
