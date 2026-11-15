#!/usr/bin/env python3
"""Renderiza somente a seção de faixas HTML e TABELA*.md da fonte do script."""
from pathlib import Path
import csv,html,json,re
ROOT=Path(__file__).resolve().parents[1]
rows=list(csv.reader((ROOT/'ferramentas/faixas.tsv').open(),delimiter='\t'))
pt=json.loads((ROOT/'producao/fragmentos-fase6.pt.json').read_text())
translations=json.loads((ROOT/'producao/fragmentos-fase6.traducoes.json').read_text())
for lang,d in [('pt',pt),*translations.items()]:
    path=ROOT/('guia/index.html' if lang=='pt' else f'guia/{lang}/index.html')
    s=path.read_text()
    section=re.search(r'<section id="cabe">.*?</section>',s,re.S).group()
    title=re.search(r'<h2>.*?</h2>',section,re.S).group()
    cells=[[d['platforms'][0 if r[0]=='separada' else 1],r[3],r[4]] for r in rows]
    table='<div style="overflow-x:auto"><table><thead><tr>'+''.join('<th scope="col">'+html.escape(x)+'</th>' for x in d['headers'])+'</tr></thead><tbody>'
    table+=''.join('<tr>'+''.join('<td>'+html.escape(x)+'</td>' for x in row)+'</tr>' for row in cells)+'</tbody></table></div>'
    paras=lambda keys: ''.join('<p>'+html.escape(d[k])+'</p>' for k in keys)
    new='<section id="cabe"><div class="wrap">'+title+paras(['intro'])+table+paras(['notes','unified','disk'])+'<p>MODELS.md · DGX_SPARK_LINUX.md · FATOS.md</p></div></section>'
    path.write_text(s.replace(section,new,1))
    md=ROOT/('TABELA.md' if lang=='pt' else f'TABELA.{lang}.md')
    heading=md.read_text().splitlines()[0]
    text=heading+'\n\n'+d['intro']+'\n\n| '+' | '.join(d['headers'])+' |\n|---|---|---|\n'
    text+=''.join('| '+' | '.join(c)+' |\n' for c in cells)
    text+='\n'+'\n\n'.join(d[k] for k in ['notes','unified','disk'])+'\n\n'
    text+='Fontes / Sources / Fuentes: [MODELS.md](docs-oficiais/MODELS.md), [DGX_SPARK_LINUX.md](docs-oficiais/DGX_SPARK_LINUX.md), [FATOS.md](FATOS.md).\n'
    md.write_text(text)
