# Ligue suas ferramentas ao Strata

O Strata oferece um servidor compatível com API (interface de comunicação entre programas) OpenAI e Anthropic.
O endereço padrão é `http://127.0.0.1:8080`. Use o endereço efetivamente mostrado pelo seu servidor.
Você precisa instalar sua ferramenta separadamente e iniciar um modelo no Strata antes de conferir a conexão.

## Veja, grave, confira

```sh
strata launch
```

O monitor é a tela de acompanhamento que `strata launch` abre no terminal. Pressione `q`: ele pergunta se deve manter o servidor em segundo plano ou parar. Escolha manter para conectar suas ferramentas.
Claude Code e Codex CLI são assistentes de programação no terminal, instalados separadamente. Prompt é o pedido em texto enviado ao modelo.

## Claude Code

```sh
strata connect claude-code
strata connect claude-code --write
strata connect claude-code --check
claude -p "sua tarefa"
```

`claude` também é alias de `claude-code` no comando `strata connect`. Sem `--write`, mostra a configuração; com `--write`, grava `~/.claude/settings.json` com backup do arquivo existente. Depois use `claude -p "sua tarefa"` ou `claude` para conversar.
O gerador configura `ANTHROPIC_BASE_URL` (endereço do Strata **sem /v1**, normalmente `http://127.0.0.1:8080`), `ANTHROPIC_AUTH_TOKEN` (a chave do seu Strata; nenhuma conta da Anthropic é usada), modelo, `CLAUDE_CODE_MAX_CONTEXT_TOKENS` e `CLAUDE_CODE_MAX_OUTPUT_TOKENS`. Use os limites do seu servidor mostrados pelo gerador.
O aviso `[claude-code:unrecognized_model]` é inofensivo.

## Codex CLI

```sh
strata connect codex
strata connect codex --write
strata connect codex --check
codex exec --skip-git-repo-check "sua tarefa"
```

Sem `--write`, mostra a configuração; com `--write`, grava `~/.codex/config.toml` com backup do arquivo existente. Defina `STRATA_API_KEY` no terminal em que executará o Codex, com a chave do seu Strata, conforme a saída do gerador. Não é uma chave da OpenAI. A variável é obrigatória: se o servidor não exige chave, o código oficial informa que qualquer texto funciona. Não publique sua chave.
O aviso `Model metadata ... not found` é inofensivo.

**Atenção:** `--write` muda a configuração global da ferramenta, que passa a usar o Strata. Para voltar, restaure o backup criado (o comando informa o caminho); se não havia arquivo anterior, remova somente a configuração criada. Reverta também as variáveis de ambiente que definiu.
`--check` verifica a conexão enviando um prompt e uma chamada de ferramenta ao servidor escolhido; esses comandos são instruções para o leitor, não foram executados aqui.
`strata connect` sem argumentos lista as configurações disponíveis; use o identificador da ferramenta no comando. OpenCode, por exemplo, usa `strata connect opencode`.

## Quem pode acessar

Para começar, deixe em `local`.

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

Fontes: [docs-oficiais/harness.py.txt](https://github.com/inematds/strata-no-seu-pc/blob/main/docs-oficiais/harness.py.txt), [docs-oficiais/TERMINAL_LAUNCH.md](https://github.com/inematds/strata-no-seu-pc/blob/main/docs-oficiais/TERMINAL_LAUNCH.md) (Connect your apps, Access), [docs-oficiais/INSTALL.md](https://github.com/inematds/strata-no-seu-pc/blob/main/docs-oficiais/INSTALL.md), [docs-oficiais/SAFETY.md](https://github.com/inematds/strata-no-seu-pc/blob/main/docs-oficiais/SAFETY.md), [FATOS.md](https://github.com/inematds/strata-no-seu-pc/blob/main/FATOS.md).
