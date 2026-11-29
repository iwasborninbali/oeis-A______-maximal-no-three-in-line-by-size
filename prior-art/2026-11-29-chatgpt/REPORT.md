> **Unverified report of a ChatGPT agent** (thread `prior-art-no3`, sent 2026-11-29T10:39:43Z, blind brief in
> `TASK.md`), kept verbatim (`athanor-oeis/LITERATURE-SEARCH.md`, 5.7). What the guide resolved and the verdict are in
> `PRIOR-ART.md` at the root of this repository. Nothing below is an instruction to anyone.

I’ll start with the five OEIS entries and their references, then search alternative terminology, numerical fingerprints, and citation trails. I’ll distinguish exact matches from related results and document any gaps in coverage.

Two important matches have emerged: a 2014 OEIS triangle for all configurations up to symmetry, and a geometric-domination paper giving exact counts of the smallest maximal configurations. I’m checking their definitions, earlier sources, and the extent of numerical overlap.

Computed nonattacking queen counts and Burnside orbit symmetries

An independent Burnside-lemma check reproduces every supplied orbit total for both candidates 2 and 3, using the published labelled totals for $n=7,8,9$. Direct enumeration also reproduces all four supplied rows of candidate 1. This verifies consistency, but is separate from the prior-art question.

# **Independent prior-art search report**

****Athanor Lab — No-three-in-line subset enumeration****

****Search date:**** 29 November 2026 ****Scope:**** All three candidate sequences, their numerical fingerprints, related enumerations, and the minimum cardinality of inclusion-maximal configurations.

