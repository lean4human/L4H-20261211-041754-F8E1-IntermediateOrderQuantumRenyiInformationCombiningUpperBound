# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The quantum Rényi information-combining upper bound between orders two and three

## Original statement

    For every real $\alpha$ with $2<\alpha<3$ and every pair of independent binary classical–quantum channels with uniform inputs, put $H_i=\widetilde H_\alpha^\downarrow(X_i\mid B_i)_{\rho_i}$, $H_{\mathrm{out}}=\widetilde H_\alpha^\downarrow(Z\mid B_1B_2)_\tau$ and $L=\log 2$. The upper-bound clause of Conjecture V.5 asserts that both of the following implications hold.
    
    $$
    \begin{aligned}
    H_1+H_2\le L\quad &\Longrightarrow\quad
     H_{\mathrm{out}}\le h_\alpha\!\left(h_\alpha^{-1}(H_1)\ast h_\alpha^{-1}(H_2)\right),\\
    L\le H_1+H_2\quad &\Longrightarrow\quad
     H_{\mathrm{out}}\le H_1+H_2-L+
     h_\alpha\!\left(h_\alpha^{-1}(L-H_1)\ast h_\alpha^{-1}(L-H_2)\right).
    \end{aligned}
    $$
    
    Both implications apply when $H_1+H_2=L$. Hirche, Guan and Tomamichel identify binary symmetric channels and pure-state channels as the equality examples for the first and second branches, respectively.

## Source or original work

    Christoph Hirche, Xinyue Guan and Marco Tomamichel. Chain Rules for Rényi Information Combining. arXiv version 1, 2023. PDF page 7, Section Five, subsection B, Conjecture Five dot 5, first sentence after equation Five dot 15 and the two branches of that equation. See page 4 for the entropy definition and page 5 for the input states and the controlled NOT operation.

## Definitions and assumptions

    Let $B_1,B_2$ be complex Hilbert spaces of arbitrary finite dimension. For each $i\in\{1,2\}$ and $x\in\{0,1\}$, let $\sigma_{i,x}$ be any positive semidefinite matrix of trace one on $B_i$. The inputs have joint state $\rho_1\otimes\rho_2$. Apply CNOT to the two classical registers, with $Z=X_1\oplus X_2$, and trace out $X_2$. The input states and the resulting marginal are
    $$
    \rho_i=\frac12\sum_{x=0}^1 |x\rangle\langle x|\otimes\sigma_{i,x},
    \qquad
    \tau_{ZB_1B_2}=\frac14\sum_{z,x=0}^1 |z\oplus x\rangle\langle z\oplus x|
     \otimes \sigma_{1,z}\otimes\sigma_{2,x}.
    $$
    For a bipartite density matrix $\omega_{CD}$ with marginal $\omega_D=\operatorname{Tr}_C\omega_{CD}$, the conditional sandwiched Rényi entropy used here is
    $$
    \widetilde H_\alpha^\downarrow(C\mid D)_\omega
    =\frac{1}{1-\alpha}\log\operatorname{Tr}\!\left(
     \left[\left(I_C\otimes\omega_D^{\frac{1-\alpha}{2\alpha}}\right)
     \omega_{CD}
     \left(I_C\otimes\omega_D^{\frac{1-\alpha}{2\alpha}}\right)\right]^\alpha\right).
    $$
    Matrix powers are spectral. A negative power acts on the support and is zero on the kernel. All logarithms are natural. The binary Rényi entropy and binary convolution are
    $$
    h_\alpha(p)=\frac{\log\bigl(p^\alpha+(1-p)^\alpha\bigr)}{1-\alpha},
    \qquad p\ast q=p(1-q)+(1-p)q.
    $$
    Here $h_\alpha^{-1}$ is the inverse of $h_\alpha$ restricted to $[0,1/2]$, with domain $[0,\log 2]$.
