# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The Phase-Shifted Extension of Wong–Bravyi–Gosset–Liu Conjecture 2 on Odd-Weight Eigenvalues

## Original statement

    Let $G=(V,E)$ be a connected simple graph with $n=|V|\ge 2$ and let $0\le s<1$. Choose an arbitrary angle $\theta_{p,q}\in[0,2\pi)$ independently on each undirected edge $\{p,q\}\in E$. Define the phase-shifted EPR-like Hamiltonian on $(\mathbb{C}^{2})^{\otimes n}$.
    
    $$
    \begin{aligned}
     h(z) &= |00\rangle\langle 00| + z\,|11\rangle\langle 00|
            + \overline{z}\,|00\rangle\langle 11| + |z|^2\,|11\rangle\langle 11|,\\
     H_s(\theta) &= -\sum_{\{p,q\}\in E} h_{p,q}\bigl(s e^{i\theta_{p,q}}\bigr).
    \end{aligned}
    $$
    
    Here $h_{p,q}(z)$ acts by $h(z)$ on qubits $p,q$ and by the identity on every other qubit. Let $\mathcal{H}_{\mathrm{odd}}$ be the span of the computational basis vectors $|x\rangle$ for which $x\in\{0,1\}^{V}$ has an odd number of ones. The interaction preserves this subspace.
    
    Does the equality $\lambda_2(H_s(\theta))=\lambda_{\min}(H_s(\theta)|_{\mathcal{H}_{\mathrm{odd}}})$ hold for every such $G$, $s$, and $\theta$? Here $\lambda_2$ is the second smallest eigenvalue, counted with multiplicity.

## Source or original work

    Benjamin Wong, Sergey Bravyi, David Gosset, and Yinchen Liu, Lee-Yang tensors and Hamiltonian complexity, arXiv:2602.03605v1 (2026), DOI 10.48550/arXiv.2602.03605. §5.6, p. 26, Eq. (77) and the open question immediately before Numerical Study 3, specifically the extension of Conjecture 2 from §5.5, p. 24. The odd-weight subspace is described in §5.5, p. 23.

## Definitions and assumptions

    Each edge contributes one term. Lean indexes the vertices by $\mathrm{Fin}\,n$ and reads the angle for $\{p,q\}$ at the pair $p<q$. Real representatives give the same family as angles in $[0,2\pi)$ because $e^{i\theta}$ is $2\pi$-periodic.
