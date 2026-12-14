#!/usr/bin/env python3
"""
plot.py - Gera gráfico de barras SVG (com barras de erro do IC 95%) a partir
do CSV de estatísticas produzido por stats.py.

Sem dependências externas. O SVG pode ser aberto em navegador ou embutido no
relatório (PDF).

Uso:
  python3 tools/plot.py stats.csv grafico.svg \
      [--x variacao] [--facet M] [--metric GFLOPS_mean] \
      [--ci-low GFLOPS_ci95_low] [--ci-high GFLOPS_ci95_high]
"""

import csv
import sys
from collections import defaultdict


def num(x):
    try:
        return float(x)
    except (TypeError, ValueError):
        return 0.0


def main():
    args = sys.argv[1:]
    if len(args) < 2:
        print(__doc__)
        sys.exit(1)

    inp, out = args[0], args[1]
    x_key = "variacao"
    facet_key = "M"
    metric = "GFLOPS_mean"
    ci_low = "GFLOPS_ci95_low"
    ci_high = "GFLOPS_ci95_high"

    i = 2
    while i < len(args):
        if args[i] == "--x":
            x_key = args[i + 1]; i += 2
        elif args[i] == "--facet":
            facet_key = args[i + 1]; i += 2
        elif args[i] == "--metric":
            metric = args[i + 1]; i += 2
        elif args[i] == "--ci-low":
            ci_low = args[i + 1]; i += 2
        elif args[i] == "--ci-high":
            ci_high = args[i + 1]; i += 2
        else:
            i += 1

    rows = list(csv.DictReader(open(inp, newline="")))
    facets = defaultdict(list)
    for r in rows:
        facets[r[facet_key]].append(r)

    def sortkey(s):
        try:
            return (0, float(s))
        except ValueError:
            return (1, s)

    facets = {k: facets[k] for k in sorted(facets, key=sortkey)}

    # layout
    per_panel_h = 300
    panel_gap = 40
    chart_h = 220
    top = 40
    left = 90
    width = 820
    colors = ["#4c72b0", "#dd8452", "#55a868", "#c44e52", "#8172b3",
              "#937860", "#da8bc3", "#8c8c8c"]

    palette = {}

    def color(cat):
        if cat not in palette:
            palette[cat] = colors[len(palette) % len(colors)]
        return palette[cat]

    # data structure: per facet, ordered categories
    panels = {}
    global_max = 0.0
    for fac, recs in facets.items():
        cats = sorted({r[x_key] for r in recs})
        cat_max = max((num(r[metric]) for r in recs), default=0.0)
        global_max = max(global_max, cat_max)

    n_panels = len(facets)
    height = n_panels * per_panel_h + panel_gap

    svg = []
    svg.append(f'<svg xmlns="http://www.w3.org/2000/svg" width="{width}" '
               f'height="{height + 20}" font-family="sans-serif">')

    def esc(s):
        return str(s).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")

    def lbl(s):
        try:
            f = float(s)
            return str(int(f)) if f == int(f) else f"{f:g}"
        except (TypeError, ValueError):
            return esc(s)

    for pi, (fac, recs) in enumerate(facets.items()):
        y0 = pi * per_panel_h
        svg.append(f'<text x="{left}" y="{y0 + top - 12}" font-size="14" '
                   f'font-weight="bold">{esc(metric)} por {esc(facet_key)}={esc(fac)} '
                   f'({esc(x_key)})</text>')

        cats = sorted({r[x_key] for r in recs})
        n = len(cats)
        if n == 0:
            continue
        slot = (width - left - 40) / n
        bar_w = min(90, slot * 0.6)

        # baseline
        basey = y0 + top + chart_h
        svg.append(f'<line x1="{left}" y1="{basey}" x2="{width - 20}" y2="{basey}" '
                   f'stroke="#333" stroke-width="1"/>')

        for ci, cat in enumerate(cats):
            cx = left + 30 + ci * slot
            rec = next(r for r in recs if r[x_key] == cat)
            val = num(rec[metric])
            low = num(rec[ci_low])
            high = num(rec[ci_high])
            vmax = global_max if global_max > 0 else 1.0
            barh = chart_h * (val / vmax)
            lowh = chart_h * (low / vmax)
            highh = chart_h * (high / vmax)

            col = color(cat)
            svg.append(f'<rect x="{cx - bar_w/2:.1f}" y="{basey - barh:.1f}" '
                       f'width="{bar_w:.1f}" height="{barh:.1f}" fill="{col}"/>')
            # barra de erro
            svg.append(f'<line x1="{cx}" y1="{basey - highh:.1f}" x2="{cx}" '
                       f'y2="{basey - lowh:.1f}" stroke="#333" stroke-width="1.5"/>')
            svg.append(f'<text x="{cx}" y="{basey - barh - 22:.1f}" font-size="11" '
                       f'text-anchor="middle">{val:.2f}</text>')
            svg.append(f'<text x="{cx}" y="{basey + 16}" font-size="11" '
                       f'text-anchor="middle">{lbl(cat)}</text>')

    svg.append("</svg>")

    with open(out, "w") as f:
        f.write("\n".join(svg))
    print(f"gráfico salvo em {out}")


if __name__ == "__main__":
    main()
