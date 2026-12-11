# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Tight projective toric designs in infinitely many dimensions at each even strength

## Original statement

    For every positive even integer $t=2s$, there are infinitely many positive integers $n$ for which there exists a finite projective toric $t$-design on $P(T^n)$ with exactly $G_{n-1}(s)$ points, where
    
    $$
    G_{n-1}(s)=\sum_{j=0}^{s}\binom{n-1}{j}^{2}\binom{n-1+s-j}{s-j}.
    $$

## Source or original work

    Joseph T. Iosue, T. C. Mooney, Adam Ehrenberg, and Alexey V. Gorshkov. Projective toric designs, quantum state designs, and mutually unbiased bases. Quantum 8, 1546 (2024). DOI 10.22331/q-2024-12-03-1546. Page Eight, Section Two, subsection Two, Conjecture Two dot Fifteen. See Proposition Two dot Thirteen and Equation Thirteen on the same page, Definition Two dot Five on page Four, Equation Five on page Five, and Section Five on page Sixteen.

## Definitions and assumptions

    Let $T=\mathbb{R}/(2\pi\mathbb{Z})$ and let $P(T^n)=T^n/T$, where the denominator is the diagonal copy of $T$. Represent each point by the unique phase tuple $\phi$ with $\phi_1=0$. A finite projective toric $t$-design is a finite set $X$ of such points with nonnegative real weights $w_\phi$ satisfying the following moment identity for every pair of index tuples $a,b\in\{1,\ldots,n\}^t$, with repeated indices allowed.
    
    $$
    \sum_{\phi\in X}w_\phi\exp\!\left(\mathrm{i}\sum_{j=1}^{t}(\phi_{a_j}-\phi_{b_j})\right)
    =\begin{cases}
    1 & \text{if the index multiplicities agree},\\
    0 & \text{otherwise}.
    \end{cases}
    $$
    
    The index multiplicities agree when each index occurs equally often in both tuples. Taking $a=b$ gives total weight one.
