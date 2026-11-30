#!/usr/bin/env python3
"""The guide's collector for the replay of the two enumerators (30 Nov 2026): sums the maximal profiles printed
by the programs (one JSON object a run or a shard) and compares them with the repository's table, data/rows.csv.

usage: sum.py N FILE [FILE ...]
"""
import csv, json, sys

n = int(sys.argv[1])
want = {}
for row in csv.DictReader(open("rows.csv")):
    keys = {k.lower(): v for k, v in row.items()}
    if int(keys.get("n")) == n:
        want[int(keys.get("k"))] = int(keys.get("m") or keys.get("value") or keys.get("count") or list(row.values())[-1])
tot, files, total_sets, seconds = None, 0, 0, 0.0
for f in sys.argv[2:]:
    text = open(f).read().strip()
    line = [l for l in text.splitlines() if l.startswith("{")]
    if not line:
        print("NO RESULT IN", f); sys.exit(1)
    d = json.loads(line[-1])
    assert d["n"] == n, f
    p = d["maximal_profile"]
    tot = p if tot is None else [a + b for a, b in zip(tot, p)]
    files += 1; total_sets += d["total"]; seconds += d.get("seconds", 0)
got = {k: tot[k] for k in range(1, 2 * n + 1)}
ok = got == want
print(f"n={n} files={files} all_sets={total_sets} maximal={sum(tot)} cpu_seconds={seconds:.0f} profile={[got[k] for k in range(1, 2 * n + 1)]} equals_table={ok}")
sys.exit(0 if ok else 1)
