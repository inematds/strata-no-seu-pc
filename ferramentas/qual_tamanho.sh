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
# QT_UNIFICADA=1 para memória compartilhada não reconhecida (contar só a RAM).
if [[ "${QT_UNIFICADA:-0}" == 1 ]]; then unificada=1; fi
if [[ "$sistema" == Linux && ( "$arquitetura" == aarch64 || "$arquitetura" == arm64 ) ]] && [[ -z "${QT_FAKE_RAM_GB+x}" ]] && command -v nvidia-smi >/dev/null 2>&1; then
    modelo_gpu=$(nvidia-smi --query-gpu=name --format=csv,noheader 2>/dev/null || true)
    if [[ "$modelo_gpu" == *GB10* ]]; then unificada=1; fi
fi
if [[ -n "${QT_FAKE_DISCO_GB+x}" ]]; then
    disco=$QT_FAKE_DISCO_GB
else
    disco=$(df -Pk . 2>/dev/null | awk 'NR==2 {printf "%.3f", $4/1048576}')
    if ! numero "$disco"; then disco='não informado'; fi
fi
total=$(awk -v r="$ram" -v v="$vram" -v u="$unificada" 'BEGIN {printf "%.0f", r+(u?0:v)}')
printf 'Sistema: %s | Arquitetura: %s\n' "$sistema" "$arquitetura"
printf 'RAM: %s GB | VRAM detectada: %s GB\n%s\n' "$ram" "$vram" "$placa"
printf 'Soma apenas como referência: %s GB | Disco livre na pasta atual: %s GB\n' "$total" "$disco"
printf 'Leituras em base binária, exibidas como GB para comparação aproximada com a doc.\n'
if [[ "$unificada" == 1 ]]; then printf 'Memória unificada (ou ARM sem VRAM separada): RAM contada uma vez.\n'; fi
printf 'VRAM AMD/Intel não é detectada. Em outra memória compartilhada, não some duas vezes.\n'

# RAM dos especialistas + ~10 GB; a soma não escolhe o pacote normal.
awk -v r="$ram" -v v="$vram" -v t="$total" -v u="$unificada" -v a="$arquitetura" -v os="$sistema" -v disk="$disco" '
function download(nome, gb, detalhe) {
    printf "Download de referência — %s: %s GB%s.\n", nome, gb, detalhe
    if (disk ~ /^[0-9]+([.][0-9]+)?$/) {
        if (disk+0 < gb) print "AVISO: não cabe no disco livre informado."
        else print "Disco comporta essa referência; reserve espaço extra para auxiliares e preparação."
    } else print "Disco não informado: confira o espaço manualmente."
}
function opcao(nome, especialistas, sobra) {
    sobra=r-especialistas-10
    printf "%s: %g GB de especialistas + 10 GB; sobra = %g - %g - 10 = %g GB.\n", nome, especialistas, r, especialistas, sobra
    if(sobra<3) print "cabe apertado: prefira o menor, ou feche programas"
    if(sobra<0) print "A conta fica negativa: não cabe nessa estimativa do modo normal; confira o plano."
    if(nome=="IQ3_S" || nome=="IQ3_XXS") print nome ": o --plan mostra o tamanho do download."
    else download(nome,76," (limite superior da faixa conjunta 66–76 GB)")
}
BEGIN {
    arm=(a=="aarch64" || a=="arm64")
    print "Regra: especialistas na RAM + ~10 GB para sistema; GPU maior não reduz essa RAM fora do modo pouca RAM."
    print "Faixa da TABELA.md:"
    nominal=(r>=126?128:r>=94?96:r>=62?64:r>=46?48:r>=30?32:0)
    # Margem específica do kit para 125 GB lidos no Spark de 128 GB; ARM sozinho não confirma o modelo.
    spark=(arm && os=="Linux" && u && r>=125)
    if(spark) nominal=128
    if(nominal) printf "%s GB lidos (fica na faixa de %s GB da tabela)%s.\n", r, nominal, (spark?" unificados, se for DGX Spark":"")
    if(r<30) {
        print "Abaixo do mínimo da doc: a partir de 32 GB de RAM com GPU adequada; sem indicação automática segura."
    } else if(spark) {
        print "128 GB unificados: se for DGX Spark, IQ3_S ou NVFP4; só terminal."
        print "Outro ARM não tem compatibilidade confirmada. Q2_0 e Gyro não rodam no Spark."
        download("IQ3_S",84,""); download("NVFP4",128,"")
    } else if(r>=44) {
        if(r>=126) print "128+ GB de RAM"
        else if(r>=94) print "96 GB de RAM"
        else if(r>=62) print "64 GB de RAM"
        else if(r>=46) print "48 GB nominais de RAM; aplicar os limiares de especialistas da tabela."
        else print "44–47 GB de RAM; aplicar os limiares de especialistas da tabela."
        if(r>=62) {
            opcao("IQ3_XXS",43); opcao("IQ3_S",50)
            print "IQ3_S com pouca coisa aberta (MODELS.md)."
        } else if(r>=46) {
            if(!arm || os=="Darwin") opcao("Q2_0",34)
            else print "Q2_0 não roda no Linux ARM64."
            opcao("IQ2_XS",35.5)
        } else {
            if(!arm || os=="Darwin") opcao("Q2_0",34)
            if(r>=45.5) opcao("IQ2_XS",35.5)
        }
        if(r>=72) {print "Unsloth UD-IQ4_XS: ~72 GB de RAM."; download("UD-IQ4_XS",94,"")}
        if(r>=88) {print "Unsloth UD-Q4_K_XL: ~88 GB de RAM."; download("UD-Q4_K_XL",111,"")}
        if(r>=108) {print "Unsloth UD-Q5_K_XL: ~108 GB de RAM."; download("UD-Q5_K_XL",158,"")}
        if(r>=118) {print "Unsloth UD-Q6_K_XL: ~118 GB de RAM."; download("UD-Q6_K_XL",169,"")}
        if(r>=136) {print "Unsloth Q8_0: ~136 GB de RAM."; download("Q8_0",188,"")}
    } else if(!u && !arm && r>=30 && v>=12) {
        if(v<=16) printf "PC gamer: %g GB de RAM lidos + placa de %g GB (caso de pouca RAM e VRAM de 12–16 GB).\n", r, v
        else printf "Seu PC: %g GB de RAM lidos + placa de %g GB.\n", r, v
        print "Uso geral: Gyro-S, 27,6 GB RAM + VRAM; menor qualidade e mais lento. Para código: Coder, mais lento com leitura do SSD."
        download("Gyro-S",58.5,""); download("Coder",58.6," (estimativa: parte 1 do arquivo do modelo de 29,6 GB + tabela de ~29 GB; fora auxiliares)")
        if(v>=24) {
            print "Placa de 24 GB ou mais: Q2_0 ou IQ2_XS também no modo pouca RAM, conforme a doc."
            download("Q2_0/IQ2_XS",76," (referência conservadora)")
        }
    } else {
        print "Sem indicação automática segura; consulte TABELA.md e a compatibilidade."
        if(t<=32) print "Até 32 GB totais não comportam os quatro pacotes originais por inteiro."
    }
    if(arm) print "ARM não identifica o equipamento: confira plataforma, pacote e plano; memória compartilhada conta uma vez."
}'
printf '\nEstimativas: contexto e programas abertos também ocupam memória; não é garantia de que cabe.\n'
printf 'Gyro: compactação que usa menos memória e é mais lenta. NVFP4: formato de 4 bits da NVIDIA para placas novas.\n'
printf 'Somente leitura local. Consulte TABELA.md; nenhum comando Strata foi executado.\n'
