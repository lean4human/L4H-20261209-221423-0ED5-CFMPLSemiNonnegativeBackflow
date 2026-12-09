# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    No-backflow conjecture for semi-nonnegative quantum maps without semi-positivity

## Original statement

    Let $H$ be a finite-dimensional complex Hilbert space and let $\Psi\colon\mathcal{B}(H)\to\mathcal{B}(H)$ be a complex-linear, Hermiticity-preserving, trace-preserving map that is semi-nonnegative (SN) and fails to be semi-positive (SP). For every pair of completely positive, trace-preserving channels $\Phi,\Xi\colon\mathcal{B}(H)\to\mathcal{B}(H)$ with $\Psi\circ\Phi=\Xi$, and for every pair of density matrices $\rho,\sigma$ on $H$, must
    $$
    D\bigl(\Xi(\rho),\Xi(\sigma)\bigr)\le D\bigl(\Phi(\rho),\Phi(\sigma)\bigr)
    $$
    hold, where $D(A,B)=\tfrac12\|A-B\|_1$ is the trace distance?

## Source or original work

    Ningping Cao, Maxwell Fitzsimmons, Zachary Mann, Rajesh Pereira, and Raymond Laflamme. Quantum Maps Between CPTP and HPTP. arXiv:2308.01894v1 (2023). Outlook, printed and PDF p. 7, left column, paragraph beginning on p. 6 “The single qubit non-SP SNTP maps …”, first clause of “We conjecture that non-SP SNTP maps still signal no information backflow …”. Definition 1 (p. 3) and Definition 2 and Theorem 2 (p. 4) give the map classes and channel context.

## Definitions and assumptions

    A density matrix is positive semidefinite and has trace one. Semi-nonnegativity requires a density matrix $\tau$ for which $\Psi(\tau)$ is a density matrix. Semi-positivity requires such a pair $\tau,\Psi(\tau)$ with both matrices positive definite. In finite dimension, a channel is represented by a finite Kraus family $K$ via $X\mapsto\sum_i K_i X K_i^\dagger$ with $\sum_i K_i^\dagger K_i=I_H$. The channel identity $\Psi\circ\Phi=\Xi$ holds on all matrices.
