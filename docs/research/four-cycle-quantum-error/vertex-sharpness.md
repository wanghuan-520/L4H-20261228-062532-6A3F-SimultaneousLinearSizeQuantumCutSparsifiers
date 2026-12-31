# Sharpness of Li’s vertex coefficient

Fix an integer $p\ge 2$. Take disjoint blocks $A,B$ of size $p$ and anchor $k$. On each block use the unit alternating tensor

$$
\omega_p=(p!)^{-1/2}\sum_{\sigma\in S_p}\operatorname{sgn}(\sigma)
|\sigma(1),\ldots,\sigma(p)\rangle.
$$

Set $\psi=\omega_p\otimes\omega_p\otimes |0\rangle_k$ and set $c_i=1,-1,0$ on $A,B,\{k\}$, respectively. These coefficients sum to zero. For Li’s $d_{ij}=\langle\psi,(I-P_{ij})\psi\rangle$, a swap within a block acts by $-1$, so $d_{ij}=2$ there. Swapping unequal labels between the two blocks takes the configuration outside the support, since its two blocks must each be permutations of all labels. The equal-label configurations are fixed and comprise a fraction $1/p$ of the support. For a swap between a block and the anchor, exactly the configurations in which the block site has label $0$ are fixed, also a fraction $1/p$. Thus the cross-block and anchor energies both equal $1-1/p$.

Li’s left side is the **ordered** sum $L=\sum_{i,j}c_i c_jd_{ij}$. The two blocks contribute $2p(p-1)$ ordered internal pairs with product $+1$, and there are $2p^2$ ordered crossing pairs with product $-1$. Terms involving the anchor vanish on the left. The anchor sum is $R=\sum_i c_i^2d_{ik}$. Therefore

$$
L=4p(p-1)-2p^2(1-1/p)=2p(p-1),\qquad
R=2p(1-1/p)=2(p-1).
$$

The ordered inequality $L\le pR$ is attained. With the unordered convention $L_{<}=\sum_{i<j}c_ic_jd_{ij}$, the anchor sum is the same and the sharp factor in $L_{<}\le (p/2)R$ is $p/2$. Li’s printed five-qubit example uses integer amplitudes with squared norm 4, giving $L=16$ and $R=8$. [Li §11, proposition inequality](https://github.com/yifen9/math/blob/96147700ab4528aaca1ee9737a04e8fbc37712dfe9cf9927681adfbc02886ed9/papers/P0039/sections/vertex.tex#L18-L32) · [Li §11, qubit sharpness example](https://github.com/yifen9/math/blob/96147700ab4528aaca1ee9737a04e8fbc37712dfe9cf9927681adfbc02886ed9/papers/P0039/sections/vertex.tex#L119-L149)

| $p$ | Squared norm with integer amplitudes | Unit $L$ | Unit $L_{<}$ | Unit $R$ | Integer-amplitude $L$ | Integer-amplitude $L_{<}$ | Integer-amplitude $R$ |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 2 | 4 | 4 | 2 | 2 | 16 | 8 | 8 |
| 3 | 36 | 12 | 6 | 4 | 432 | 216 | 144 |
| 4 | 576 | 24 | 12 | 6 | 13824 | 6912 | 3456 |

Run `python3 sharp-vertex-replay.py` to evaluate every transposition against the explicit signed amplitudes and verify the counts with standard-library exact arithmetic. [Replay](sharp-vertex-replay.py)

## Prior work

Koide’s December 21, 2026 Figshare v1 contains both ingredients. Lemma “Single anchor” (pinned TeX lines 419–475) gives $4\Phi(cc^\mathsf{T})=2\|X\|^2+F-2pR$, where $\Phi(cc^\mathsf{T})=-L/2$ and the first two terms are nonnegative. This is the same general-dimensional upper bound. The paragraph after Proposition “Rank-one difference” (TeX lines 1498–1507) explicitly uses the two alternating blocks, coefficient signs $\pm1$, and crossing swap expectation $1/p$, in an unanchored comparison between the within-part and crossing energies with ratio 2. Li’s §11 supplies the pure anchor and the sharp specialization for $p=2$. The extension here applies that anchor to Koide’s alternating blocks for any $p$, yielding equality for the vertex ratio itself. [Koide Figshare v1](https://doi.org/10.6084/m9.figshare.35451928.v1) · [Pinned Koide TeX](https://ndownloader.figshare.com/files/72867994)

I found no explicit general-$p$ anchored equality statement in those sources, the inspected Basu et al. arXiv sources, or targeted OpenAlex and GitHub issue searches. Koide’s upper bound and alternating-block construction substantially overlap with the result, so the priority claim is limited to recording their anchored general-$p$ equality, subject to the scope of that search. [Quantum Cut Sparsifiers](https://arxiv.org/abs/2606.09728v2) · [Many Hamiltonians Are Sparsifiable](https://arxiv.org/abs/2605.02211v1)
