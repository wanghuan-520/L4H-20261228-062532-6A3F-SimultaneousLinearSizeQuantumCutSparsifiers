# A four-cycle support with a square-root gap in quantum cut error

Write $L_w$ for the ordinary weighted graph Laplacian and $H_w=\sum_{i<j}w_{ij}(I-P_{ij})$. For $\delta>0$, take a complete four-vertex graph with weight $2$ on edges $12,34$ and $\delta$ on edges $13,14,23,24$. Restrict the output support to $S=\{12,34,14,23\}$. The optimal classical relative error is $\delta/(2+2\delta)$. The optimal quantum relative error, both for qubits and simultaneously for all local dimensions, is $\sqrt{\delta/(4+2\delta)}$. These errors have orders $\delta$ and $\sqrt\delta$, respectively. The Lean4Human question seeks existence over a freely chosen support.

## Classical comparison

Set $c=(1,-1,1,-1)^{\mathsf T}$, with $g_{ij}=-c_ic_j$ for $i\ne j$ and $g_{ii}=0$. Then $L_g=cc^{\mathsf T}$, and
$$
x^{\mathsf T}L_gx=((x_1-x_2)+(x_3-x_4))^2
 \le 2(x_1-x_2)^2+2(x_3-x_4)^2\le x^{\mathsf T}L_wx.
$$
The weights $u=w+\delta g$ are $2+\delta$ on $12,34$, $2\delta$ on $14,23$, and zero on $13,24$. Thus $L_w\preceq L_u\preceq(1+\delta)L_w$. For any output $v$ supported on $S$ with classical tolerance $\varepsilon$, the two-sided comparison gives
$$
\delta=|(L_v-L_w)_{13}|\le\varepsilon\sqrt{(L_w)_{11}(L_w)_{33}}=\varepsilon(2+2\delta).
$$
Indeed, on the range of $L_w$ one can write $L_v-L_w=L_w^{1/2}TL_w^{1/2}$ with $\|T\|\le\varepsilon$, and both sides vanish on the kernel.

## Quantum lower bound

Let $e_{ij}$ denote the computational basis vector with exactly two ones at $i,j$. Set
$$
\psi_0=e_{12},\qquad\psi_1=(e_{23}-e_{13}-e_{24}+e_{14})/2,\qquad
\psi_\pm=\psi_0\pm t\psi_1,\quad t=\sqrt\delta.
$$
Swapping either matched pair fixes $\psi_0$ and negates $\psi_1$, so its swap energy on $\psi_\pm$ is $2t^2$. On each cross edge the diagonal energies on $\psi_0,\psi_1$ are $1,1/2$. For example $P_{13}e_{12}=e_{23}$, and $P_{13}$ fixes $e_{13},e_{24}$ while sending the other two basis terms of $\psi_1$ to $e_{12},e_{34}$. The mixed matrix elements of $I-P_{ij}$ between $\psi_0,\psi_1$ are $-1/2$ for $13,24$ and $+1/2$ for $14,23$, by conjugating $P_{13}$ by $P_{12},P_{34}$. Thus
$$
Q_w(\psi_\pm)=8t^2+\delta(4+2t^2)=12\delta+2\delta^2.
$$
For any nonnegative $v$ on $S$ put $T=v_{14}+v_{23}$. Testing the lower comparison on $\psi_0$ gives $T\ge4\delta(1-\varepsilon)$. Testing both $\psi_\pm$ gives
$$
2tT=Q_v(\psi_+)-Q_v(\psi_-)\le2\varepsilon(12\delta+2\delta^2).
$$
Solving yields $\varepsilon\ge2t/(6+\delta+2t)$. Qubits embed in all local dimensions at least two.

The calculation also rules out a constant-factor linear transfer with equal supports. Increase the four cross weights of $w$ to $2\delta$ and retain $u=w+\delta g$. All six output weights are positive and $L_w\preceq L_u\preceq(1+\delta)L_w$. The relative energy increase on $\psi_+$ is
$$
\frac{\delta(4t+4t^2)}{16\delta+4\delta^2}
 =\frac{t(1+t)}{4+t^2}\ge t/4\qquad(0<t\le1).
$$

A degree-preserving variant changes only the cross-edge weights, increasing $14,23$ and decreasing $13,24$ by $\delta$ from the cross weights $2\delta$. All four vertex degrees and the full support are preserved. The signed Laplacian of the change is zero on vectors constant on each matched pair, and on the orthonormal basis $(e_1-e_2)/\sqrt2,(e_3-e_4)/\sqrt2$ it has zero diagonal and off-diagonal $2\delta$. The base matching operator equals $4I$ there. Consequently the two-sided classical error is at most $\delta/2$. On $\psi_+$ the change is $4\delta t$ and its ratio to the base energy is $t/(4+\delta)$.

