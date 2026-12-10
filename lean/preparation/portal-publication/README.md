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

## Source attribution

Authors: Margherita Zuppardo, Ray Ganardi, Marek Miller, Somshubhro Bandyopadhyay, Tomasz Paterek

Location: arXiv:1806.05465v1, Section I.E, “Two qubits”, printed and PDF p. 5. Eq. (33) gives the candidate gain for the bases in Eq. (28). The paragraph beginning “Finally, we address the issue whether results just presented are globally optimal” asks about arbitrary measurement bases.

The authors derived Eq. (33) within the basis family (28) and reported numerical evidence for global optimality. The fixed TrureTuring declaration D5.S3.Quantum.Entanglement.NonselectiveNegativityGainOptimum.result proves the upper bound and its attainment for every pure two-qubit input.

Previous manuscript commit: `745a37cf149242ead6dbf8f66ef0fabbb803be8e`

## 中文题面

设 $\psi$ 为 $\mathbb{C}^2\otimes\mathbb{C}^2$ 中的单位向量，令 $\rho=\psi\psi^\dagger$。对该空间的任意标准正交基 $B=(u_j)_{j=0}^3$，令 $P_j=u_j u_j^\dagger$。在基 $B$ 下进行非选择性投影测量，所得状态为
$$
D_B(\rho)=\sum_{j=0}^3 P_j\rho P_j.
$$
对密度矩阵 $\sigma$，记其负性为 $N(\sigma)=(\|\sigma^{\Gamma_2}\|_1-1)/2$，其中 $\Gamma_2$ 表示对第二个量子比特取部分转置，$\|\cdot\|_1$ 为迹范数。

是否对每个这样的 $\psi$ 都有
$$
\max_B N(D_B(\rho))=\frac{N(\rho)}{2}+\frac14\,?
$$
极大值在联合空间的所有标准正交基上取。命题要求对每个基成立该上界，并且对每个输入态至少存在一个基能达到上界。等价地，可达到的最大增益 $N(D_B(\rho))-N(\rho)$ 为式 (33) 的 $\frac14-\frac{N(\rho)}{2}$。
