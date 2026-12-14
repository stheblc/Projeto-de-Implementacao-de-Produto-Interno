#!/usr/bin/env python3
"""
stats.py - Estatística descritiva + intervalo de confiança (95%, t-Student).

Lê um CSV de repetições do benchmark e calcula, por grupo, a média, o desvio
padrão amostral, o erro padrão e o intervalo de confiança de 95% (distribuição
t de Student, crítica aproximada via tabela embutida) para TEMPO_COMP e GFLOPS.

Sem dependências externas (apenas biblioteca padrão do Python 3).

Uso:
  python3 tools/stats.py <entrada.csv> [--group variacao,M,K,N] [--out stats.csv]

O padrão de agrupamento é 'variacao,M,K,N'. Para o benchmark MPI, use
'--group variacao,M,K,N,NP' para separar por número de processos.
"""

import csv
import sys
import math
import statistics
from collections import OrderedDict, defaultdict

# Tabela t-Student bicaudal (95%). df -> t_{0.975,df}. Para df > 120, usa-se 1.96.
T_TABLE = {
    1: 12.7062, 2: 4.3027, 3: 3.1824, 4: 2.7764, 5: 2.5706,
    6: 2.4469, 7: 2.3646, 8: 2.3060, 9: 2.2622, 10: 2.2281,
    11: 2.2010, 12: 2.1788, 13: 2.1604, 14: 2.1448, 15: 2.1314,
    16: 2.1199, 17: 2.1098, 18: 2.1009, 19: 2.0930, 20: 2.0860,
    21: 2.0796, 22: 2.0739, 23: 2.0687, 24: 2.0639, 25: 2.0595,
    26: 2.0555, 27: 2.0518, 28: 2.0484, 29: 2.0452, 30: 2.0423,
    31: 2.0395, 32: 2.0369, 33: 2.0345, 34: 2.0322, 35: 2.0301,
    36: 2.0281, 37: 2.0262, 38: 2.0244, 39: 2.0227, 40: 2.0211,
    41: 2.0195, 42: 2.0181, 43: 2.0167, 44: 2.0154, 45: 2.0141,
    46: 2.0129, 47: 2.0117, 48: 2.0106, 49: 2.0096, 50: 2.0086,
    51: 2.0076, 52: 2.0066, 53: 2.0057, 54: 2.0049, 55: 2.0040,
    56: 2.0032, 57: 2.0025, 58: 2.0017, 59: 2.0010, 60: 2.0003,
    80: 1.9901, 100: 1.9840, 120: 1.9799,
}


def t_crit(df):
    """Valor crítico t (bicaudal 95%) para df graus de liberdade."""
    if df in T_TABLE:
        return T_TABLE[df]
    if df > 120:
        return 1.96
    keys = sorted(T_TABLE)
    lo = keys[0]
    hi = keys[-1]
    for k in keys:
        if k <= df:
            lo = k
        if k >= df:
            hi = k
            break
    if hi == lo:
        return T_TABLE[lo]
    t = (df - lo) / (hi - lo)
    return T_TABLE[lo] + t * (T_TABLE[hi] - T_TABLE[lo])


def ci(data):
    """Retorna (n, media, desvio, sem, t, ci_low, ci_high) para uma lista."""
    n = len(data)
    if n == 0:
        return (0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0)
    mean = statistics.fmean(data)
    if n < 2:
        return (n, mean, 0.0, 0.0, 0.0, mean, mean)
    sd = statistics.stdev(data)
    sem = sd / math.sqrt(n)
    t = t_crit(n - 1)
    half = t * sem
    return (n, mean, sd, sem, t, mean - half, mean + half)


NUMERIC = {"TEMPO_IO", "TEMPO_COMP", "TEMPO_COMM", "GFLOPS", "NP", "THREADS", "BLOCK"}


def main():
    args = sys.argv[1:]
    if not args:
        print(__doc__)
        sys.exit(1)

    inp = args[0]
    group = ["variacao", "M", "K", "N"]
    out = None

    i = 1
    while i < len(args):
        if args[i] == "--group":
            group = args[i + 1].split(",")
            i += 2
        elif args[i] == "--out":
            out = args[i + 1]
            i += 2
        else:
            i += 1

    rows = []
    with open(inp, newline="") as f:
        reader = csv.DictReader(f)
        for r in reader:
            for key in NUMERIC:
                v = r.get(key, "").strip()
                r[key] = float(v) if v != "" else None
            rows.append(r)

    groups = defaultdict(list)
    for r in rows:
        key = tuple(str(r.get(g, "")) for g in group)
        groups[key].append(r)

    header_group = group
    metrics = ["TEMPO_COMP", "GFLOPS"]
    out_rows = []

    for key in sorted(groups.keys(), key=lambda k: tuple(_str_sort(x) for x in k)):
        recs = groups[key]
        vals = {m: [r[m] for r in recs if r.get(m) is not None] for m in metrics}
        row = OrderedDict()
        for g, v in zip(header_group, key):
            row[g] = v
        n_comp = len(vals["TEMPO_COMP"])
        row["n"] = n_comp
        for m in metrics:
            data = vals[m]
            if data:
                n, mean, sd, sem, t, lo, hi = ci(data)
                base = m.upper()
                row[f"{base}_mean"] = round(mean, 6)
                row[f"{base}_sd"] = round(sd, 6)
                row[f"{base}_ci95_low"] = round(lo, 6)
                row[f"{base}_ci95_high"] = round(hi, 6)
        out_rows.append(row)

    fieldnames = list(out_rows[0].keys()) if out_rows else []
    if out:
        with open(out, "w", newline="") as f:
            w = csv.DictWriter(f, fieldnames=fieldnames)
            w.writeheader()
            w.writerows(out_rows)
        print(f"estatísticas gravadas em {out}")

    # Tabela legível
    if not out_rows:
        print("sem dados")
        return
    print("\n" + " ".join(header_group + ["n", "TEMPO_COMP_mean",
          "TEMPO_COMP_CI95", "GFLOPS_mean", "GFLOPS_CI95"]))
    for r in out_rows:
        keypart = " ".join(str(r[g]) for g in header_group)
        tc = f"{r['TEMPO_COMP_mean']:.6f} [{r['TEMPO_COMP_ci95_low']:.6f}, {r['TEMPO_COMP_ci95_high']:.6f}]"
        gf = f"{r['GFLOPS_mean']:.4f} [{r['GFLOPS_ci95_low']:.4f}, {r['GFLOPS_ci95_high']:.4f}]"
        print(f"{keypart}  n={r['n']}  {tc}  {gf}")


def _str_sort(x):
    try:
        return (0, float(x))
    except (TypeError, ValueError):
        return (1, str(x))


if __name__ == "__main__":
    main()