## Quantum upper bound for the four-cycle support

In any unitary representation of $S_4$, write $A_e=I-P_e$ and
$$
M=A_{12}+A_{34},\quad C=A_{13}+A_{14}+A_{23}+A_{24},\quad
R=A_{14}+A_{23}-A_{13}-A_{24}.
$$
These give $H_w=2M+\delta C$ and $H_u-H_w=\delta(M+R)$. For a state $\psi$ choose a matched pair $e$ such that $\langle A_e\rangle\le\langle M\rangle/2$, where the expectation is in $\psi$. Its swap $P_e$ commutes with $C$ and anticommutes with $R$, so decompose $\psi=x+y$ into its positive and negative eigenspaces. Then
$$
|\langle\psi,R\psi\rangle|\le2|\langle x,Ry\rangle|
 \le2\sqrt{\langle x,Cx\rangle\langle y,Cy\rangle}.
$$
The last inequality follows by Cauchy–Schwarz for each positive $A_{ij}$, followed by scalar Cauchy–Schwarz for the four terms. Since $C\preceq8I$ and $2\|y\|^2=\langle A_e\rangle$, we have $\langle y,Cy\rangle\le2\langle M\rangle$. Also $\langle x,Cx\rangle\le\langle C\rangle$ by commutation. Hence
$$
\delta|\langle R\rangle|\le 2\sqrt2\,\delta\sqrt{\langle M\rangle\langle C\rangle}
 \le\sqrt\delta\,(2\langle M\rangle+\delta\langle C\rangle).
$$
The additional term $\delta\langle M\rangle$ is at most $(\delta/2)\langle H_w\rangle$.

The two-singlet state, up to overall sign, occurs in Li's matching-versus-bipartite example and in the Lean4Human four-edge calculation. Here its mixed matrix elements with the basis state produce the square-root lower bound. The previously checked Lean4Human example removes the within-part edges from a uniform cross-weight graph. The support here keeps the strong matching and deletes a weak matching. [Li, §1 and §15 Question (2)](https://github.com/yifen9/math/blob/96147700ab4528aaca1ee9737a04e8fbc37712dfe9cf9927681adfbc02886ed9/papers/P0039/paper.tex) · [Lean4Human issue #3](https://github.com/lean4human/L4H-20261228-062532-6A3F-SimultaneousLinearSizeQuantumCutSparsifiers/issues/3)

## Exact optima

For $\delta>0$, the optimal tolerances are
$$
\varepsilon_{\rm cl}=\frac{\delta}{2+2\delta},\qquad
\varepsilon_{\rm q}=\sqrt{\frac{\delta}{4+2\delta}}.
$$
The second formula applies to qubits and to the simultaneous comparison. To obtain optima it suffices to consider weights $a$ on $12,34$ and $b$ on $14,23$. Average over the identity and the three double transpositions: they preserve $w,S$, exchange the two edges of each matching transitively, and preserve both Loewner comparisons under averaging.

**Classical optimum.** In the three nonconstant simultaneous eigendirections of the three matching Laplacians, the half-eigenvalues of $L_v$ are $b,a,a+b$; those of $L_w$ are $2\delta,2+\delta,2+\delta$. The first two lower comparisons and the third upper comparison force $(1-\varepsilon)(2+3\delta)\le(1+\varepsilon)(2+\delta)$. At $\varepsilon=\varepsilon_{\rm cl}$, choose $(a,b)=(1-\varepsilon)(2+\delta,2\delta)$. The first two bounds are then tight on the lower side and the third on the upper side.

