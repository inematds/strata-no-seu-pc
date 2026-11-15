# Falhas corrigidas

| data | o que quebrou | menor correção | prompt \| infra |
|---|---|---|---|
| 2026-11-15 | Tradutor retornou JSON com chaves extras e quebras escapadas | Corrigir só o invólucro JSON e normalizar quebras antes de validar e aplicar | prompt |
| 2026-11-15 | Limiares literais de RAM descartavam PCs de 32/64 GB e Spark com memória reservada; guia omitia pré-requisitos, verificações e traduções de apoio | Aplicar margem nominal, manter orçamento real por pacote, incluir comandos documentados e traduzir só trechos/documentos faltantes | prompt |