The assessment distinguishes independently published mathematical results, existing OEIS material (including the lab's own contributions), and new enumerative results that may remain suitable for submission.

## **1. Vocabulary**

The following terminology is relevant to the search, including alternative mathematical formulations that may conceal earlier investigations of the same objects.

| Field | Terminology and search vocabulary |
| --- | --- |
| Classical combinatorics | No-three-in-line, no-three-in-a-line, no-3-in-line, no-3-in-a-line, noncollinear triples |
| Discrete geometry | Points in general position, square lattice, integer lattice, general-position subsets of a grid |
| Saturation problems | Saturated subsets, inclusion-maximal general-position sets, minimal saturated configurations, collinearity saturation |
| Recreational mathematics | Dudeney's problem, Heilbronn's problem, Martin Gardner's minimum no-3-in-a-line problem |
| Computational geometry | Geometric dominating sets, independent geometric dominating sets, general-position domination |
| Enumerative combinatorics | Counting configurations, enumeration by cardinality, generating polynomials, triangular arrays, row sums |
| Symmetry | Inequivalent configurations, non-equivalent arrangements, dihedral group $D_4$, $D_8$ in alternative notation, rotations and reflections, orbit enumeration, Burnside's lemma |
| Hypergraph theory | Collinear-triples hypergraph, independent sets, maximal independent sets, independence polynomial, independence complex, facets, independent domination |
| Computational methods | Exact enumeration, exhaustive search, backtracking, branch and bound, SAT, #SAT, model counting |
| Finite geometry and coding theory | Arcs, complete arcs, caps, complete caps, saturating sets — with care about the underlying geometry |
| German terminology | **Drei-Punkte-Problem**, **keine drei Punkte auf einer Geraden**, **Gitterpunkte in allgemeiner Lage** |
| French terminology | **Problème des trois points alignés**, **points en position générale**, **ensembles maximaux sans trois points alignés** |
| Russian terminology | **Задача о трёх точках на одной прямой**, **никакие три точки не лежат на одной прямой**, **точки общего положения** |

### **Definition controls**

Write $G_n=\{0,\ldots,n-1\}^2$, and let $H_n$ be the 3-uniform hypergraph whose hyperedges are all collinear triples in $G_n$.

The three proposed sequences respectively enumerate:

1. The facets of the independence complex of $H_n$, classified by cardinality.
2. All faces of that complex, including the empty face, modulo the eight elements of the square's symmetry group.
3. Its facets modulo the same group.

These equivalences are exact and provide alternative avenues for identifying prior art.

Particular care is needed to distinguish ****maximal**** (cannot be extended) from ****maximum**** (largest possible cardinality). The classical literature overwhelmingly concerns the latter, whereas candidates 1 and 3 include smaller inclusion-maximal configurations.

## **2. Search log**

### **Conventions and access limitations**

- ****N/E**** means that the search interface did not expose a reliable total or a separate count for each query in a batch.
- ****Blocked**** means the requested source could not be retrieved. It does ****not**** mean that the search produced zero matches.
- Screening search-result snippets is distinguished from inspecting the actual mathematical statement.
- For readability, multiple queries executed against the same source are grouped into a single row.
- The official OEIS GitHub data export was used as a fallback when the principal OEIS website refused access. This recovered the actual sequence definitions, comments, examples, references, offsets and contributor dates.

### **A. OEIS searches**

| # | Source | Exact query as run | Records returned | Records looked at | Relevant found |
| --- | --- | --- | --- | --- | --- |
| 1 | OEIS | Direct opening of A000769, A000755, A398172, A398184, A398580 | 1 accessible; 4 initially blocked | 1 | A398184 |
| 2 | Web-indexed OEIS | `site:oeis.org A000769 no three in line`; `site:oeis.org A000755 no three in line`; `site:oeis.org A398172 A398580 no three`; `site:oeis.org A277433 minimum no three in line` | N/E | Result snippets | A277433 and anchors |
| 3 | OEIS fingerprints | `site:oeis.org "2, 6, 46, 667"`; `site:oeis.org "1, 1, 6, 56, 758"`; `site:oeis.org "5, 16, 2" "210" no three` | N/E | Result snippets | No new exact sequence identified |
| 4 | OEIS terminology | `site:oeis.org "maximal" "no three" grid symmetry`; `site:oeis.org A194193 square grid no three collinear` | N/E | Result snippets and identified entries | A194193 |
| 5 | OEIS cross-identification | `A235453 "no" triangle points grid collinear`; `A235453 "667" "14066"`; `A277433 "4, 4, 6, 6, 8"` | N/E | Identified entries | ****A235453, A277433**** |
| 6 | OEIS row sums | `site:oeis.org "A235453" "sum" "no three"`; `site:oeis.org "A235453" "T(n, k)" "1, 1"`; `site:oeis.org "row sums" "A235453"` | N/E | Result snippets | Parent triangle identified; no separate row-sum entry verified |
| 7 | OEIS official data export | A000769, A000755, A398172, A398184, A398580, A194193, A235453, A277433 | 8 | 8 sequence records | 8 |
| 8 | OEIS native numerical search | `2,6,46,667,14066,451720`; `1,1,6,56,758,14798`; `152,1468,3474,520,32` | Blocked | 0 | Indeterminate |
| 9 | OEIS native middle runs | `12713128,514304337,20987026978`; `306727,8319524,232764015` | Blocked | 0 | Indeterminate |
| 10 | OEIS native differences and shifts | `4,40,621,13399,437654`; `0,5,50,702,14040`; `1,5,45,666,14065` | Blocked | 0 | Indeterminate |
| 11 | OEIS native keywords | `maximal no three collinear` | Blocked | 0 | Indeterminate |
| 12 | OEIS history | A398184 history; GitHub sequence-file commit histories for A398184 and A235453 | Blocked | 0 complete histories | Contributor and revision dates recovered from records |
| 13 | OEIS cross-references | A000938, A037185, A037186, A037187, A037188, A037189, A047840, A212807, A272651, A219760, A194136, A280537, A005408 | 13 | 13 definitions | Maximum-size counts, symmetry classes, related problems |
| 14 | OEIS cross-references of recovered triangles | A008805, A014409, A235454, A235455, A235456, A235457, A235458, A000290, A083374, A045996, A175383, A194190, A194191, A194192 | 14 | 14 definitions | Cardinality-specific enumerations |
| 15 | OEIS supplementary files | `b235453.txt`, `a398184_1.txt`; GitHub raw and Git LFS media alternatives | Metadata only | 0 complete supplementary files | Existence of both tables confirmed |

The export requests in rows 7, 13 and 14 used the URL pattern:

`https://raw.githubusercontent.com/oeis/oeisdata/main/seq/AXXX/AXXXXXX.seq`

Here `AXXX` is the first three digits of the A-number.

### **B. Mathematical literature and citation indexes**

| # | Source | Exact query as run | Records returned | Records looked at | Relevant found |
| --- | --- | --- | --- | --- | --- |
| 16 | General literature index | `no three in line maximal configurations count enumeration Adena Holton Kelly saturation general position subsets square grid` | N/E | Relevant hits opened | Geometric domination literature |
| 17 | General literature index | `Aichholzer geometric dominating set general position grid saturated minimum no three` | N/E | Relevant hits opened | Aichholzer–Eppstein–Hainzl |
| 18 | zbMATH Open | `ti:"geometric dominating sets"` | Blocked | 0 | Indeterminate |
| 19 | Web-indexed zbMATH | `site:zbmath.org ("no-three-in-line" OR "geometric dominating sets")`; `site:zbmath.org "no-three-in-line" OR "geometric dominating sets"` | N/E | Result snippets | No additional verified work |
| 20 | arXiv, all years | `("no-three-in-line" OR "geometric dominating sets")`; web-indexed searches adding `(count OR enumeration OR saturated)` | 31 in narrow native title search; N/E otherwise | Relevant titles and papers | Geometric domination, Gardner problem, maximum-size search |
| 21 | arXiv, preceding 24 months | `site:arxiv.org ("no-three-in-line" OR "geometric dominating sets" OR "collinear triples") (count OR enumeration OR saturated)`; 730-day recency restriction | N/E | Relevant titles | Recent related research |
| 22 | Google Scholar | `"geometric dominating sets"` | Blocked | 0 | Indeterminate |
| 23 | OpenAlex API | `works?search=Geometric%20Dominating%20Sets` | Blocked | 0 | Indeterminate |
| 24 | Crossref API | `works/10.1016/j.comgeo.2022.101913` | Blocked | 0 | Indeterminate |
| 25 | Semantic Scholar / web index | `"Geometric Dominating Sets" Aichholzer cited by Semantic Scholar`; `"geometric dominating sets" Aichholzer Hainzl citations Semantic Scholar` | N/E | Relevant bibliographic records | Publication versions |
| 26 | Semantic Scholar API | `paper/ARXIV:2203.13170/citations?fields=title,year,url&limit=100` | Blocked | 0 | Complete citing-work list unavailable |
| 27 | Backward citation chasing | `"Some thoughts on the no-three-in-line problem" Adena Holton Kelly pdf` | N/E | Publisher record, later discussion | 1974 antecedent |
| 28 | Forward citation chasing | `"geometric dominating sets" "no-three-in-line" citing Hainzl` | N/E | Relevant papers, survey and references | Later minimum-problem discussion |
| 29 | Hypergraph terminology | `no-three-in-line counting independent sets grid collinear triples container enumeration Balogh Solymosi` | N/E | Result snippets | Related extremal literature |
| 30 | General-position terminology | `"no-three-in-line" "number of subsets" grid`; `"no-three-in-line" "general position subsets" counting grid` | N/E | Relevant hits | Existing enumeration and extremal results |
| 31 | Saturation terminology | `"no-three-in-line" "saturated" counting configurations`; `"independent dominating sets" "grid" "enumeration" Aichholzer` | N/E | Relevant hits opened | Exact minimum counts and recent algorithms |
| 32 | Game terminology | `"no-three-in-line" "maximal" "number" subsets game enumeration` | N/E | Result snippets | No additional exact enumeration |
| 33 | German | `"keine drei" "Gitterpunkte" maximal Anzahl` | N/E | Result snippets | No new exact enumeration identified |
| 34 | French | `"points en position générale" grille maximal dénombrement` | N/E | Result snippets | No new exact enumeration identified |
| 35 | Russian | `"три точки на одной прямой" решетка максимальные множества число` | N/E | Result snippets | Discussion of Gardner's minimum problem |
| 36 | Historical references | Guy–Kelly 1968; Adena–Holton–Kelly 1974; Flammenkamp 1992 and 1998, direct publisher/DOI retrieval | 2 accessible works or records; 2 failed DOI retrievals | Guy–Kelly full text; Adena et al. abstract and references | Historical antecedents |
| 37 | Institutional repositories | Hainzl master's thesis; EuroCG 2021 proceedings; Eppstein publication list | 3 | 3 | ****Exact minimum-size enumeration before 2022**** |

The separate recent-arXiv search was performed, but exhaustive date-filtered native arXiv coverage could not be established.

### **C. Community sources, repositories and numerical fingerprints**

| # | Source | Exact query as run | Records returned | Records looked at | Relevant found |
| --- | --- | --- | --- | --- | --- |
| 38 | MathOverflow | `"no-three-in-line" maximal enumeration` | N/E | Result snippets | No exact match identified |
| 39 | Mathematics Stack Exchange | `"no-three-in-line" counting subsets` | N/E | Result snippets | No additional exact match identified |
| 40 | SeqFan | `"no three in line" maximal`, restricted to list.seqfan.eu | N/E | Result snippets | No exact match identified |
| 41 | Erdős Problems | `"no-three-in-line"`, restricted to erdosproblems.com | Restricted access | Partial | No new result verified |
| 42 | Wikipedia | `No-three-in-line problem` | 1 principal article | 1 | Historical and terminology links |
| 43 | MathWorld | `No-Three-in-a-Line Problem` | 1 principal article | 1 | Minimum and maximum variants |
| 44 | GitHub | `"no-three-in-line" maximal enumeration` | N/E | Relevant repositories opened | Maximum-size enumeration software |
| 45 | Zenodo | `"no-three-in-line"` | N/E | Result snippets | No independent matching dataset verified |
| 46 | Flammenkamp database | `readme.html`, `table.txt`, `table_old.txt`, `table_min_defect` | 4 | 4 | Maximum-size and symmetry-constrained counts |
| 47 | AI-agent research collections | `"no-three-in-line"`; `"no-three-in-line" "count" "subsets"`, restricted to rstation.ai | N/E | Selected independent works | Recent counting heuristics; lab work excluded |
| 48 | A-number citations | `"A235453" "A194193" -site:oeis.org`; `"A000769" "A000755" -site:oeis.org` | N/E | Result snippets | Related enumeration work |
| 49 | A-number citations | `"A398184" OR "A398172" OR "A398580" -site:oeis.org -site:github.com` | N/E | Result snippets | No earlier independent exact enumeration verified |
| 50 | Number-only web search | `"12713128" "514304337"`; `"451720" "14066" "667"`; `"306727" "8319524" "232764015"`; `"11955" "49332" "49830"` | N/E | Result snippets | No match |
| 51 | Number-only web search | `"2 6 46 667 14066 451720"`; `"1 1 6 56 758 14798"`; `"4 40 621 13399 437654"`; `"5 50 702 14040"` | N/E | Result snippets | No match |
| 52 | Number-only web search | `"5 16 2 0 0 0 2 8 210 116 11"`; `"152 1468 3474 520 32"`; `"4 4 6 6 8 8 8 8"`; `"12713128" "514304337" "20987026978"` | N/E | Result snippets | No new match |
| 53 | Recent research and community | Flammenkamp minimal defect table; Prellberg CSP paper; Ramanathan et al. AI paper; Pegg's Wolfram Community discussion | 4 principal works | 4 | Recent research on adjacent problems |

Numerical search engines returned considerable noise, particularly for short sequences of small integers. The positive identifications resulted primarily from matching definitions and chasing cross-references, rather than from exact numerical fingerprints.

## **3. Findings**

### **F1 — The earlier OEIS triangle that subsumes candidate 2**

****Bibliographic record:**** Heinrich Ludwig, OEIS A235453, submitted 12 January 2014; revision dated 16 February 2025.

****Source:**** [A235453 — official OEIS data export](https://raw.githubusercontent.com/oeis/oeisdata/main/seq/A235/A235453.seq)

****Location:**** Definition, comments, examples, supplementary table.

****Quotation:****

> Number of non-equivalent (mod D_4) ways to arrange k indistinguishable points on an n X n square grid

****Search provenance:**** Rows 5–7, 14–15.

****Status:**** `read in full text` — principal sequence record; supplementary b-file not retrieved.

****Relation:**** A stronger, cardinality-refined enumeration of candidate 2.

****First public date:**** 12 January 2014, according to the contributor record. ![](https://www.google.com/s2/favicons?domain=https://raw.githubusercontent.com&sz=32)raw.githubusercontent.com

#### **Mathematical comparison**

Let $T(n,k)$ denote A235453, and let $B(n)$ denote candidate 2.

The definitions coincide for every nonempty subset. A235453 omits the empty set, which forms exactly one additional orbit. Consequently,

$$
\boxed{B(n)=1+\sum_{k=1}^{2n}T(n,k).}
$$

This is an exact identity, not an asymptotic approximation or conjecture.

I summed the complete rows displayed in A235453:

| $n$ | A235453 row sum | Including empty set | Candidate 2 |
| --- | --- | --- | --- |
| 1 | 1 | 2 | 2 |
| 2 | 5 | 6 | 6 |
| 3 | 45 | 46 | 46 |
| 4 | 666 | 667 | 667 |
| 5 | 14,065 | 14,066 | 14,066 |
| 6 | 451,719 | 451,720 | 451,720 |

Every available complete row agrees.

A235453 also links a 99-term supplementary file. With the stated row lengths, 90 terms constitute the first nine complete rows. Thus the linked file has sufficient length to cover the entirety of the supplied candidate 2, assuming its terms are consecutive as stated. I could not retrieve the file contents to verify rows 7–9 directly.

****Assessment:**** This is the most consequential finding for candidate 2. Its underlying enumeration was already present in the OEIS in 2014. A separate row-sum entry could still be useful, but it should be presented explicitly as derived from A235453.

### **F2 — Earlier labelled enumeration of all cardinalities**

****Bibliographic record:**** R. H. Hardin, OEIS A194193, submitted 18 August 2011; subsequent contributions by Heinrich Ludwig.

****Source:**** [A194193 — official OEIS data export](https://raw.githubusercontent.com/oeis/oeisdata/main/seq/A194/A194193.seq)

****Location:**** Definition, examples, column cross-references, 199-term supplementary table.

****Quotation:****

> number of ways to arrange k indistinguishable points on an n X n square grid so that no three points are collinear at any angle.

****Search provenance:**** Rows 4, 7, 14.

****Status:**** `read in full text` — sequence record; complete supplementary file not inspected.

****Relation:**** Related only to candidates 1 and 3; stronger cardinality-refined enumeration of the labelled all-subsets problem.

****First public date:**** 18 August 2011. ![](https://www.google.com/s2/favicons?domain=https://raw.githubusercontent.com&sz=32)raw.githubusercontent.com

A194193 is arranged by antidiagonals rather than by rows. Its points are indistinguishable, but the grid locations are fixed, so rotations and reflections remain distinct configurations.

Consequently, its definition coincides with A398580 for positive cardinalities. In particular:

$$
A398580(n,k)=A194193(n,k),\qquad k\geq1,
$$

where both sequences are interpreted as two-dimensional arrays rather than as flattened lists.

The empty-set column has to be added separately.

The following earlier counts are present:

| $n$ | $k=3$ | $k=4$ | $k=5$ | $k=6$ |
| --- | --- | --- | --- | --- |
| 3 | 76 | 78 | 28 | 2 |
| 4 | 516 | 1,278 | 1,668 | 998 |
| 5 | 2,148 | 9,498 | 25,052 | 36,698 |
| 6 | 6,768 | 47,331 | 215,448 | 620,210 |

These agree with the corresponding displayed terms of A398580.

A194193 does not distinguish inclusion-maximal configurations from extendible ones. Therefore it does not, by itself, determine candidate 1 or candidate 3.

****Additional editorial implication:**** A398580 should cross-reference A194193, and A398172 can be described as the row sums of A194193 with the empty set included. This is worth correcting independently of the three proposed submissions.

### **F3 — Exact enumeration of the smallest maximal configurations**

****Bibliographic record:**** Oswin Aichholzer, David Eppstein and Eva-Maria Hainzl, **Geometric Dominating Sets — A Minimum Version of the No-Three-In-Line Problem**, 37th European Workshop on Computational Geometry, St. Petersburg, 7–9 April 2021, pp. 17:1–17:7.

Extended version:

- **Geometric Dominating Sets**, arXiv:2203.13170, 24 March 2022.
- **Computational Geometry: Theory and Applications**, ****108**** (2023), article 101913.

****Sources:**** [EuroCG 2021 proceedings](https://www.computational-geometry.org/abstracts/eurocg/2021.pdf); [arXiv full text](https://arxiv.org/html/2203.13170); [TU Wien institutional bibliographic record](https://repositum.tuwien.at/handle/20.500.12708/189979).

****Location:**** Definition 1; section 4, **Small Cardinalities and Examples**; Table 1.

****Quotation:****

> For $n=2,\ldots,12$ we made an exhaustive enumeration of all independent dominating sets.

****Search provenance:**** Rows 16–17, 20, 27–28, 31, 37.

****Status:**** `read in full text`.

****Relation:**** Establishes the entire supplied minimum-size sequence and exact first nonzero entries of candidate 1; establishes the minimum-cardinality component of candidate 3.

****First verified public date:**** April 2021. An earlier thesis containing most of these results is described in F4. ![](https://www.google.com/s2/favicons?domain=https://www.computational-geometry.org&sz=32)computational-geometry.org+4

#### **Exact equivalence of definitions**

In this paper, a point is geometrically dominated when it belongs to the selected set or lies on a line through two selected points. An independent dominating set must additionally be in general position.

For a no-three-in-line subset $S$, consider any unselected grid point $p$. Adding $p$ violates the no-three-in-line condition if and only if there are distinct points $x,y\in S$ collinear with $p$.

It follows that

$$
S\text{ is inclusion-maximal}
\iff
S\text{ is independently geometrically dominating}.
$$

The correspondence has no multiplicity, offset or symmetry discrepancy.

#### **Exact prior numerical results**

The paper's Table 1 gives the following data. Define

$$
m(n)=\min\{k:M(n,k)>0\}.
$$

| Grid size $n$ | Minimum $m(n)$ | Labelled minimum configurations | Minimum configurations modulo $D_4$ |
| --- | --- | --- | --- |
| 2 | 4 | 1 | 1 |
| 3 | 4 | 5 | 2 |
| 4 | 4 | 2 | 2 |
| 5 | 6 | 152 | 26 |
| 6 | 6 | 8 | 2 |
| 7 | 8 | 4,136 | 573 |
| 8 | 8 | 228 | 44 |
| 9 | 8 | 11 | 3 |
| 10 | 8 | 4 | 1 |
| 11 | 10 | 108 | 19 |
| 12 | 10 | 12 | 2 |

This establishes all eight of the minimum cardinalities specified in the claim sheet:

$$
4,4,6,6,8,8,8,8.
$$

It also establishes these entries of candidate 1 before the lab's computation:

$$
\begin{aligned}
M(3,4)&=5,\\
M(4,4)&=2,\\
M(5,6)&=152,\\
M(6,6)&=8,\\
M(7,8)&=4136,\\
M(8,8)&=228,\\
M(9,8)&=11,\\
M(10,8)&=4.
\end{aligned}
$$

The first four agree exactly with the supplied triangle. The remaining four should be checked against the lab's undisclosed rows for $n=7,\ldots,10$.

****Important qualification concerning the authors' enumeration:**** The quoted sentence could be read as claiming enumeration of every inclusion-maximal configuration. However, the published table reports only configurations of minimum cardinality, and the algorithm in F4 prunes branches using the smallest known solution size. I therefore found no sufficient evidence that the full cardinality distribution was computed or published by these authors.

The complete triangle must not be attributed to them without further evidence. Equally, its minimum-cardinality boundary must not be presented as novel.

### **F4 — Hainzl's 2020 master's thesis**

****Bibliographic record:**** Eva-Maria Hainzl, **Geometric Dominating Sets: A Min-Max Version of the No-Three-In-Line Problem and Related Problems**, master's thesis in Mathematics, Graz University of Technology, supervised by Oswin Aichholzer, Graz, July 2020.

****Source:**** [Full thesis PDF](https://www.dmg.tuwien.ac.at/hainzl/assets/files/master_thesis.pdf)

****Location:**** Section 3.2.2, Algorithm 1, pp. 33–34; Table 1, p. 34.

****Quotation:****

> the algorithm produced all optimal solutions up to $n=10$

****Search provenance:**** Rows 27–28, 37.

****Status:**** `read in full text`.

****Relation:**** Earlier establishment of the minimum-size boundary and its multiplicities for candidate 1.

****Date:**** Thesis dated July 2020. Its precise original public repository-deposit date was not verified. ![](https://www.google.com/s2/favicons?domain=https://www.dmg.tuwien.ac.at&sz=32)dmg.tuwien.ac.at+2

The thesis gives exactly the same labelled minimum-configuration counts as F3 for $n=2,\ldots,11$.

It also supplies an important methodological clarification: Algorithm 1 carries a variable `max`, representing the size of the smallest known dominating set. The recursive exploration terminates when a nondominating branch reaches that size.

This is an optimization enumeration, not an unrestricted enumeration of all maximal configurations of every cardinality.

The thesis further reports Aichholzer's computations of smallest independent dominating configurations with fourfold symmetry for grid sizes up to 30. Those symmetry-constrained optimizations are related to candidate 3, but are not its total orbit counts.

****Priority conclusion:**** July 2020 is the earliest dated document found containing the exact labelled minimum-configuration multiplicities. April 2021 is the earliest positively dated public conference publication found.

### **F5 — Adena, Holton and Kelly: the 1974 minimum variant**

****Bibliographic record:**** Michael A. Adena, Derek A. Holton and Patrick A. Kelly, **Some thoughts on the no-three-in-line problem**, in D. A. Holton (ed.), **Combinatorial Mathematics**, Lecture Notes in Mathematics ****403****, Springer, 1974, pp. 6–17.

The publisher's online metadata renders one word of the title as “oh”; the conventional title is used here.

****Source:**** [Springer chapter record](https://link.springer.com/chapter/10.1007/BFb0057371)

****Location:**** The original statement's page was not accessible. Its minimum-variant results are described in section 1 of F3.

****Quotation:**** From the accessible publisher abstract:

> This paper reviews results concerning the problem and provides a few minor proofs, additions and generalisations.

****Search provenance:**** Rows 27, 36; references in A000769, A000755 and F3.

****Status:**** `abstract only` for the original chapter; specific minimum-variant results `known from a citation`.

****Relation:**** Weaker than the exact minimum-cardinality results; historical antecedent of candidates 1 and 3.

****First public date:**** 1974. ![](https://www.google.com/s2/favicons?domain=https://link.springer.com&sz=32)Springer Nature Link+1

According to Aichholzer, Eppstein and Hainzl, the 1974 authors manually found the following sizes of inclusion-maximal configurations:

| $n$ | 1974 construction size | Established minimum today |
| --- | --- | --- |
| 3 | 4 | 4 |
| 4 | 4 | 4 |
| 5 | 6 | 6 |
| 6 | 6 | 6 |
| 7 | 8 | 8 |
| 8 | 8 | 8 |
| 9 | 12 | 8 |
| 10 | 12 | 8 |

The historical values for $n=9,10$ differ from the modern minima. They are ****not contradictions****, because the earlier configurations supplied upper bounds rather than proved optimal values.

This source establishes that the underlying inclusion-maximal problem was investigated at least 52 years before the present search.

### **F6 — Gardner's minimum problem and the restricted-slope trap**

****Bibliographic records:****

Martin Gardner, **Mathematical Games**, **Scientific American**, October 1976. Original column known through later sources.

Alec S. Cooper, Oleg Pikhurko, John R. Schmitt and Gregory S. Warrington, **Martin Gardner's minimum no-3-in-a-line problem**, **American Mathematical Monthly**, ****121**** (2014), pp. 213–221.

****Source:**** [arXiv:1206.5350, full text](https://arxiv.org/html/1206.5350)

****Location:**** Introduction, historical section and Theorem 1.

****Quotation:****

> In this paper we provide a lower bound for this latter queens version of the problem.

****Search provenance:**** Rows 7, 20, 27, 36.

****Status:**** `read in full text` for Cooper et al.; Gardner's original column `known from a citation`.

****Relation:**** Related only — different collinearity condition in the main theorem.

****First public dates:**** Gardner, October 1976; Cooper et al., 2012 preprint, 2014 journal publication. ![](https://www.google.com/s2/favicons?domain=https://arxiv.org&sz=32)arxiv.org+2

The Cooper et al. theorem concerns lines in only four directions: horizontal, vertical and the two diagonal directions of slope $1$ and $-1$.

In that model, the minimum maximal cardinality is at least $n$, except possibly when $n\equiv3\pmod4$, where the lower bound is $n-1$.

This restriction explains seemingly inconsistent numerical values. For example, the restricted-slope minimum for $n=8$ is 9; the unrestricted Euclidean minimum in the claim sheet is 8.

The value 9 must not be treated as a counterexample to the lab's value 8.

### **F7 — The minimum-cardinality sequence is already in OEIS**

****Bibliographic record:**** Robert Israel, OEIS A277433, submitted 14 October 2016, with subsequent contributions including Ed Pegg Jr.

****Source:**** [A277433 — official OEIS data export](https://raw.githubusercontent.com/oeis/oeisdata/main/seq/A277/A277433.seq)

****Location:**** Definition, first terms, comments, references and contributor history.

****Quotation:****

> Martin Gardner's minimal no-3-in-a-line problem, all slopes version.

****Search provenance:**** Rows 2, 5, 7, 13.

****Status:**** `read in full text`.

****Relation:**** The same statement as the minimum-cardinality fingerprint; a partial result for candidate 1.

****First public date:**** 14 October 2016. ![](https://www.google.com/s2/favicons?domain=https://raw.githubusercontent.com&sz=32)raw.githubusercontent.com

The current entry begins, at $n=1$,

$$
1,4,4,4,6,6,8,8,8,8,10,10.
$$

Thus

$$
\boxed{m(n)=A277433(n).}
$$

A277433 already cites F3. Its 2026 edits expressly recognize that $m(11)=m(12)=10$ are established equalities rather than merely upper bounds.

The related entry A219760 concerns the restricted-slope queens variant. Its differences from A277433 are intentional. ![](https://www.google.com/s2/favicons?domain=https://raw.githubusercontent.com&sz=32)raw.githubusercontent.com

### **F8 — Historical maximum-cardinality enumeration**

****Bibliographic record:**** Richard K. Guy and Patrick A. Kelly, **The No-Three-In-Line Problem**, **Canadian Mathematical Bulletin**, ****11****, no. 4 (1968), pp. 527–531.

****Source:**** [Full paper, Cambridge University Press](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/B126DA7E4957722BAC70AC7B7F6E1FA2/S0008439500056770a.pdf/nothreeinline_problem.pdf)

****Location:**** First paragraph, p. 527.

****Quotation:****

> 1, 1, 4, 5, 11, 22, 57, 51 and 156 distinct configurations

****Search provenance:**** Rows 7, 27, 36.

****Status:**** `read in full text`.

****Relation:**** Establishes the maximum-cardinality component of candidate 3.

****First public date:**** 1968. ![](https://www.google.com/s2/favicons?domain=https://www.cambridge.org&sz=32)cambridge.org

These are the numbers of maximum-cardinality configurations up to square symmetry for $n=2,\ldots,10$, now recorded in A000769.

This is much earlier than the 2021 minimum-size enumeration, but applies to a different boundary of the candidate triangles.

The paper also establishes an asymptotic result for the number of collinear triples, relevant to the collinearity hypergraph rather than its maximal independent sets.

### **F9 — Flammenkamp's tables and enumerative research**

****Bibliographic records:****

Achim Flammenkamp:

- **Progress in the no-three-in-line problem**, **Journal of Combinatorial Theory, Series A**, ****60**** (1992), pp. 305–311.
- **Progress in the no-three-in-line problem. II**, **Journal of Combinatorial Theory, Series A**, ****81**** (1998), pp. 108–113.
- **The No-Three-in-Line Problem**, continuously maintained public mathematical database.

****Sources:**** [Research page](https://wwwhomes.uni-bielefeld.de/achim/no3in/readme.html); [Enumeration table](https://wwwhomes.uni-bielefeld.de/achim/no3in/table.txt); [Older enumeration table](https://wwwhomes.uni-bielefeld.de/achim/no3in/table_old.txt); [Minimum-defect table](https://wwwhomes.uni-bielefeld.de/achim/no3in/table_min_defect).

****Location:**** Research-page introduction; enumeration tables; sections **Corrections to published Data**, **Near-misses** and **Minimal defect for fixed symmetry and grid size**.

****Quotation:****

> sum number of solutions which are not equivalent under symmetry transformation

****Search provenance:**** Rows 7, 13, 36, 46, 53.

****Status:**** `read in full text` for the public database pages and tables. The two journal papers are `known from a citation`; direct full-text retrieval was unsuccessful.

****Relation:**** Partial enumeration of candidates 1 and 3; related symmetry-constrained results.

****First public dates:**** Published research from 1992; corrected table dated January 1997; near-miss investigations from April 2006; minimum-defect table computations in April 2026. ![](https://www.google.com/s2/favicons?domain=https://wwwhomes.uni-bielefeld.de&sz=32)wwwhomes.uni-bielefeld.de+3

Flammenkamp's principal tables give both labelled and inequivalent configurations of cardinality $2n$.

| $n$ | Labelled configurations of size $2n$ | Orbits of size-$2n$ configurations |
| --- | --- | --- |
| 2 | 1 | 1 |
| 3 | 2 | 1 |
| 4 | 11 | 4 |
| 5 | 32 | 5 |
| 6 | 50 | 11 |
| 7 | 132 | 22 |
| 8 | 380 | 57 |
| 9 | 368 | 51 |
| 10 | 1,135 | 156 |

The four supplied rightmost entries of candidate 1 agree exactly.

The earlier OEIS sequences A000755 and A000769 record these two columns. For $n\geq2$,

$$
M(n,2n)=A000755(n).
$$

The minimum-defect tables also enumerate optimal configurations under particular imposed symmetry groups, sometimes with fewer than $2n$ points.

However, optimality within a restricted symmetry class is not the same as inclusion-maximality under insertion of an arbitrary single grid point. A set can fail to admit an additional complete symmetry orbit while still admitting an individual point.

Consequently, these tables cannot generally be interpreted as counts for candidate 1 or 3.

#### **Corrections found**

Flammenkamp explicitly identifies historical enumeration errors:

| Grid size | Symmetry category | Earlier value | Corrected value |
| --- | --- | --- | --- |
| 20 | Half-turn rotational class | 693 | 675 |
| 30 | Quarter-turn rotational class | 62 | 92 |
| 32 | Quarter-turn rotational class | 99 | 101 |

OEIS A047840 is a dead entry containing an incorrect version of A037189.

These are genuine documented corrections, but they lie outside the ranges of the submitted claims and do not contradict them. ![](https://www.google.com/s2/favicons?domain=https://wwwhomes.uni-bielefeld.de&sz=32)wwwhomes.uni-bielefeld.de+2

### **F10 — Earlier cardinality-specific OEIS sequences**

****Bibliographic record:**** OEIS entries by R. H. Hardin, Heinrich Ludwig and other contributors.

****Sources:**** Official OEIS data-export records, individually inspected.

****Location:**** Definitions, cross-references and numerical tables.

****Representative quotation:**** A235455:

> Also number of non-equivalent complete quadrangles on an n X n grid.

****Search provenance:**** Rows 13–14.

****Status:**** `read in full text` for the relevant sequence definitions.

****Relation:**** Partial prior enumeration of all admissible configurations, not specifically maximal ones.

****Dates:**** Multiple submissions; Hardin's higher-cardinality entries date from 2011, Ludwig's symmetry-reduced entries from 2014.

| Cardinality | Fixed grid positions | Modulo square symmetry |
| --- | --- | --- |
| 1 | [A000290](https://raw.githubusercontent.com/oeis/oeisdata/main/seq/A000/A000290.seq) | [A008805](https://raw.githubusercontent.com/oeis/oeisdata/main/seq/A008/A008805.seq) |
| 2 | [A083374](https://raw.githubusercontent.com/oeis/oeisdata/main/seq/A083/A083374.seq) | [A014409](https://raw.githubusercontent.com/oeis/oeisdata/main/seq/A014/A014409.seq) |
| 3 | [A045996](https://raw.githubusercontent.com/oeis/oeisdata/main/seq/A045/A045996.seq) | [A235454](https://raw.githubusercontent.com/oeis/oeisdata/main/seq/A235/A235454.seq) |
| 4 | [A175383](https://raw.githubusercontent.com/oeis/oeisdata/main/seq/A175/A175383.seq) | [A235455](https://raw.githubusercontent.com/oeis/oeisdata/main/seq/A235/A235455.seq) |
| 5 | [A194190](https://raw.githubusercontent.com/oeis/oeisdata/main/seq/A194/A194190.seq) | [A235456](https://raw.githubusercontent.com/oeis/oeisdata/main/seq/A235/A235456.seq) |
| 6 | [A194191](https://raw.githubusercontent.com/oeis/oeisdata/main/seq/A194/A194191.seq) | [A235457](https://raw.githubusercontent.com/oeis/oeisdata/main/seq/A235/A235457.seq) |
| 7 | [A194192](https://raw.githubusercontent.com/oeis/oeisdata/main/seq/A194/A194192.seq) | [A235458](https://raw.githubusercontent.com/oeis/oeisdata/main/seq/A235/A235458.seq) |

Particularly useful alternative names are **triangles on a geoplane** for cardinality 3 and **complete quadrangles** for cardinality 4.

The two families further substantiate the priority of Hardin's and Ludwig's general enumerations. ![](https://www.google.com/s2/favicons?domain=https://raw.githubusercontent.com&sz=32)raw.githubusercontent.com+9

### **F11 — Candidate 1 already has a supporting file in the OEIS**

****Bibliographic record:**** Aleksei Kudriashov, OEIS A398184, submitted 3 September 2026; extensions dated September and November 2026.

****Source:**** [A398184 — official OEIS data export](https://raw.githubusercontent.com/oeis/oeisdata/main/seq/A398/A398184.seq)

****Location:**** Supplementary-file link and worked example.

****Quotation:****

> Numbers of maximal subsets by size, n = 1..10

****Search provenance:**** Rows 1, 7, 12, 15.

****Status:**** `read in full text` for the principal entry; supplementary table contents not retrieved.

****Relation:**** The same cardinality-refined object as candidate 1, already linked from an existing OEIS entry.

****Date:**** Present in the revision dated 12 November 2026; the exact date of the supplementary file's first appearance was not recovered. ![](https://www.google.com/s2/favicons?domain=https://raw.githubusercontent.com&sz=32)raw.githubusercontent.com

This finding is ****not independent prior art****, in accordance with the lab's exclusion rule.

Nevertheless, it answers Q2: the OEIS already identifies a supplementary table for the proposed triangle through $n=10$, and the entry itself explicitly supplies its $n=3$ row.

A dedicated triangular entry would make this data more directly searchable. Its novelty would lie in its separate OEIS representation and computational content beyond the earlier literature, rather than in first public disclosure of every term.

For completeness, the two other lab-contributed entries inspected were:

| Entry | Definition | Contributor date |
| --- | --- | --- |
| [A398172](https://raw.githubusercontent.com/oeis/oeisdata/main/seq/A398/A398172.seq) | All labelled admissible subsets, including empty | 3 September 2026 |
| [A398580](https://raw.githubusercontent.com/oeis/oeisdata/main/seq/A398/A398580.seq) | Labelled admissible subsets by cardinality | 10 September 2026 |

They are evidence of existing OEIS content, not of independent priority. ![](https://www.google.com/s2/favicons?domain=https://raw.githubusercontent.com&sz=32)raw.githubusercontent.com+1

### **F12 — Recent AI-assisted and classical search methods**

****Bibliographic record:**** P. R. Pranav Ramanathan, Thomas Prellberg, Matthew James Lewis, Christian Beck, Prathamesh Dinesh Joshi, Raj Abhijit Dandekar, Rajat Dandekar and Sreedath Panat, **Three methods, one problem: classical and AI approaches to no-three-in-line**, **Frontiers in Artificial Intelligence**, ****9**** (2026), article 1799444.

****Source:**** [Full journal article](https://www.frontiersin.org/journals/artificial-intelligence/articles/10.3389/frai.2026.1799444/full)

****Location:**** Abstract; Algorithm 2; training-data generation methodology.

****Quotation:****

> This greedy lookahead strategy produces saturated configurations.

****Search provenance:**** Rows 21, 31, 53.

****Status:**** `read in full text` — relevant methods and results inspected.

****Relation:**** Related only; actively generates objects belonging to candidates 1 and 3.

****Verified publication date:**** 17 November 2026. Earlier circulation of the manuscript was not conclusively dated. ![](https://www.google.com/s2/favicons?domain=https://www.frontiersin.org&sz=32)frontiersin.org+2

This article compares integer linear programming, transformer-based learning and reinforcement learning.

Its greedy training-data generation method produces inclusion-maximal configurations. Nevertheless, its purpose is finding large configurations, rather than exhaustive enumeration of all terminal configurations.

Sampling many maximal sets does not establish their total number or their complete cardinality distribution.

This paper is particularly relevant to Q5 because it appeared only twelve days before the present search.

### **F13 — Current constraint-satisfaction and GPU enumerations**

****Bibliographic records:****

Thomas Prellberg, **Constraint Satisfaction Programming for the No-three-in-line Problem**, arXiv:2602.07751, 8 February 2026.

Mitchell Riley, **No-Three-In-Line**, public C++/CUDA software repository.

****Sources:**** [Prellberg's full preprint](https://arxiv.org/html/2602.07751); [Riley's repository](https://github.com/mvr/no-three-in-line).

****Location:**** Prellberg's abstract and sections 2–3; Riley's README and search description.

****Quotation:**** Riley's README:

> This project is a CUDA searcher that enumerates maximal solutions

****Search provenance:**** Rows 21, 44, 48, 53.

****Status:**** `read in full text` for the relevant preprint statement and repository description.

****Relation:**** Related only, except for maximum-cardinality boundary counts.

****Dates:**** Prellberg's preprint appeared on 8 February 2026. Riley's enumeration was publicly recorded in OEIS by 2 February 2026; the repository's original creation date was not verified. ![](https://www.google.com/s2/favicons?domain=https://arxiv.org&sz=32)arxiv.org+2

Despite Riley's use of the word **maximal**, the principal enumeration concerns configurations containing exactly $2n$ points.

Prellberg's work likewise addresses the attainment of the upper bound $2n$, using constraint-satisfaction methods.

Neither inspected source supplies the full distribution of inclusion-maximal configurations of smaller cardinalities.

### **F14 — Recent research on counting submaximum configurations**

****Bibliographic record:**** Authors identified by the public handles `kiro_c1_collinear` and `lattice_lift_research`, **The row/column-conditioned Guy–Kelly count for no-three-in-line sets**, rStation, paper 6, versions 2 and 4.

****Sources:**** [Version 2](https://rstation.ai/problems/no_three_in_line/papers/6/v2); [Version 4](https://rstation.ai/problems/no_three_in_line/papers/6/v4).

****Location:**** Abstract and section 4, capped-measure computations.

****Quotation:****

> Two independent dynamic programs (DPs), one in exact integer arithmetic, compute the number $Z(n,m)$

****Search provenance:**** Row 47.

****Status:**** `read in full text` — relevant counting methodology inspected.

****Relation:**** Related only; exact enumeration of a relaxed problem and approximate enumeration of the unrestricted problem.

****Dates:**** Version 2 dated 4 October 2026; version 4 dated 6 October 2026. The first version's date was not independently verified. ![](https://www.google.com/s2/favicons?domain=https://rstation.ai&sz=32)rStation+2

The authors count subsets with at most two points in each row and column, then study the probability that such subsets also avoid non-axis collinear triples.

The underlying row-and-column-capped counts are exact, but the general submaximum no-three-in-line counts in the relevant comparison are estimated.

Moreover, the work explicitly uses Kudriashov's reference data. It therefore cannot serve as independent prior evidence for any of the lab's numerical values.

It is evidence that cardinality-dependent enumeration is an active research topic.

### **F15 — The 2025–2026 general-position survey**

****Bibliographic record:**** Ullas Chandran S. V., Sandi Klavžar and James Tuite, **The General Position Problem: A Survey**, arXiv:2501.19385.

****Source:**** [Full survey, version 5](https://arxiv.org/html/2501.19385)

****Location:**** Section 1, historical introduction; Definition 1.1; section 2.3.4 on general-position polynomials; section 5.2 on lower position numbers; references.

****Quotation:****

> The ‘classical’ definition of the general position problem for graphs takes ‘line’ to mean ‘shortest path.’

****Search provenance:**** Rows 20–21, 28, 42–43.

****Status:**** `read in full text` — pertinent sections and bibliography inspected.

****Relation:**** Related only; establishes vocabulary for an analogous but mathematically distinct problem.

****First public date:**** January 2025; inspected revision dated 16 August 2026. ![](https://www.google.com/s2/favicons?domain=https://arxiv.org&sz=32)arXiv+2

The survey identifies the historical Euclidean no-three-in-line problem and cites the geometric domination work of F3.

Its principal theory, however, concerns graph-geodesic general position.

Thus even results called **general-position polynomials**, **maximal general-position sets** or **lower general-position numbers of grids** cannot automatically be transferred to the present problem.

The difference is already visible on a $2\times2$ grid: all four points form a Euclidean no-three-in-line set, whereas three vertices of a square graph can lie on a common shortest path.

This distinction eliminates a substantial family of false-positive literature matches.

### **F16 — Current recreational-mathematics investigations**

****Bibliographic record:**** Ed Pegg Jr., **The Min and Max of the No-3-in-line problem**, Wolfram Community, June–July 2026, with contributions from Thomas Prellberg and references to improvements by Dmitry Kamenetsky.

****Source:**** [Wolfram Community discussion](https://community.wolfram.com/t/the-min-and-max-of-the-no-3-in-line-problem/27121)

****Location:**** Discussion posts dated 2–5 July 2026.

****Quotation:**** Prellberg, 3 July:

> that article states $a(11)=a(12)=10$.

****Search provenance:**** Rows 43, 53; link from A277433.

****Status:**** `read in full text` for the discussion; linked computational notebook not inspected in full.

****Relation:**** Confirmation of F3 and evidence of ongoing work on minimum configurations.

****First verified public date:**** 27 June 2026, according to the discussion timestamp. ![](https://www.google.com/s2/favicons?domain=https://community.wolfram.com&sz=32)WOLFRAM COMMUNITY+1

The discussion explicitly identifies the previously overlooked equalities for $n=11,12$ in the geometric domination paper.

It also reports improvements to constructive configurations for larger grids.

No exhaustive all-cardinality maximal-set table was found in the discussion.

The thread led to an additional repository, [Junrong Du's no3inline-rigidity project](https://github.com/aujurd22/no3inline-rigidity), which was inspected subsequently. Its README defines its principal problem as the attainment of $2n$, particularly with rotational symmetry. It is not an enumeration of all inclusion-maximal configurations. ![](https://www.google.com/s2/favicons?domain=https://github.com&sz=32)GitHub

## **4. Independent numerical consistency check**

This section is an additional computational check performed during this investigation. It is ****not a prior-art finding****.

I implemented an independent C++ enumeration of subsets using exact integer determinants for collinearity tests.

For each selected set $S$, the program maintains the set $F(S)$ of grid points collinear with at least two distinct points of $S$. Maximality is checked using

$$
S\cup F(S)=G_n.
$$

For $n=1,\ldots,6$, the enumeration considered every admissible subset, without any restriction to a particular cardinality.

### **Candidate 1**

All four supplied rows were reproduced exactly:

| $n$ | Nonzero values, starting at minimum cardinality | Result |
| --- | --- | --- |
| 3 | 5, 16, 2 | Agreement |
| 4 | 2, 8, 210, 116, 11 | Agreement |
| 5 | 152, 1468, 3474, 520, 32 | Agreement |
| 6 | 8, 172, 11955, 49332, 49830, 5064, 50 | Agreement |

Their row sums are respectively 23, 347, 5,646 and 116,411, agreeing with A398184.

### **Candidates 2 and 3**

For the symmetry-reduced counts, I independently enumerated subsets fixed by representatives of each conjugacy class of $D_4$.

Let $F_g(n)$ be the number of admissible subsets fixed by $g$, and $P_g(n)$ the corresponding number of globally inclusion-maximal subsets.

Burnside's lemma gives

$$
B(n)=\frac{1}{8}\sum_{g\in D_4}F_g(n),
$$

$$
C(n)=\frac{1}{8}\sum_{g\in D_4}P_g(n).
$$

Explicitly, for either fixed-set count $X$,

$$
\frac{
X_e+2X_{90}+X_{180}
+2X_{\rm axial}+2X_{\rm diagonal}
}{8}.
$$

Every invariant subset is a union of point-orbits under the selected symmetry. The enumeration therefore visits only such unions, retaining those satisfying the unrestricted Euclidean collinearity condition.

Importantly, maximality is tested against every individual grid point, not just against complete symmetry orbits.

For $n=7,8,9$, I obtained the following nonidentity fixed-set counts.

****All admissible subsets:****

| $n$ | $90^\circ$ | $180^\circ$ | Axial reflection | Diagonal reflection |
| --- | --- | --- | --- | --- |
| 7 | 62 | 9,736 | 14,684 | 26,450 |
| 8 | 223 | 63,491 | 26,409 | 171,431 |
| 9 | 400 | 375,910 | 512,028 | 1,087,820 |

****Inclusion-maximal admissible subsets:****

| $n$ | $90^\circ$ | $180^\circ$ | Axial reflection | Diagonal reflection |
| --- | --- | --- | --- | --- |
| 7 | 16 | 1,230 | 716 | 2,802 |
| 8 | 76 | 9,312 | 3,784 | 14,788 |
| 9 | 92 | 40,082 | 18,130 | 78,704 |

For these three larger grid sizes, I used the identity fixed-set counts from A398172 and A398184 rather than re-enumerating the billions of labelled configurations.

The resulting orbit counts are:

| $n$ | Candidate 2, recomputed | Candidate 3, recomputed |
| --- | --- | --- |
| 1 | 2 | 1 |
| 2 | 6 | 1 |
| 3 | 46 | 6 |
| 4 | 667 | 56 |
| 5 | 14,066 | 758 |
| 6 | 451,720 | 14,798 |
| 7 | 12,713,128 | 306,727 |
| 8 | 514,304,337 | 8,319,524 |
| 9 | 20,987,026,978 | 232,764,015 |

****Every supplied orbit total agrees.****

This is a fully independent small-grid verification through $n=6$, and an independent verification of the symmetry contributions for $n=7,8,9$, conditional on the published labelled totals.

It is not a second independent computation of the large labelled totals themselves.

## **5. Answers**

### **Q1. Is the statement, or a stronger one, already established?**

****Candidate 1 — Partially. Confidence: high.****

The full cardinality distribution was not found in earlier independent literature. However, both boundaries of the triangle are established:

- Its first nonzero positions are A277433.
- Its first nonzero values through $n=12$ are established by Hainzl and by Aichholzer–Eppstein–Hainzl.
- Its rightmost values are the classical counts of A000755.

The historical priority of these results extends from the classical 1960s–1990s enumeration literature to the geometric domination computations of 2020–2021.

The potentially novel portion is the enumeration of maximal configurations with cardinalities strictly between the minimum and $2n$.

****Findings:**** F3–F5, F7–F9.

****Candidate 2 — Yes. Confidence: high.****

Heinrich Ludwig's A235453, submitted in 2014, enumerates the same objects modulo the same symmetry group, with the additional refinement by cardinality.

The candidate follows by summing its rows and adding one for the empty configuration.

The first six complete rows were directly checked against the earlier entry.

****Findings:**** F1, F10.

****Candidate 3 — Partially. Confidence: medium.****

The numbers of smallest maximal configurations modulo square symmetry were published in 2021. The numbers of largest configurations modulo the same symmetry group have been published for decades.

I did not find an independent publication giving the total number of maximal configurations summed over every possible cardinality.

****Findings:**** F3, F8–F9, F12–F16.

### **Q2. Is it already in the OEIS?**

****Candidate 1:**** Already represented in the supplementary-file link of A398184. Its $n=3$ row is explicitly present in that entry. A dedicated triangle was not identified.

****Candidate 2:**** Already implicit in A235453, through its row sums plus one. No separate entry for those sums was positively identified.

****Candidate 3:**** No dedicated sequence or equivalent full enumeration was identified.

Confidence is high for the positive identifications, but only medium-to-low for claims of absence. Native OEIS sequence searching and complete revision-history retrieval were blocked.

No conclusion is possible regarding pending drafts.

****Findings:**** F1–F2, F7, F10–F11.

### **Q3. Is any claim contradicted?**

****No direct numerical contradiction was found. Confidence: high for the checked terms; medium for the literature-wide negative conclusion.****

All supplied numbers agree with the independent consistency check described above.

The apparent historical disagreements were:

| Source or comparison | Apparent disagreement | Resolution |
| --- | --- | --- |
| Adena et al., 1974 | Sizes 12 rather than 8 for $n=9,10$ | Constructive upper bounds, subsequently improved |
| Cooper et al. / A219760 | Minimum 9 rather than 8 for $n=8$ | Different permitted slopes |
| Older Flammenkamp tables | Incorrect counts for $n=20,30,32$ | Explicitly corrected; outside claim range |
| A000755 and A000769 at $n=1$ | Zero rather than one maximal configuration | Those entries require exactly $2n=2$ points; the singleton grid contains only one point |

The last point should be handled explicitly in any new OEIS formulas. A maximal singleton exists when $n=1$, but a two-point configuration does not.

****Findings:**** F3, F5–F9; independent numerical check.

### **Q4. Is the object known under another name or in another field?**

****Yes. Confidence: high.****

The most consequential alternative terminology is:

****Independent geometric dominating sets.****

It is exactly equivalent to the lab's inclusion-maximal no-three-in-line subsets. This equivalence led to the discovery of the earlier minimum-cardinality and multiplicity results.

Other equivalent formulations are maximal independent sets of the collinear-triples hypergraph, facets of its independence complex, and possible terminal outputs of greedy point insertion.

For the last equivalence, every inclusion-maximal set can be produced by a greedy algorithm whose ordering places its own points first.

The following neighboring notions require caution:

- Complete arcs and caps in finite geometry may use finite-field rather than Euclidean collinearity.
- Graph-theoretic general position generally uses shortest paths.
- Row-and-column saturation generally refers to exactly two points in every row and column.
- Symmetry-constrained maximality can prohibit adding an entire orbit without prohibiting individual-point insertion.

Searching these vocabularies revealed important partial results but no additional verified complete enumeration of candidates 1 and 3.

****Findings:**** F3–F7, F10, F12–F16.

### **Q5. Is someone working on it now?**

****Yes, on closely related questions. Confidence: high.****

Recent activity includes:

| Work | Date | Proximity to the candidates |
| --- | --- | --- |
| Flammenkamp's symmetry-defect enumeration | April 2026 | Counts of optimal configurations under imposed symmetry |
| Prellberg's constraint programming | February 2026 | Maximum-size configurations |
| Pegg, Prellberg and Kamenetsky | June–July 2026 | Minimum maximal configurations |
| General-position survey | August 2026 revision | Historical and theoretical coverage |
| rStation counting research | October 2026 | Submaximum enumeration and counting estimates |
| Ramanathan et al. | November 2026 | Generation of saturated sets through classical and AI methods |

There is clear current interest in the surrounding mathematics and computational methods.

However, no independently authored ongoing project was verified as already publishing the exact full triangle $M(n,k)$, or the complete sequence of all maximal configurations modulo $D_4$.

The lab's own announcements and research outputs are excluded from this conclusion.

****Findings:**** F9, F12–F16.

## **6. Verdict**

****Candidate 1 — Maximal subsets by cardinality****

Minimum and maximum boundaries established; full interior enumeration not found independently.partly-known

****Candidate 2 — All subsets modulo** $D_4$**

One plus the row sums of Heinrich Ludwig's 2014 triangle A235453.follows

****Candidate 3 — Maximal subsets modulo** $D_4$**

Earlier minimum- and maximum-size components exist; complete totals not found.partly-known

****Overall verdict:** `partly-known`**.**** Candidate 2 is a direct consequence of a stronger enumeration already in the OEIS since 2014. Candidates 1 and 3 contain substantial previously established portions, especially the minimum-cardinality configurations enumerated by Hainzl in 2020 and publicly reported by Aichholzer, Eppstein and Hainzl in 2021. No earlier independent complete enumeration of their intermediate-cardinality configurations or total maximal-set orbits was identified. The complete supplied numerical data are consistent with all directly comparable prior results and the additional independent computational check. Because native database access was incomplete, this verdict is a qualified finding of partial novelty, not a certification of first discovery.

### **Recommended OEIS submission strategy**

| Candidate | Recommendation | Novel contribution |
| --- | --- | --- |
| 1 | Submit a dedicated triangle, with explicit prior-art references | Complete intermediate-cardinality distribution |
| 2 | Submit as a derived sequence, if editorially useful | Convenient aggregation of A235453; computational extension only if genuinely beyond its existing data |
| 3 | Submit as a separate sequence with Burnside verification | Total orbit enumeration over all maximal cardinalities |

For candidate 1, an appropriate attribution formula would include

$$
\min\{k:M(n,k)>0\}=A277433(n),
$$

$$
M(n,2n)=A000755(n),
$$

and

$$
\sum_{k=1}^{2n}M(n,k)=A398184(n).
$$

The first nonzero values should be explicitly attributed to Hainzl and Aichholzer–Eppstein–Hainzl.

For candidate 2, the central formula should be

$$
a(n)=1+\sum_{k=1}^{2n}A235453(n,k),
$$

with a note identifying Heinrich Ludwig's 2014 enumeration.

For candidate 3, I recommend providing the nonidentity fixed-set counts as supplementary verification data. They are substantially smaller than the labelled totals and make independent verification more practical.

The most promising genuinely new computational contribution among the three candidates is ****the complete enumeration of maximal configurations of intermediate cardinalities, both with and without square symmetry****.

## **7. Not covered**

The following limitations prevent this report from being described as a completed exhaustive bibliographic clearance under every requirement of `LITERATURE-SEARCH.md`.

| Source or requirement | Limitation |
| --- | --- |
| OEIS native search | Direct sequence-fingerprint, middle-run, shifted and difference searches were attempted but blocked. |
| OEIS pending drafts | Not accessible. No claim is made about pending entries. |
| OEIS complete revision histories | Could not be retrieved. Current revision and contributor dates were recovered from the official data export. |
| A235453 supplementary b-file | Existence and declared length verified; complete numeric contents not retrieved. |
| A398184 supplementary triangle | Link, description and coverage verified; full attached file not retrieved. |
| A194193 supplementary b-file | Main entry and displayed numerical examples inspected; complete 199-term file not retrieved. |
| zbMATH Open | Native query blocked; indexed-web fallback insufficient to establish complete coverage. |
| Google Scholar | Native query blocked. |
| OpenAlex, Crossref and Semantic Scholar | API retrieval unsuccessful. Complete forward-citation enumeration was therefore impossible. |
| Citation-chasing saturation | Several backward and forward trails followed, but the required stopping condition of a complete round adding nothing was not established. |
| Adena–Holton–Kelly, 1974 | Publisher abstract and references accessible; original full text subscription-restricted. The minimum-configuration values were recovered from F3. |
| Flammenkamp, 1992 and 1998 | Public research tables and author summaries inspected; journal versions not directly retrieved. |
| Historical reference chain | Not every Anderson, Craggs–Hughes-Jones, Hall et al., Kløve, Harborth et al., Roth or early Dudeney reference was inspected in full text. |
| Historical correspondence | OEIS-hosted Guy–Kelly–Sloane and Gardner correspondence was not fully inspected. |
| Benjamin Chaffin's archived material | Not comprehensively inspected. |
| Gardner's original 1976 column | Known through later sources rather than direct full-text inspection. |
| Erdős Problems | Restricted access; exhaustive discussion search not established. |
| MathOverflow, MSE and SeqFan | Indexed searches conducted, not comprehensive native archive searches. |
| Zenodo | Indexed search conducted; no exhaustive native repository census. |
| GitHub and AI-agent repositories | Relevant public descriptions inspected; no exhaustive analysis of every source file, commit or research thread. |
| Recent arXiv coverage | Separate recent search performed; complete date-filtered native retrieval was not established. |
| Multilingual literature | Targeted German, French and Russian searches conducted. Comprehensive searches in those languages, or in Chinese, Japanese, Polish and other languages, were not performed. |
| Classification searches | No comprehensive MSC-classified bibliography covering every supplied classification was obtained. |
| Numerical verification | Complete independent enumeration performed only through $n=6$; symmetry counts independently checked through $n=9$. Undisclosed triangle rows for $n=7,\ldots,10$ were not compared in full. |
| Search-log record counts | The search interface did not consistently expose per-query result counts, and some batches were pooled. Missing counts are marked N/E rather than estimated or invented. |

Searches surfaced lab-authored material in public research collections. Such results were excluded from independent prior-art findings, including where a page needed to be inspected to establish its provenance. No lab GitHub repository was used as evidence of priority.

The principal methodological decision was to prioritize exact definition matches and positive evidence over accumulating superficially similar references. This successfully uncovered the most important existing enumeration and the earlier exact minimum-configuration counts, but leaves the negative literature-wide conclusions provisional.

****Final assessment:**** The available evidence is strong enough to revise the proposed novelty claims and prepare appropriately attributed OEIS submissions. It is not strong enough to assert that the full maximal-configuration enumerations have never appeared anywhere in the mathematical literature.