**Two-dimensional quantum block.** The action on the three perfect matchings, restricted to its sum-zero subspace, is the two-dimensional standard representation of the quotient $S_3$. It embeds in qubits by mapping a matching $\{ij,kl\}$ to $(e_{ij}+e_{kl})/\sqrt2$. In the basis where $P_{12}$ is diagonal, the operator for matching $12,34$ is $\operatorname{diag}(0,4)$. The operator for $14,23$ has diagonal $3,1$ and off-diagonal $\sqrt3$ after a basis sign choice. The two coordinates can be obtained by taking the vectors $(-2,1,1)/\sqrt6$ and $(0,1,-1)/\sqrt2$ in the matching permutation basis, ordering $12,34$ first and choosing the second basis vector's sign. The sum of the three matching operators is $6I$. Thus $H_w=\operatorname{diag}(6\delta,8+2\delta)$, and the normalized error $H_w^{-1/2}(H_v-H_w)H_w^{-1/2}$ is
$$
\begin{pmatrix}
x&r(1+x)\\
r(1+x)&y
\end{pmatrix},
\quad x=\frac{b}{2\delta}-1,\quad y=\frac{4a+b}{8+2\delta}-1,\quad
r=\sqrt{\frac{\delta}{4+\delta}}.
$$
The operator norm is at least its first column norm, $\sqrt{x^2+r^2(1+x)^2}$, whose minimum over real $x$ is $r/\sqrt{1+r^2}=\varepsilon_{\rm q}$. Take $a=2+\delta/2$, $b=\delta(4+\delta)/(2+\delta)$. These choices give $x=-r^2/(1+r^2)$ and $y=-x$, making both eigenvalues have absolute value $\varepsilon_{\rm q}$.

**Other quantum blocks.** The two-dimensional representation, the three-dimensional standard representation on the sum-zero subspace of the four-vertex permutation representation, its sign twist, the sign representation and the trivial representation are irreducible and pairwise inequivalent. The only pair of equal dimensions besides the one-dimensional pair is distinguished by the transposition traces $+1,-1$. The sum of squared dimensions is $24=|S_4|$, so the list exhausts the irreducibles. For the weights just chosen the standard block has signed relative errors
$$
-\frac{\delta}{4+2\delta},\quad -\frac{\delta}{4+2\delta},\quad
\frac{\delta(6+\delta)}{2(2+\delta)^2}.
$$
The first two magnitudes equal $\varepsilon_{\rm q}^2$. For the third, the comparison of squares reduces to $\delta^3-12\delta+16=(\delta-2)^2(\delta+4)\ge0$.

For any weights $z$, the signed standard block is $2(\sum_e z_e)I-L_z$ on the standard subspace. It gives relative errors
$$
\frac{\delta}{(2+\delta)^2},\quad
\frac{\delta(6-\delta)}{(2+\delta)(4+6\delta)},\quad
-\frac{\delta}{4+2\delta}.
$$
The first and third magnitudes are at most $\varepsilon_{\rm q}^2$. The middle magnitude is at most $3\delta/(4+6\delta)\le\varepsilon_{\rm q}$, as is seen by squaring. The sign block gives the error $\delta(2-\delta)/[4(2+\delta)(1+\delta)]$, with magnitude at most $\varepsilon_{\rm q}^2$; the trivial block has zero energy. This proves attainment in every unitary representation, including every tensor local dimension.

## Reproduction and scope

[The exact Python replay](four-cycle-replay.py) checks the ordinary Laplacian, the two-excitation qubit block, and the regular representation of the four-vertex permutation group for five rational values of the parameter. [CycleSupport.lean](CycleSupport.lean) uses the repository's frozen energy, verifies all six edge polynomials and proves the lower bound $2\sqrt\delta/9$ for every $0<\delta\le1$. Both this module and the companion [VertexFactor.lean](VertexFactor.lean) passed a clean Lean 4.35.0 build and independent kernel replay. The exact optimization over the irreducible blocks is the written argument above.

[The companion calculation](vertex-sharpness.md) adds a pure-state anchor to Koide's two alternating blocks and gives equality in Li's vertex inequality for every local dimension. It includes a separate [exact state replay](sharp-vertex-replay.py).

To reproduce the Lean checks from the repository root, first prepare its Mathlib environment. Use that environment's Lean toolchain and run these commands with its Lake environment active.

~~~sh
output=$(mktemp -d)
files=docs/research/four-cycle-quantum-error
lean --trust=0 -j 1 -DwarningAsError=true -o "$output/Target.olean" lean/targets/proposition/Target.lean
export LEAN_PATH="$output:$LEAN_PATH"
lean --trust=0 -j 1 -DwarningAsError=true -o "$output/CycleSupport.olean" "$files/CycleSupport.lean"
lean --trust=0 -j 1 -DwarningAsError=true -o "$output/VertexFactor.olean" "$files/VertexFactor.lean"
(cd "$output" && leanchecker -v CycleSupport && leanchecker -v VertexFactor)
~~~

The original explanatory text is licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Code follows the topic repository's Apache-2.0 license. The research and verification used OpenAI Codex, GPT-6, through the Lean4Human workflow.
