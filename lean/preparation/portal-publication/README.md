# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Global optimality of two-qubit negativity gain under non-selective measurement

## Original statement

    Let $\psi$ be a unit vector in $\mathbb{C}^2\otimes\mathbb{C}^2$ and let $\rho=\psi\psi^\dagger$. For any orthonormal basis $B=(u_j)_{j=0}^3$ of this space, put $P_j=u_j u_j^\dagger$. The non-selective projective measurement in $B$ gives the state
    $$
    D_B(\rho)=\sum_{j=0}^3 P_j\rho P_j.
    $$
    For a density matrix $\sigma$, write $N(\sigma)=(\|\sigma^{\Gamma_2}\|_1-1)/2$, where $\Gamma_2$ is partial transpose on the second qubit and $\|\cdot\|_1$ is the trace norm.
    
    Does every such $\psi$ satisfy
    $$
    \max_B N(D_B(\rho))=\frac{N(\rho)}{2}+\frac14\,?
    $$
    The maximum is over all orthonormal bases of the joint space. The assertion requires an upper bound for every basis and equality for at least one basis for each input. Equivalently, the largest attainable gain $N(D_B(\rho))-N(\rho)$ is $\frac14-\frac{N(\rho)}{2}$, the value in Eq. (33).

## Source or original work

    Zuppardo, Ganardi, Miller, Bandyopadhyay and Paterek, Entanglement gain in measurements with unknown results, arXiv:1806.05465v1, Section I.E, p. 5, Eq. (33) and the global optimality paragraph.

## Definitions and assumptions

    The input is a normalized pure state of two qubits. The measurement is a global rank-one projective measurement, averaged over all outcomes.
