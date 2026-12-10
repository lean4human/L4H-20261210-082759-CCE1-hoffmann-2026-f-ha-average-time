# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Are the exact average classification times of Fatès’s F and Hoffmann’s HA equal?

## Original statement

    Let $n$ be a positive odd integer, and let $X_0$ be uniformly distributed over the $2^n$ labelled binary configurations on the cyclic ring $\mathbb{Z}/n\mathbb{Z}$. At each microstep independently select a uniform site $i\in\mathbb{Z}/n\mathbb{Z}$. In the current configuration $x$, write $(L,Z,R,Q)=(x_{i-1},x_i,x_{i+1},x_{i+2})$. Both rules simultaneously flip the bits at $i$ and $i+1$ when their respective condition holds, and otherwise leave the configuration unchanged. The activating conditions, with all indices taken cyclically, are
    $$
    \begin{aligned}
    F&\colon (L\ne Z)\lor(R\ne Q),\\
    HA&\colon (L\ne Z)\lor\bigl((Z=R)\land(R\ne Q)\bigr).
    \end{aligned}
    $$
    For each rule $A\in\{F,HA\}$, let $\tau_A$ be the first microstep time at which its evolving configuration is homogeneous (all zeros or all ones), and let $T_A(n)=\mathbb{E}[\tau_A]$. Is the following exact equality true for every positive odd $n$?
    $$T_F(n)=T_{HA}(n).$$

## Source or original work

    Rolf Hoffmann, Towards New Parity Rules with Asynchronous Updating Inspired by Fatès’s Rule, arXiv:2610.14026v1 (30 September 2026), §4.1, p. 8. Definitions in §2 (p. 2), §3.4 (p. 6), and §4 (p. 8).

## Definitions and assumptions

    The initial configuration is counted with its labelled positions. Every microstep counts, including selections that do not change the configuration. The first hitting time is zero for a homogeneous initial state and is allowed to be infinite if homogeneity is never reached. Homogeneous states are absorbing for both rules. Thus the extended nonnegative expectation has the tail-sum expression $T_A(n)=\sum_{t=0}^{\infty}\Pr(\tau_A>t)$, including the term at $t=0$. The universal equality is the proposition to prove or disprove.
