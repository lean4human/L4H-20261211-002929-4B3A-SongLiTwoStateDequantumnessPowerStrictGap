# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Song–Li’s conjecture on a strict gap between two dequantumness powers

## Original statement

    Let a two-state ensemble on a single qubit be
    
    $$
    \mathcal E=\bigl((p,\rho_1),(1-p,\rho_2)\bigr),\qquad 0<p<1
    $$
    
    where each $M_2(\mathbb C)$ density matrix $\rho_i$ is positive semidefinite with trace one. Use the ensemble quantumness from Song and Li’s Equation (1).
    
    $$
    Q(\mathcal E)=-\sum_{i,j=1}^2 p_i p_j\,\operatorname{tr}\!\left([\rho_i,\rho_j]^2\right),\qquad [A,B]=AB-BA,\qquad (p_1,p_2)=(p,1-p).
    $$
    
    Let $\Lambda$ be a complex-linear, completely positive, trace-preserving map from $M_2(\mathbb C)$ to itself. The output ensemble $\Lambda(\mathcal E)=\bigl((p,\Lambda(\rho_1)),(1-p,\Lambda(\rho_2))\bigr)$ retains both weights. Write $\Delta_\Lambda(\mathcal E)=Q(\mathcal E)-Q(\Lambda(\mathcal E))$ for the loss of quantumness. The maxima range over all two-state qubit ensembles, with the additional maximal-input condition in the last maximum.
    
    $$
    Q_{\max,2}=\max_{\mathcal E}Q(\mathcal E),\qquad D_2(\Lambda)=\max_{\mathcal E}\Delta_\Lambda(\mathcal E),
    $$
    
    $$
    D_2'(\Lambda)=\max_{\mathcal E:\,Q(\mathcal E)=Q_{\max,2}}\Delta_\Lambda(\mathcal E).
    $$
    
    Does there exist such a channel $\Lambda$ for which
    
    $$
    D_2(\Lambda)>D_2'(\Lambda)
    $$
    
    holds?

## Source or original work

    Hongting Song and Nan Li, “Quantumness and Dequantumness Power of Quantum Channels,” Entropy 24(8), 1146 (2022), DOI 10.3390/e24081146. Section 3, page 5, the paragraph after the amplitude-damping comparison in Figure 2. Section 2, page 2, Equations (1) and (2) give the quantumness measure and its two-state form.

## Definitions and assumptions

    Complete positivity means that $\Lambda\otimes\mathrm{id}_{M_n(\mathbb C)}$ sends every positive semidefinite matrix to a positive semidefinite matrix for each positive integer $n$. Trace preservation holds on every matrix. The commutator of Hermitian matrices is anti-Hermitian, so the trace of its square is real.
    
    The restricted domain is contained in the unrestricted domain, giving $D_2'(\Lambda)\le D_2(\Lambda)$. Thus the existence question is equivalent to negating $D_2(\Lambda)=D_2'(\Lambda)$ for all such channels. For the real suprema in Lean, the weight interval is $p\in[0,1]$. The two endpoints have zero input and output quantumness, a loss of zero is already attained at any interior weight by taking identical states, and $Q_{\max,2}=1/4$ is attained at equal weights. Continuity and compactness on the closed domain give attainment, and these observations give the same maxima on the open weight interval.

## Source attribution

Authors: Hongting Song, Nan Li

Location: Section 3, page 5, the paragraph after the amplitude-damping comparison in Figure 2. Section 2, page 2, Equations (1) and (2) give the quantumness measure and its two-state form. 第 5 页第 3 节，图 2 的振幅阻尼比较之后一段。第 2 页第 2 节式（1）和式（2）给出量子性度量及其两态形式。

Song and Li posed the strict separation after their amplitude-damping example and used the ensemble quantumness credited to Luo, Li and Fu in reference 24. TrureTuring at The Omega Institute subsequently gave an explicit channel witnessing the separation.

Previous manuscript commit: `a7f70c2cf505db198388a61cd12fc3a7162374ab`

## 中文题面

考虑单量子比特的两态系综

$$
\mathcal E=\bigl((p,\rho_1),(1-p,\rho_2)\bigr),\qquad 0<p<1
$$

其中每个密度矩阵 $\rho_i$ 均属于 $M_2(\mathbb C)$，为半正定且迹为一。采用 Song 与 Li 式（1）中的系综量子性。

$$
Q(\mathcal E)=-\sum_{i,j=1}^2 p_i p_j\,\operatorname{tr}\!\left([\rho_i,\rho_j]^2\right),\qquad [A,B]=AB-BA,\qquad (p_1,p_2)=(p,1-p).
$$

设 $\Lambda$ 是从 $M_2(\mathbb C)$ 到自身的复线性、完全正、保迹映射。输出系综 $\Lambda(\mathcal E)=\bigl((p,\Lambda(\rho_1)),(1-p,\Lambda(\rho_2))\bigr)$ 保留两个权重。记量子性损失为 $\Delta_\Lambda(\mathcal E)=Q(\mathcal E)-Q(\Lambda(\mathcal E))$。下列最大值均在两态量子比特系综上取，最后一个最大值还要求输入量子性达到全局最大值。

$$
Q_{\max,2}=\max_{\mathcal E}Q(\mathcal E),\qquad D_2(\Lambda)=\max_{\mathcal E}\Delta_\Lambda(\mathcal E),
$$

$$
D_2'(\Lambda)=\max_{\mathcal E:\,Q(\mathcal E)=Q_{\max,2}}\Delta_\Lambda(\mathcal E).
$$

是否存在这样的信道 $\Lambda$，使得

$$
D_2(\Lambda)>D_2'(\Lambda)
$$

成立？
