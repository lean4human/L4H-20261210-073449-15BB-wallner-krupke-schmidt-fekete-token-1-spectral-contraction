# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Spectral Contraction of the Token-1 Transfer Map (Wallner et al., Conjecture 1)

## Original statement

    Consider $n=m+1$ robots with positive speed magnitudes $v_1,\ldots,v_n$ in the rotational regime, where adjacent pairs have alternating head-on encounters. Use the centered collision coordinates $u_i=x_i-x_i^*$ for $1\le i\le m$, where $x_i^*=(\sum_{j=1}^i v_j)/(\sum_{j=1}^n v_j)$. Write $u'$ for the result of one sweep and use the zero boundary coordinates $u_0=u_n=u_0'=u_n'=0$.
    
    Define the real $m\times m$ matrices $A$ and $B$ by stacking the undamped relations $Au'=Bu$ for $1\le i\le m$.
    $$
    \begin{aligned}
    i\text{ odd}:\quad u_i'&=-u_i+\frac{2v_{i+1}}{v_i+v_{i+1}}u_{i-1}
                        +\frac{2v_i}{v_i+v_{i+1}}u_{i+1},\\
    i\text{ even}:\quad (v_i+v_{i+1})u_i'-2v_{i+1}u_{i-1}'-2v_i u_{i+1}'
      &=-(v_i+v_{i+1})u_i .
    \end{aligned}
    $$
    
    In the Token-1 sweep a single one-directional token between robots 1 and 2 slows robot 1 by the fixed factor $\alpha$ on its token-carrying leg. Keep $A$ and obtain $B_\alpha$ by replacing the first row of $B$ with the coefficients in the following relation.
    $$
    u_1'=\frac{v_2(1-2\alpha)-\alpha v_1}{v_2+\alpha v_1}u_1
         +\frac{2\alpha v_1}{v_2+\alpha v_1}u_2 .
    $$
    
    Let $M_\alpha=A^{-1}B_\alpha$. For every $m\ge1$, every positive speed vector, and every $0<\alpha<1$, does the spectral radius satisfy $\rho(M_\alpha)<1$? Equivalently, does every eigenvalue of $M_\alpha$ over $\mathbb C$ have modulus strictly less than one? The conjecture includes the consequence that $M_\alpha^k u\to0$ as $k\to\infty$ for every $u\in\mathbb R^m$ under repeated application of this fixed map.

## Source or original work

    Tobias Wallner, Dominik Krupke, Arne Schmidt, and Sándor P. Fekete. Pass the Bucket: Efficient, Robust, Local Load Balancing for Teams of Heterogeneous Robots. arXiv:2608.27085v1, 27 August 2026. DOI 10.48550/arXiv.2608.27085. §IV.B.1, Conjecture 1 (Spectral contraction), PDF p. 4. The undamped odd and even rows are in §IV.A, PDF p. 3. The first-pair replacement is in §IV.B.1, PDF p. 4.

## Definitions and assumptions

    The chain is finite, with $m\ge1$ adjacent pairs, and $v_j>0$ for every $1\le j\le m+1$. The damping factor satisfies $0<\alpha<1$ and every iteration applies the same $M_\alpha$ in centered coordinates. Boundary terms in the row formulas are zero.
