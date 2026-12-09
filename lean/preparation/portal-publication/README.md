# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Gudder’s Lüders-instrument sub-observable effect algebra question in finite dimensions

## Original statement

    Decide whether for every such finite-dimensional, finite-outcome Lüders instrument, $U_{\mathcal L}$ is a sub-observable effect algebra (Sob effect algebra) in Gudder's sense. In other words, is it always a subset of the sub-observables satisfying all three conditions?
    
    1. There exists an observable $Z\in U_{\mathcal L}$.
    2. For that same $Z$, every $A\in U_{\mathcal L}$ satisfies $Z-A\in U_{\mathcal L}$.
    3. If $A,B\in U_{\mathcal L}$ and their componentwise sum $A+B$ is a sub-observable, then $A+B\in U_{\mathcal L}$.
    
    The Lean target is this universal matrix assertion. A finite-dimensional counterexample would also establish the general conjecture that the dual image of effects under a quantum instrument need not be a Sob effect algebra.

## Source or original work

    Stan Gudder, Dual Quantum Instruments and Sub-Observables, arXiv:2302.12243v1, 23 February 2023. §3, Example 3, p. 14 (PDF p. 14), opening sentences. The general conjecture follows Theorem 3.1 on p. 11, with (S1)–(S3) on the same page.

## Definitions and assumptions

    Let $d,n\in\mathbb{N}$ and $H=\mathbb{C}^d$, with outcome set $\operatorname{Fin}(n)=\{0,\ldots,n-1\}$ and all subsets as events. Write $I$ for the identity matrix and $\mathcal E(H)=\{a:0\le a\le I\}$ for the effects, using the positive semidefinite order on complex matrices.
    
    A family $A=(A_x)_x$ is a sub-observable if each $A_x\ge 0$ and $\sum_x A_x\le I$. It represents the event map $A(\Delta)=\sum_{x\in\Delta}A_x$. It is an observable when $\sum_x A_x=I$.
    
    Take a family of positive semidefinite matrices $(K_x)_x$ with $\sum_x K_x^2=I$. Then $a_x=K_x^2$ are the outcomes of an observable, and the associated Lüders instrument is $\mathcal L_x(\rho)=K_x\rho K_x$. The set of sub-observables determined by its dual is
    $$U_{\mathcal L}=\{(K_x a K_x)_x:a\in\mathcal E(H)\}.$$
