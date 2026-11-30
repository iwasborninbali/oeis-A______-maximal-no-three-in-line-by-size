#!/usr/bin/env bash
# The guide's replay of the two enumerators of maximal no-three-in-line sets (candidate N7), 30 Nov 2026.
# Stage 0: build, controls n = 2..8. Stage 1: n = 9, both programs whole. Stage 2: n = 10, the row program in
# 512 shards. Stage 3: n = 10, the determinant program in 512 shards. A ring after stages 1, 2 and 3.
# Finished shards are kept: a restart goes on where it stopped.
cd "$(dirname "$(readlink -f "$0")")"
RING=/home/guide/home/bin/ring
W=${WORKERS:-5}
gcc -O3 -march=native -std=c11 -Wall -Wextra line_rows.c -o line_rows 2> logs/build-row.txt || exit 3
gcc -O3 -march=native -std=c11 -Wall -Wextra determinant_check.c -o determinant_check 2> logs/build-det.txt || exit 3
sha256sum line_rows.c determinant_check.c line_rows determinant_check rows.csv > SHA256SUMS
date -u +%FT%TZ >> started
: > logs/controls.txt
for n in 2 3 4 5 6 7 8; do
  ./line_rows $n > logs/row-$n.txt 2>&1; ./determinant_check $n 0 1 2 > logs/det-$n.txt 2>&1
  { python3 sum.py $n logs/row-$n.txt; python3 sum.py $n logs/det-$n.txt; } >> logs/controls.txt 2>&1
done
if [ ! -e logs/row-9.ok ]; then (./line_rows 9 > logs/row-9.txt 2>&1 && touch logs/row-9.ok) & fi
if [ ! -e logs/det-9.ok ]; then (./determinant_check 9 0 1 2 > logs/det-9.txt 2>&1 && touch logs/det-9.ok) & fi
wait
{ python3 sum.py 9 logs/row-9.txt; python3 sum.py 9 logs/det-9.txt; } > logs/n9.txt 2>&1
$RING n7 "N7 replay, n = 9, both programs at home: $(tr '\n' ' ' < logs/n9.txt | cut -c1-600)" || true
shard() {  # program index
  out=shards/$1/$(printf %04d $2).txt
  [ -s "$out.ok" ] && return 0
  if [ "$1" = row ]; then ./line_rows 10 --shard $2 --shards 512 --split-rows 2 > "$out" 2>&1; else ./determinant_check 10 $2 512 2 > "$out" 2>&1; fi
  [ $? -eq 0 ] && grep -q '^{' "$out" && echo ok > "$out.ok"
}
export -f shard
for prog in row det; do
  seq 0 511 | xargs -P $W -I{} bash -c "shard $prog {}"
  n_ok=$(ls shards/$prog/*.ok 2>/dev/null | wc -l)
  if [ "$n_ok" = 512 ]; then python3 sum.py 10 shards/$prog/*.txt > logs/n10-$prog.txt 2>&1; else echo "only $n_ok of 512 shards finished" > logs/n10-$prog.txt; fi
  $RING n7 "N7 replay, n = 10, program $prog at home: $(tr '\n' ' ' < logs/n10-$prog.txt | cut -c1-700)" || true
done
