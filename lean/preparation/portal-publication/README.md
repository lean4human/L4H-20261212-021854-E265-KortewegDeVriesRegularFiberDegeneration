# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Degeneration of regular fibers in the complex region of the Korteweg–de Vries reduction

## Original statement

    For every critical point $p\in U$, determine how nearby regular fibers degenerate as their values approach $\Phi(p)$. Describe the whole nearby fibers in $X$ and their intersections with $U$, using their subspace topologies.
    
    Establish the following family model. There is an open neighborhood $V$ of $\Phi(p)$ and a homeomorphism $\beta\colon V\to D$ to an open disk $D\subset\mathbb C$ centered at zero, with $\beta(\Phi(p))=0$. The only critical point in $\Phi^{-1}(V)$ is $p$. For each of the two domains $\Phi^{-1}(V)$ and $\Phi^{-1}(V)\cap U$, construct a homeomorphism $H$ to
    $$
    Y_D=\{(u,v)\in\mathbb C^2:uv\in D\}.
    $$
    Require $H(p)=(0,0)$ and $\mu\circ H=\beta\circ\Phi$ on that domain, where $\mu(u,v)=uv$. For each $s\in D\setminus\{0\}$ the model fiber $uv=s$ is an open cylinder. Its circle $|u|=|v|=\sqrt{|s|}$ shrinks to the node as $s\to0$. The central fiber consists of two planes meeting at the node.

## Source or original work

    Alexey V. Bolsinov, Andrey Yu. Konyaev, and Vladimir S. Matveev. Research problems on relations of Integrable Systems, Liouville Foliations, and Nijenhuis Geometry. Preprint, November 2026. Section Four, subsection Two, complex case of the Korteweg–de Vries reduction, second sentence of Problem Twelve, page thirty.

## Definitions and assumptions

    Use real coordinates $p=(w,z,p_w,p_z)$ on $X=T^*\mathbb R^2$, and put $U=\{p\in X:w^2-4z<0\}$. In the Korteweg–de Vries reduction, take $m(\lambda)=1$ and let $c\in\mathbb R[\lambda]$ be monic of degree five. Set
    $$
    M=\begin{pmatrix}-w&1\\-z&0\end{pmatrix},\qquad
    Q_{w,z}(\lambda)=\lambda^2+w\lambda+z.
    $$
    The functions $g_1,g_2$ are given by $c(M)=g_1 M+g_2 I$, or equivalently by the remainder $c\bmod Q_{w,z}=g_1\lambda+g_2$. Define $\Phi=(h,f)\colon X\to\mathbb R^2$ by
    $$
    \begin{aligned}
    h&=\tfrac12(2p_wp_z+wp_z^2)+g_1,\\
    f&=\tfrac12(-p_w^2-2wp_wp_z+(z-w^2)p_z^2)-g_2.
    \end{aligned}
    $$
    The critical points referred to in the preceding problem are the points $p\in U$ with $\operatorname{rank}_{\mathbb R}d\Phi_p<2$. At a value $(E,J)$ the separation polynomial is $P_{E,J}(\lambda)=\lambda E-J-c(\lambda)$.
    
    The paper assumes five distinct real roots of $c$ in the real-case calculation and leaves the use of that hypothesis in the complex case implicit. The quantifier over real monic quintics includes that case.
