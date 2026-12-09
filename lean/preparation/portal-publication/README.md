# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Sharpness of the Denominator in Cigler’s Motzkin-Column Hankel Formula

## Original statement

    For nonnegative integers $n,k$, let $M_{n,k}(t)$ be the sum of weights of Motzkin paths from $(0,0)$ to $(n,k)$ that stay on or above the horizontal axis. The steps $(1,1)$ and $(1,-1)$ have weight $1$, and every horizontal step $(1,0)$ has weight $t$. A path has weight equal to the product of its step weights. Use $M_{0,k}(t)=[k=0]$ and $M_{n,k}(t)=0$ for $k<0$.
    
    For $k,m\ge 0$ put
    $$
    d_m^{(k)}(n,t)=\det\bigl(M_{m+i+j,k}(t)\bigr)_{0\le i,j<n},
    \qquad D_m^{(k)}(x,t)=\sum_{n\ge 0}d_m^{(k)}(n,t)x^n,
    $$
    where $d_m^{(k)}(0,t)=1$. Let $L_0=2$, $L_1=t$, and $L_{r+2}=tL_{r+1}-L_r$ for $r\ge 0$. With $s=k+1$ and $e_k=(-1)^{\binom{k+1}{2}}$, define the factors of (1.28) by
    $$
    A_{k,0}=1-e_kx^s,\qquad
    A_{k,r}=1-e_k L_r(t)x^s+x^{2s}\quad(r>0),
    \qquad Q_{k,m}=\prod_{j=0}^{\lfloor m/2\rfloor}A_{k,s(m-2j)}^{1+j(m-j)}.
    $$
    For each $k\ge 0$ and $m\ge 1$, let $R_{k,m}\in\mathbb Z[t][x]$ be the numerator in (1.30), uniquely specified by $Q_{k,m}D_m^{(k)}=R_{k,m}$. Both $Q_{k,m}$ and $R_{k,m}$ have constant coefficient $1$ in $x$, and their degrees in $x$ are
    $$
    \deg_x Q_{k,m}=(k+1)\left(m+1+\binom{m+1}{3}\right),
    \qquad
    \deg_x R_{k,m}=\binom{m+1}{3}+k\left(\binom m1+\binom m2+\binom m3\right).
    $$
    For every $k\ge 0$ and $m\ge 1$, is every common divisor of $R_{k,m}$ and $Q_{k,m}$ in $\mathbb Z[t][x]$ a unit?

## Source or original work

    TrureTuring dossier Problems/cigler-motzkin-column-hankel.md, Triage, Open, at commit 150fa8326d7ceb83d193426db10090878718f520. The fraction in question is Cigler’s (1.30), §1, p. 7.

## Definitions and assumptions

    Here $t$ is an indeterminate and the identity is in $\mathbb Z[t][[x]]$. The middle factor for even $m$ uses $A_{k,0}$. Cigler introduces the column series for $k>0$ at (1.23) after discussing $k=0$, and the dossier asks the sharpness question in its stated range $k\ge 0$, $m\ge 1$. Equations (1.12) and (1.26) give the zero-shift fraction with numerator $1$. For $k\ge 1$ the sign $-e_k$ uses the odd difference $\binom{k+1}{2}-\binom{k-1}{2}=2k-1$, and at $k=0$ it gives the factors of (1.19).
