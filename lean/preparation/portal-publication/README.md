# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Sobolewski–Ulas Conjecture 4.6 on binary digit-sum Hankel determinants of order 2ᵐ + k

## Original statement

    Let $s_2(u)$ be the sum of the binary digits of the nonnegative integer $u$. For $n\ge 1$ define
    
    $$
    H(n,1)=\det\bigl[s_2(i+j)\bigr]_{0\le i,j<n}.
    $$
    
    For every fixed integer $k\ge 0$, the conjecture asserts that there are integers $m_0=m_0(k)\ge 0$ and $r=r(k)\ge 0$, a sign $\varepsilon_k\in\{-1,1\}$, a polynomial $P_k\in\mathbb Q[X]$, and a constant $c_k\in\mathbb Q$ such that for every integer $m\ge m_0$,
    
    $$
    H(2^m+k,1)=
    \varepsilon_k P_k(2^m)
    \left(c_k+\sum_{j=1}^{m-r(k)}\frac{2^{j-1}}{2^j-1}\right)
    \prod_{j=1}^{m-r(k)}(2^j-1)^{\,2^{m-r(k)-j}} .
    $$
    
    The authors also state that $P_k(2^m)$ and $r(k)$ are determined by the binary expansion of $k$ and the branches encountered when repeatedly applying Theorem 4.2. The source leaves the rule for extracting these parameters unspecified. The Lean target is the displayed identity with its existential quantifiers.

## Source or original work

    Bartosz Sobolewski and Maciej Ulas, Hankel Determinants of Weighted Binary Sums of Digits, arXiv:2607.09376v1 (10 July 2026). §4.2, printed and PDF pp. 18–19, Conjecture 4.6 and its continuation on p. 19.

## Definitions and assumptions

    All witnesses are fixed once $k$ is fixed. The threshold $m_0$ may be enlarged to ensure $m_0\ge r$, so $m-r$ is nonnegative on the stated range. The empty sum is $0$ and the empty product is $1$. The determinant has integer entries, and the equality is taken over $\mathbb Q$.
