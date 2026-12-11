# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Rigidity of the generalized CHSH games of Cui, Mehta, Mousavi, and Nezhadi

## Original statement

    For every integer $n\ge 2$, let $\mathcal G_n$ be the following two-player game. Alice receives $x\in\{0,1\}$ and Bob receives $y\in\{0,1\}$, with the four pairs equally likely. Their answers $a,b$ are residues modulo $n$. They win under the following rule, with all answer equalities taken modulo $n$.
    $$
    y=0:\ b=a,\qquad y=1:\ a+b=x.
    $$
    This is the linear constraint system game for $x_0x_1=1$ and $x_0x_1=\omega_n$, where $\omega_n=e^{2\pi\mathrm i/n}$. Alice reports the value assigned to the first variable.
    
    The conjecture asserts that $\mathcal G_n$ self-tests the following specified strategy $S_n$ for every $n\ge 2$. Both local spaces are $\mathbb C^n$. Put $z=e^{\pi\mathrm i/(2n)}$, let $Xe_i=e_{i+1\bmod n}$, and let $D_0=I-2e_0e_0^*$. Its generalized observables and shared state are
    $$
    A_0=B_0=X,\qquad A_1=z^2D_0X,\qquad B_1=z^2D_0X^*,
    $$
    $$
    \gamma_n=\sqrt{2n+\frac{2}{\sin(\pi/(2n))}},\qquad
    |\psi_n\rangle=\frac{1}{\gamma_n}\sum_{i=0}^{n-1}(1-z^{n+2i+1})\,|i,(-i)\bmod n\rangle .
    $$
    
    In the paper's self-test definition the conjecture has both of the following requirements.
    
    1. The strategy $S_n$ attains the quantum value $\nu^*(\mathcal G_n)$.
    2. For each $n$ there exist $\varepsilon_0\ge 0$ and a continuous function $\delta:[0,\infty)\to[0,\infty)$ with $\delta(0)=0$. For every $0\le\varepsilon\le\varepsilon_0$ and every finite-dimensional strategy $(\widetilde A_x,\widetilde B_y,|\widetilde\psi\rangle)$ scoring at least $\nu^*(\mathcal G_n)-\varepsilon$, there exist finite-dimensional ancillary spaces $K_A,K_B$, local isometries $V_A:\widetilde H_A\to\mathbb C^n\otimes K_A$ and $V_B:\widetilde H_B\to\mathbb C^n\otimes K_B$, and a unit vector $|\eta\rangle\in K_A\otimes K_B$ for which
    $$
    \begin{aligned}
    \big\|(V_A\otimes V_B)|\widetilde\psi\rangle-|\psi_n\rangle\otimes|\eta\rangle\big\|&\le\delta(\varepsilon),\\
    \big\|(V_A\widetilde A_x\otimes V_B)|\widetilde\psi\rangle-
     \big((A_x\otimes I)|\psi_n\rangle\big)\otimes|\eta\rangle\big\|&\le\delta(\varepsilon)
     &&\text{for every }x\in\{0,1\},\\
    \big\|(V_A\otimes V_B\widetilde B_y)|\widetilde\psi\rangle-
     \big((I\otimes B_y)|\psi_n\rangle\big)\otimes|\eta\rangle\big\|&\le\delta(\varepsilon)
     &&\text{for every }y\in\{0,1\}.
    \end{aligned}
    $$
    Tensor factors on the right are placed in the order used by the two local output spaces. The source allows $\varepsilon_0=0$, giving its exact-rigidity condition. For $n>5$ the authors identify a missing sum-of-squares decomposition as a step in the proposed proof.

## Source or original work

    David Cui, Arthur Mehta, Hamoon Mousavi, and Seyed Sajjad Nezhadi. A generalization of CHSH and the algebraic structure of optimal strategies. Quantum, volume four, article three hundred forty-six, 2020. Fifth arXiv version, September 2021. Section One, subsection Four, Further work, item One, page Seven. The self-test definition is in Section Two, subsection Two, pages Eleven and Twelve. The game is in Section Three, pages Sixteen and Seventeen. Section Four, subsection One, page Eighteen, defines the specified strategy.

## Definitions and assumptions

    Strategies use arbitrary finite-dimensional complex local Hilbert spaces, a unit shared vector $|\phi\rangle$, and projective measurements. Equivalently, the measurement for a question has a generalized observable $U$ with $U^*U=I$ and $U^n=I$, with outcome $a$ corresponding to eigenvalue $\omega_n^a$. The score is the winning probability. For observables $A_0,A_1,B_0,B_1$ it can be computed from the bias operator in the source.
    $$
    \begin{aligned}
    \mathcal B_n
     &=\sum_{k=1}^{n-1}\bigl(A_0^k\otimes B_0^{-k}+A_0^k\otimes B_1^k
        +A_1^k\otimes B_0^{-k}+\omega_n^{-k}A_1^k\otimes B_1^k\bigr),\\
    \nu(\mathcal G_n,S)
     &=\frac1n+\frac{\operatorname{Re}\langle\phi|\mathcal B_n|\phi\rangle}{4n}.
    \end{aligned}
    $$
    The quantum value is the supremum over all such strategies, with no bound on the finite local dimensions. Isometry means $V^*V=I$.
