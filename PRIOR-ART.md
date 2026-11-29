# Prior art

The size profiles n=1..7 were already published as the lab's supporting table for [OEIS A398184](https://oeis.org/A398184/a398184.txt); its current OEIS copy, checked 2026-11-13, ends at n=7. The source repository snapshot contains rows through n=10; its README says those rows were uploaded to OEIS, but they are absent from the OEIS copy we fetched. The OEIS entry itself counts all labelled maximal subsets, i.e. row sums, rather than entries by size. [A398172](https://oeis.org/A398172) counts all safe subsets whether maximal or not. [A000755](https://oeis.org/A000755) concerns the extreme 2n-point case, and [A277433](https://oeis.org/A277433) concerns the least size of a maximal set. These differ from the whole triangle. The source credits Sean A. Irvine with the n=8 A398184 total and the lab with the n=9 and n=10 totals.

OEIS searches on 2026-11-13, `https://oeis.org/search` with `fmt=json`:

| Exact query | Returned count |
|---|---:|
| `1,0,0,0,0,1,0,0,0,5,16,2` | 0 |
| `0,0,0,1,0,0,0,5,16,2` | 0 |
| `5,16,2,2,8,210,116,11` | 0 |
| `maximal no-three-in-line subsets size triangle` | 0 |

The second query omits the first row and part of the next; the third searches the consecutive nonzero size profiles for n=3 and n=4, a different flattening. These searches do not prove novelty. The supporting source table is credited to Aleksei Kudriashov; its linked programs describe independent methods, and we make no priority claim for the already public profiles.

## Literature search of 29 November 2026 (`athanor-oeis/LITERATURE-SEARCH.md`)

One search for the three no-three-in-line candidates (this repository and its two companions).

**Claim sheet.** (1) The triangle M(n,k) of maximal no-three-in-line subsets of the n X n grid with k points, labelled;
(2) all no-three-in-line subsets up to the symmetries of the square, n = 1..9; (3) maximal ones up to those
symmetries, n = 1..9. Fingerprints: the rows and runs in the READMEs; the least sizes of a maximal subset
4, 4, 6, 6, 8, 8, 8, 8 for n = 3..10. Anchors given to the agent: A000769, A000755, Flammenkamp's pages, and our own
entries A398172, A398184, A398580 marked as ours.

**Passes.** (1) A ChatGPT agent, blind brief: `prior-art/2026-11-29-chatgpt/` (`REPORT.md` verbatim, with
`IDENTIFIERS.md`). (2) The guide: 18 queries, `prior-art/2026-11-29-guide/`. Neither our notes of 13 Nov nor the
guide's queries had the two works below: the agent found them.

**Findings resolved by the guide** (29 Nov 2026):

| Work | Place | What it says | First public |
|---|---|---|---|
| OEIS A235453 (Heinrich Ludwig, Jan 12 2014), with its b-file of 99 terms | name, b-file | the triangle of the numbers of arrangements of k points with no three collinear on the n X n grid, up to the symmetries of the square; complete rows n = 1..9 | 12 Jan 2014 |
| O. Aichholzer, D. Eppstein and E.-M. Hainzl, Geometric dominating sets, arXiv:2203.13170 (PDF SHA-256 7444da13419edd96...; Comput. Geom. 108 (2023), 101913; EuroCG 2021) | Section 4, Table 1 | an independent dominating set in general position is exactly a maximal no-three-in-line subset; for n = 2..12 the least size is 4, 4, 4, 6, 6, 8, 8, 8, 8, 10, 10, the number of such sets is 1, 5, 2, 152, 8, 4136, 228, 11, 4, 108, 12, and up to symmetry 1, 2, 2, 26, 2, 573, 44, 3, 1, 19, 2 | April 2021 |
| OEIS A277433 (Robert Israel, 2016) | data | the least size of a maximal subset, n = 1..12 | 2016 |

**Two controls made from them** (the guide, 29 Nov 2026).
- For every n = 1..9, one plus the row sum of A235453 equals our count of all subsets up to symmetry
  (2, 6, 46, 667, 14066, 451720, 12713128, 514304337, 20987026978): nine matches of nine.
- The first nonzero entry of each row n = 2..10 of our triangle (1, 5, 2, 152, 8, 4136, 228, 11, 4) equals the number
  of smallest sets in Table 1 of Aichholzer, Eppstein and Hainzl: nine matches of nine, rows 9 and 10 among them.

Reported by the agent and not opened by the guide: E.-M. Hainzl's master's thesis (2020), the source of Table 1;
Adena, Holton and Kelly (1974) on the minimum problem; the survey of Klavžar, Tuite and Chandran (arXiv:2501.19385).
The agent found no source with the numbers of maximal subsets of intermediate sizes or their totals up to symmetry.

**Verdict.**
- Candidate 1 (this repository): `partly-known`. The least size and the number of smallest maximal subsets are
  published (2021); the largest size is A000755; the row sums are A398184 (ours). The entries in between:
  `not-found` in the sources and queries listed, as of 29 Nov 2026.
- Candidate 2: `follows`: one plus the row sums of A235453, in the OEIS since 2014.
- Candidate 3: `partly-known`: the smallest sets up to symmetry are published (2021), the largest are A000769; the
  totals: `not-found` elsewhere.

**What follows.** Candidate 1 stays a candidate (rows 9 and 10 still need the independent enumeration; the new
control covers only their first entries) and will cite Aichholzer, Eppstein and Hainzl and A277433 for the first
column. Candidate 2 is not submitted as a new sequence. Candidate 3 can be submitted with the two references.

**Limits.** Hainzl's thesis was not read by us (it may hold more than Table 1: the paper says all independent
dominating sets were enumerated for n <= 12). Google Scholar, Semantic Scholar and MathSciNet not reached.
