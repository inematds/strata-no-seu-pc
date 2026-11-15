#!/usr/bin/env bash
# Só leitura. Fontes dos candidatos: docs-oficiais/MODELS.md e DGX_SPARK_LINUX.md.
# Não executa Strata, instaladores, downloads, rede ou sudo.
# QT_FAKE_RAM_GB, QT_FAKE_VRAM_GB, QT_FAKE_ARCH e QT_FAKE_DISCO_GB
# substituem apenas as leituras correspondentes. Use números não negativos.
set -u
export LC_ALL=C

numero() { [[ "$1" =~ ^[0-9]+([.][0-9]+)?$ ]]; }
for nome in QT_FAKE_RAM_GB QT_FAKE_VRAM_GB QT_FAKE_DISCO_GB; do
    valor="${!nome-}"
    if [[ -n "${!nome+x}" ]] && ! numero "$valor"; then
        printf 'Valor inválido em %s: use um número não negativo.\n' "$nome" >&2
        exit 1
    fi
done
sistema=$(uname -s)
arquitetura=${QT_FAKE_ARCH-$(uname -m)}
ram=''
if [[ -n "${QT_FAKE_RAM_GB+x}" ]]; then
    ram=$QT_FAKE_RAM_GB
elif [[ "$sistema" == Darwin ]] && command -v sysctl >/dev/null 2>&1; then
    bytes=$(sysctl -n hw.memsize 2>/dev/null || true)
    if numero "$bytes"; then ram=$(awk -v n="$bytes" 'BEGIN {printf "%.3f", n/1073741824}'); fi
elif [[ -r /proc/meminfo ]]; then
    ram=$(awk '/^MemTotal:/ {printf "%.3f", $2/1048576}' /proc/meminfo)
fi
if ! numero "$ram"; then
    printf 'Não consegui ler a RAM. Confira manualmente ou informe QT_FAKE_RAM_GB.\n' >&2
    exit 1
fi
vram=0
placa='não achei placa NVIDIA'
if [[ -n "${QT_FAKE_VRAM_GB+x}" ]]; then
    vram=$QT_FAKE_VRAM_GB
    placa='VRAM informada por QT_FAKE_VRAM_GB'
elif command -v nvidia-smi >/dev/null 2>&1; then
    leitura=$(nvidia-smi --query-gpu=memory.total --format=csv,noheader,nounits 2>/dev/null || true)
    total=$(printf '%s\n' "$leitura" | awk '
        /^[[:space:]]*[0-9]+([.][0-9]+)?[[:space:]]*$/ {s+=$1; n++}
        END {if(n) printf "%.3f", s/1024}')
    if numero "$total"; then
        vram=$total
        placa='VRAM NVIDIA somada; a compatibilidade de várias placas precisa ser conferida'
    else
        placa='NVIDIA sem memória informada; usando só a RAM na soma'
    fi
fi
unificada=0
if [[ "$sistema" == Darwin && ( "$arquitetura" == arm64 || "$arquitetura" == aarch64 ) ]]; then
    unificada=1
elif [[ ( "$arquitetura" == aarch64 || "$arquitetura" == arm64 ) ]] && awk -v v="$vram" 'BEGIN {exit !(v==0)}'; then
    unificada=1
fi
if [[ -n "${QT_FAKE_DISCO_GB+x}" ]]; then
    disco=$QT_FAKE_DISCO_GB
else
    disco=$(df -Pk . 2>/dev/null | awk 'NR==2 {printf "%.3f", $4/1048576}')
    if ! numero "$disco"; then disco='não informado'; fi
fi
total=$(awk -v r="$ram" -v v="$vram" -v u="$unificada" 'BEGIN {printf "%.3f", r+(u?0:v)}')
printf 'Sistema: %s | Arquitetura: %s\n' "$sistema" "$arquitetura"
printf 'RAM: %s GB | VRAM detectada: %s GB\n%s\n' "$ram" "$vram" "$placa"
printf 'Memória considerada: %s GB | Disco livre na pasta atual: %s GB\n' "$total" "$disco"
printf 'Leituras em base binária, exibidas como GB para comparação aproximada com a doc.\n'
if [[ "$unificada" == 1 ]]; then printf 'Memória unificada/ARM sem VRAM informada: RAM contada uma vez.\n'; fi
printf 'VRAM AMD/Intel não é detectada. Em outra memória compartilhada, não some duas vezes.\n'

# A soma não garante a distribuição. No modo normal, usa especialistas + ~10 GB
# de RAM (Will it fit?). Contexto e compatibilidade ainda precisam de conferência.
awk -v r="$ram" -v v="$vram" -v t="$total" -v u="$unificada" -v a="$arquitetura" '
BEGIN {
    arm=(a=="aarch64" || a=="arm64")
    print "\nFaixa da TABELA.md (aproximação para baixo):"
    if(t>=128) print "128+ GB"
    else if(t>=96) print "96 GB"
    else if(t>=64) print "64 GB"
    else if(t>=48) print "48 GB"
    else if(t>=32) print "32 GB"
    else print "Abaixo de 32 GB: sem indicação automática."
    print "Candidato por memória, sujeito ao plano e ao hardware:"
    if(r>=60 && t>=54.8) print "IQ3_S: o mais lento dos quatro originais; a melhor qualidade da tabela."
    else if(r>=53 && t>=47) print "IQ3_XXS: mais lento; qualidade ótima."
    else if(r>=45.5 && t>=39.2) print "IQ2_XS: rápido; qualidade melhor."
    else if(!arm && r>=44 && t>=37.6) print "Q2_0: mais rápido; qualidade boa."
    else if(!u && !arm && r>=32 && v>=24) print "Modo pouca RAM: Q2_0 ou IQ2_XS; Coder para código, conforme a doc."
    else if(!u && !arm && r>=32 && v>=12) print "Coder IQ1_M: candidato para código; confira GPU, buffers e plano."
    else print "Não há indicação segura automática dos pacotes originais. Consulte a tabela e o plano."
    if(r>=72) print "Unsloth também merece comparação pela RAM real; veja os requisitos na tabela."
    if(arm) print "ARM: isso não confirma compatibilidade. No Linux, a doc confirma DGX Spark; Q2_0 e Gyro não rodam nele."
}'
printf '\nDisco: compare o download e os auxiliares na pasta onde salvará o modelo.\n'
printf 'A leitura de memória total não desconta os programas abertos. Não é garantia de que cabe.\n'
printf '\nComando oficial de instalação (apenas impresso, não executado):\n'
case "$sistema" in
    Linux|Darwin)
        printf '%s\n' 'curl -fsSL --connect-timeout 15 --max-time 120 https://github.com/Niko1221/Strata/releases/latest/download/install.sh -o install.sh && sh install.sh'
        ;;
    MINGW*|MSYS*|CYGWIN*)
        printf 'No PowerShell:\n%s\n' 'irm -TimeoutSec 120 https://github.com/Niko1221/Strata/releases/latest/download/install.ps1 | iex'
        ;;
    *) printf 'Sistema não identificado para instalação: veja as checklists.\n' ;;
esac
printf '\nO instalador exige hardware e driver compatíveis. Linux no WSL não confirma suporte ao host Windows.\n'
printf 'Depois de instalar, a doc orienta: strata launch\n'
printf 'veja TABELA.md\n'
