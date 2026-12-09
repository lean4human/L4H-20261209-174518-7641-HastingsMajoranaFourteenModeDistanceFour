# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hastings’s conjecture on distance-four Majorana codes with at most fourteen modes

## Original statement

    Prove or disprove that every fermion-parity-stabilized Majorana code on at most fourteen modes that encodes at least one logical qubit has distance less than four. Equivalently, in the binary stabilizer description, for every natural number $n\le 14$ and every subspace $C$ satisfying the conditions below, there exists $v\in C^\perp\setminus C$ with Hamming weight $\operatorname{wt}(v)<4$.

## Source or original work

    Matthew B. Hastings, Small Majorana Fermion Codes, arXiv:1703.00612v1 (2017). Section II.B, PDF p. 5, the paragraph beginning “Eq. II.4 shows” and ending “the minimum number of modes to have d = 4, K > 0” (c.tex, lines 272–273).

## Definitions and assumptions

    The stabilizer space is a binary linear subspace $C\le\mathbb{F}_2^n$ that is self-orthogonal for the usual dot product, so $x\cdot y=0$ for all $x,y\in C$, including $x=y$. The all-ones vector $\mathbf{1}$ belongs to $C$ and represents fermion parity. The logical-qubit count $K=n/2-\dim C$ is positive, equivalently $2\dim C<n$. The space $C^\perp$ consists of the vectors orthogonal to every element of $C$, and the code distance is the minimum Hamming weight on $C^\perp\setminus C$. Degenerate and nondegenerate stabilizer codes are both included.
