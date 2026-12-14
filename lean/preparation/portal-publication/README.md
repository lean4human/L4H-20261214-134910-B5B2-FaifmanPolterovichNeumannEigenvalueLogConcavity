# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Log-concavity of the first nonzero Neumann eigenvalue under positive definite deformations (Faifman–Polterovich, Question 5.5)

## Original statement

    Is it true that $t\mapsto\mu_1(P^t K)$ is log-concave, whenever $K$ is a convex body and $P$ positive definite?
    
    For every integer $n\ge 1$, every convex body $K\subseteq\mathbb{R}^n$, and every real symmetric positive definite $n\times n$ matrix $P$, does the following inequality hold for all $t_0,t_1\in\mathbb{R}$ and all $s\in[0,1]$?
    
    $$
    \log\mu_1(P^{(1-s)t_0+s t_1}K)\ge (1-s)\log\mu_1(P^{t_0}K)+s\log\mu_1(P^{t_1}K).
    $$

## Source or original work

    Dmitry Faifman and Iosif Polterovich, The Faber–Krahn position of convex bodies and Gaussian measure inequalities, arXiv:2607.21539v2 (5 August 2026), DOI 10.48550/arXiv.2607.21539. §5.3 “The first nonzero Neumann eigenvalue”, Question 5.5, printed and PDF p. 39.

## Definitions and assumptions

    A convex body is a compact convex set with nonempty interior. The determinant of $P$ may be any positive number, and $K$ may have any barycenter. Write $P=U\operatorname{diag}(d_i)U^{\mathsf{T}}$, with $U$ orthogonal and every $d_i>0$. For each $t\in\mathbb{R}$, the spectral power is $P^t=U\operatorname{diag}(d_i^t)U^{\mathsf{T}}$ and the deformed body is $P^t K=\{P^t x\mid x\in K\}$.
    
    For a convex body $L$, set $\Omega=\operatorname{int}(L)$. Then $\mu_1(L)$ is the smallest positive eigenvalue of $-\Delta$ on $\Omega$ with weak Neumann boundary conditions. Equivalently, using real-valued Sobolev functions, Lebesgue measure and the Euclidean norm of the weak gradient, its variational formula is
    
    $$
    \mu_1(L)=\inf_{\substack{u\in H^1(\Omega),\ \int_\Omega u\,dx=0\\\int_\Omega u^2\,dx>0}}\frac{\int_\Omega |\nabla u|_2^2\,dx}{\int_\Omega u^2\,dx}.
    $$
