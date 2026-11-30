// The guide's own count, literally from the definition (1 Dec 2026). Shares no code with programs/line_rows.c
// or verification/determinant_check.c.
//
// M(n,k) = number of subsets S of the n x n grid with k points such that no three distinct points of S are
// collinear and every grid point outside S is collinear with two points of S.
// The program visits every subset without three collinear points once (cells in increasing order; a cell is
// added only after the determinant test against every pair of chosen points) and tests maximality at every
// set by the definition: every cell outside the set is tried against every pair of chosen points.
// No bit masks of lines, no symmetry, no shortcuts. Practical for n <= 6.
// usage: guide_literal N      prints M(N,1..2N) and the number of sets without three collinear points
#include <cstdio>
#include <cstdlib>
#include <vector>
using namespace std;
static int n, N;
static vector<int> ch;
static unsigned long long maxi[64], allsets = 0;
static inline bool collinear(int a, int b, int c) {
    long long ax = a % n, ay = a / n, bx = b % n, by = b / n, cx = c % n, cy = c / n;
    return (bx - ax) * (cy - ay) == (by - ay) * (cx - ax);
}
static bool addable(int c) {                       // c is not chosen
    for (size_t i = 0; i < ch.size(); i++) for (size_t j = i + 1; j < ch.size(); j++) if (collinear(ch[i], ch[j], c)) return false;
    return true;
}
static void rec(int start) {
    allsets++;
    {   // maximality by the definition
        vector<char> in(N, 0); for (int p : ch) in[p] = 1;
        bool maximal = true;
        for (int c = 0; c < N && maximal; c++) if (!in[c] && addable(c)) maximal = false;
        if (maximal) maxi[ch.size()]++;
    }
    for (int c = start; c < N; c++) if (addable(c)) { ch.push_back(c); rec(c + 1); ch.pop_back(); }
}
int main(int argc, char** argv) {
    n = argc > 1 ? atoi(argv[1]) : 3; N = n * n;
    rec(0);
    printf("n=%d sets without three collinear points (the empty set included): %llu; maximal by size k=1..%d:", n, allsets, 2 * n);
    for (int k = 1; k <= 2 * n; k++) printf(" %llu", maxi[k]);
    printf("\n");
    return 0;
}
