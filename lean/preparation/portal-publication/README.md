# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Gudder’s question on sub-observable effect algebras for finite-outcome Lüders instruments

## Original statement

    Decide whether for every finite-outcome Lüders instrument on an arbitrary complex Hilbert space, $U_{\mathcal L}$ is a sub-observable effect algebra (Sob effect algebra) in Gudder's sense. In other words, is it always a subset of the sub-observables satisfying all three conditions?
    
    1. There exists an observable $Z\in U_{\mathcal L}$.
    2. For that same $Z$, every $A\in U_{\mathcal L}$ satisfies $Z-A\in U_{\mathcal L}$.
    3. If $A,B\in U_{\mathcal L}$ and their componentwise sum $A+B$ is a sub-observable, then $A+B\in U_{\mathcal L}$.
    
    The Lean target is this universal assertion about bounded operators. A finite-dimensional counterexample also settles the separate existential conjecture that some quantum instrument has a dual image of effects that fails the Sob conditions.

## Source or original work

    Stan Gudder, Dual Quantum Instruments and Sub-Observables, arXiv:2302.12243v1, 23 February 2023. The question is in the opening sentences of Example Three, Section Three, on page fourteen. Section Two, pages two through five, gives the definitions. The three Sob conditions and the separate general conjecture after Theorem Three dot One are on page eleven.

## Definitions and assumptions

    Let $H$ be an arbitrary complex Hilbert space, let $n\in\mathbb N$, and take $\operatorname{Fin}(n)=\{0,\ldots,n-1\}$ as the outcome set, with all subsets as events. Write $I$ for the identity operator and $\mathcal E(H)=\{a:0\le a\le I\}$ for the effects among the bounded linear operators on $H$, using the positive operator order.
    
    A family of bounded operators $A=(A_x)_x$ is a sub-observable if each $A_x\ge 0$ and $\sum_x A_x\le I$. It represents the event map $A(\Delta)=\sum_{x\in\Delta}A_x$. It is an observable when $\sum_x A_x=I$.
    
    Take a family of bounded positive operators $(K_x)_x$ with $\sum_x K_x^2=I$. Then $a_x=K_x^2$ are the effects of an observable, with $K_x$ the positive square root of $a_x$. The associated Lüders instrument acts on states and partial states by $\mathcal L_x(\rho)=K_x\rho K_x$. Its dual determines the set of sub-observables
    $$U_{\mathcal L}=\{(K_x a K_x)_x:a\in\mathcal E(H)\}.$$

## Source attribution

Authors: Stan Gudder

Location: Section Three, Example Three, opening sentences on page fourteen. The three Sob conditions are on page eleven.

Stan Gudder posed the Lüders question in Example Three and proved closure there when the outcome effects are projections. Trureturing formalized a two-outcome unsharp qubit counterexample. Its sum of two image elements is a sub-observable outside the dual image. The counterexample answers Example Three negatively and also settles the separate existential conjecture posed after Theorem Three dot One.

Previous manuscript commit: `318241876910acc48fb6530d6b029e4023808903`

## 中文题名

Gudder 的有限结果 Lüders 仪器子可观测量效应代数问题

## 中文题面

判断任意复 Hilbert 空间上的每个有限结果 Lüders 仪器所决定的集合 $U_{\mathcal L}$ 是否都是 Gudder 意义下的子可观测量效应代数（Sob effect algebra）。也就是说，它是否总是子可观测量集合的一个子集，并满足下列三个条件？

1. 存在可观测量 $Z\in U_{\mathcal L}$。
2. 对同一个 $Z$，每个 $A\in U_{\mathcal L}$ 都满足 $Z-A\in U_{\mathcal L}$。
3. 若 $A,B\in U_{\mathcal L}$ 且逐分量之和 $A+B$ 是子可观测量，则 $A+B\in U_{\mathcal L}$。

Lean 目标为这一关于有界算符的全称命题。有限维反例也足以解决原文另行提出的存在性猜想，即存在一个量子仪器，其对偶在效应集合上的像不满足子可观测量效应代数的条件。

## 中文假设

设 $H$ 为任意复 Hilbert 空间，$n\in\mathbb N$，结果集合为 $\operatorname{Fin}(n)=\{0,\ldots,n-1\}$，以所有子集为事件。记 $I$ 为恒等算符，$\mathcal E(H)=\{a:0\le a\le I\}$ 为 $H$ 上有界线性算符中的效应集合，其中不等式采用正算符序。

有界算符族 $A=(A_x)_x$ 是子可观测量，当且仅当每个 $A_x\ge 0$ 且 $\sum_x A_x\le I$。它对应的事件映射为 $A(\Delta)=\sum_{x\in\Delta}A_x$。若 $\sum_x A_x=I$，则它是可观测量。

取有界正算符族 $(K_x)_x$，满足 $\sum_x K_x^2=I$。此时 $a_x=K_x^2$ 是一个可观测量的各结果效应，$K_x$ 是 $a_x$ 的正平方根。关联的 Lüders 仪器在状态和部分状态上的作用为 $\mathcal L_x(\rho)=K_x\rho K_x$。其对偶决定的子可观测量集合为
$$U_{\mathcal L}=\{(K_x a K_x)_x:a\in\mathcal E(H)\}.$$

## 中文来源说明

Stan Gudder，《Dual Quantum Instruments and Sub-Observables》，arXiv:2302.12243v1，2023 年 2 月 23 日。原问见第三节第十四页例三的开头。定义见第二节第二至第五页。第三节第十一页给出子可观测量效应代数的三项条件，同页定理三点一之后另提一般猜想。

## Mathematical value

The question tests whether the dual image of quantum effects is closed under the sum operation inherited from the ambient sub-observables. It distinguishes this closure condition from compatibility defined through effect preimages and asks whether the sharp result extends to all finite-outcome Lüders instruments on complex Hilbert spaces.

## 中文价值说明

本题检验量子效应的对偶像对环境子可观测量的求和运算是否封闭，区分这种封闭性与通过效应原像定义的相容性，并问锐 Lüders 仪器的结论能否推广到复 Hilbert 空间上的所有有限结果 Lüders 仪器。
