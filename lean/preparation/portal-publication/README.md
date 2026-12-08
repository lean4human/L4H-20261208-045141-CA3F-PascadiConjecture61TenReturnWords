# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Pascadi’s Conjecture 6.1 for ten-letter return words

## Original statement

    Let \(c\ge 1\) be an integer and \(R=\mathbb Z/c\mathbb Z\). For \(x\in R\), write
    \[
    T^x=\begin{pmatrix}1&x\\0&1\end{pmatrix},
    \qquad S=\begin{pmatrix}0&-1\\1&0\end{pmatrix}.
    \]
    Given units \(a_1,a_2\in R^\times\) and real numbers \(1\le H_1\le H_2\), let \(N_{10}(c;a_1,a_2;H_1,H_2)\) count the ordered integer tuples \((h_1,\ldots,h_{10})\) satisfying \(|h_{2i-1}|\le H_1\) and \(|h_{2i}|\le H_2\) for \(1\le i\le 5\), and
    \[
    (T^{a_1h_1}S)(T^{a_2h_2}S)\cdots(T^{a_1h_9}S)(T^{a_2h_{10}}S)=I
    \quad\text{in } \mathrm{PSL}_2(R).
    \]
    Here \(\mathrm{PSL}_2(R)=\mathrm{SL}_2(R)/Z(\mathrm{SL}_2(R))\). In \(\mathrm{SL}_2(R)\) the product may equal any scalar matrix \(\gamma I\) with \(\gamma^2=1\) in \(R\).
    
    Is it true that for every \(B\ge 1\) and \(\varepsilon>0\) there is a \(C_{B,\varepsilon}>0\) such that for every \(c,a_1,a_2,H_1,H_2\) as above with \(H_2\le Bc\),
    \[
    N_{10}(c;a_1,a_2;H_1,H_2)
    \le C_{B,\varepsilon}c^\varepsilon
    \left(H_2^4+\frac{(H_1H_2)^5}{c^3}\right)?
    \]
    
    Pascadi highlights \(\sqrt c\le H_1\le H_2\le c\) as the median range for this case of Conjecture 6.1.

## Source or original work

    Alexandru Pascadi, Non-abelian amplification and bilinear forms with Kloosterman sums, arXiv:2511.08445v2 (21 June 2026), §6, median-range remark after Conjecture 6.1, equations (6.1)–(6.2) with q=10.

## Definitions and assumptions

    The modulus c is a positive integer. Both coefficients are arbitrary units modulo c. The real box widths satisfy 1 ≤ H₁ ≤ H₂ ≤ Bc for a fixed B ≥ 1. The constant may depend on B and ε and is uniform in the modulus, units and widths.
