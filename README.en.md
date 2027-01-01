# Rainbow quota exponents for connected graphs of degeneracy two

[Chinese paper](PAPER.md) · [Theorem map](CLAIMS.md) · [Prior work](PRIORITY.md) · [Lean transcript](verification/check.txt)

Paths with attached triangle chains supply every even denominator from six onward in the exponent $1+1/d$. Combined with the previously known cases, the construction covers all integer denominators of at least four.

For every integer $d\ge4$ there is a **fixed connected graph of degeneracy exactly two** whose rainbow quota threshold has order $k^{1+1/d}$. The thresholds for larger denominators are asymptotically smaller, with ratio tending to zero. See [fixed](Rainbow/Spectrum96.lean#L106) and [separation](Rainbow/Spectrum96.lean#L128).

We use [Wu and Yan, Definition 1.3 and Question 1.5](https://arxiv.org/pdf/2309.05606v1#page=2). Fix $H$ first. The threshold is the least $N$ such that for every $n\ge N$ and every ordered vector of $k$ nonnegative integers totalling $\binom n2$, some edge colouring of $K_n$ has exactly the prescribed class sizes and avoids a rainbow copy of $H$. A copy may have extra host edges. All target edges must differ in colour globally.

## The missing even denominators

Let $r=\lfloor(d-1)/2\rfloor$. Use a path on three vertices for even $d$ and a path on two vertices for odd $d$. Attach two loose chains of $r$ triangles at each vertex, each by one endpoint, keeping the path edges. The example at $d=6$ has [27 vertices](Rainbow/Spectrum96.lean#L56) and [exponent 7/6](Rainbow/Spectrum96.lean#L121).

![The 27-vertex graph with two bridges forced to share a colour after the first pruning round](witness.svg)

More generally fix a nonempty simple base graph. Give each vertex at least two arms of length $r$, plus any number of shorter arms. For $r\ge2$ the [classification](Rainbow/Laws96.lean#L120) is as follows.

| Base | Order |
|---|---|
| Contains a nonempty subgraph of minimum degree at least two | $k$ |
| At most one edge | $k^{1+1/(2r+1)}$ |
| Forest with at least two edges | $k^{1+1/(2r+2)}$ |

The forest case with at least two edges holds even for $r=1$. It suffices to attach the two full arms at each end of two distinct base edges. Other vertices may have shorter arms or none. See [unequal](Rainbow/Certificate96.lean). A [finite sufficient certificate](Rainbow/Certificate96.lean) also handles subgraphs of these decorated forests.

The upper construction pays for a whole monochromatic square. Prune using only edges in triangles, then count **all** edges induced by the final vertices. The lower construction forces more than any prescribed constant times the square root of the colour class cap in robust roots. Embed the base forest first and protect all its colours and vertices while growing the arms.

[Odd denominators from five onwards](https://github.com/QingCaiA/rainbow-triangle-ranks/tree/ba405479f99763a5127a010591df27fe6e59de1a) and [denominator four](https://github.com/QingCaiA/rainbow-cone-trees/tree/5447fd8bfdf435a73db15936f04dc81cf409de5e) were known in this series. The new scales here are the even denominators starting at six. The general rational spectrum and the complete classification of graphs of degeneracy two remain open.

## Verification

Use Python 3.12, Git, Lean 4.19.0 and [the locked Lake packages](lake-manifest.json). Run from the repository root with a matching package directory containing built dependencies.

~~~sh
python verify.py --packages /path/to/packages
python examples.py --check
python examples.py --denominator 6
~~~

Alternatively obtain dependencies with `lake exe cache get` and run `python verify.py`. Add `--record` to replace the log after a successful run. All 144 project modules compile serially into a fresh directory. The [audit](Audit.lean) lists 627 named results and checks transitive axioms across all 2,805 distinct declarations. Only propext, Quot.sound and Classical.choice occur. The [kernel replay](Replay.lean) checks all project declarations against external imports alone, including 2,246 theorem declarations. Three repeated generated theorems were identical in statement and proof. The pinned compiler and prebuilt external dependencies are trusted. Finite diagnostics are separate.

QingCaiA, 13 December 2026. OpenAI Codex contributed to research, proofs, formalization, verification and writing. Code under MIT, text and illustration under CC BY 4.0. [Credits and licenses](NOTICE.md). No independent peer review, global priority claim or first-formalization claim.
