# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Gayrard’s Conjecture 1.4 on the classification of odd mixed memories in Hopfield networks

## Original statement

    Let $(\Omega,\mathcal F,P)$ be a probability space with a doubly indexed, jointly independent family of fair signs $(\xi_i^\mu)_{i,\mu\ge1}$, and let $F\colon\mathbb R\to\mathbb R$ be smooth with $F'(x)>0$ for $x>0$. Fix a positive odd integer $n$ independently of the neuron count $N$, and let the number of patterns $M(N)$ be nondecreasing in $N$. Take a deterministic sequence of mixture coefficients $m=(m_\mu)_{\mu\ge1}$ in $[-1,1]$, restricted to the first $M(N)$ coordinates at size $N$.
    
    Define the configuration by
    $$
    \xi_i^{(N)}(m)=\operatorname{sign}\!\left(\sum_{\mu=1}^{M(N)}\xi_i^\mu F'(m_\mu)\mathbf 1_{\{m_\mu\ne0\}}\right),\qquad 1\le i\le N.
    $$
    Gayrard conjectures that, for all such choices, $\xi^{(N)}(m)$ is an $n$-mixed memory of type $F$ in the sense of Definition 1.1 if and only if its coefficient vector belongs to the composition-based set $\mathcal M_{n,F}$ at every size $N$. Does this equivalence hold?

## Source or original work

    Véronique Gayrard, Mixed memories in Hopfield networks, arXiv:2504.04879v2 (5 June 2026). §1.2.1, printed and PDF p. 6, Conjecture 1.4, immediately following Theorem 1.2 and Proposition 1.3. Definition 1.1 (p. 4) and Eqs. (1.9)–(1.16) (p. 5) define the two sides.

## Definitions and assumptions

    The fair signs are measurable and satisfy $P(\xi_i^\mu=1)=P(\xi_i^\mu=-1)=1/2$. Use the sign convention $\operatorname{sign}(0)=0$ from (2.25).
    
    An $n$-mixed memory requires that each configuration has coordinates in $\{-1,1\}$ almost surely and that a fixed support $V$ of cardinality $n$ is contained among the available pattern indices at every size $N$. Among those indices, $m_\mu\ne0$ holds exactly for $\mu\in V$. For each $\mu\in V$, the normalized overlap satisfies
    $$
    \lim_{N\to\infty}\frac1N\sum_{i=1}^N\xi_i^\mu\xi_i^{(N)}(m)=m_\mu\quad\text{almost surely}.
    $$
    For every index $\mu$ that is available at some size and lies outside $V$, the same limit equals zero almost surely.
    
    To define $\mathcal M_{n,F}$, take an ordered composition $n=n_1+\cdots+n_\ell$ into positive integers, with $n_k\ge2$ even for $k<\ell$ and $n_\ell$ odd. Set
    $$
    \alpha^{(a)}=2^{1-a}\binom{a-1}{\lfloor(a-1)/2\rfloor},\qquad
    \gamma^{(k)}=\prod_{j=1}^k\alpha^{(n_j)}.
    $$
    Retain only compositions satisfying
    $$
    2F'(\gamma^{(k)})>\sum_{r=k+1}^{\ell}n_r F'(\gamma^{(r)}),\qquad 1\le k<\ell.
    $$
    For each retained composition the block vector repeats $\gamma^{(k)}$ on a block of length $n_k$, is zero beyond the first $n$ coordinates, and is restricted to the available coordinates. Include every permutation of the resulting $M(N)$ entries and multiply each entry by $\varepsilon_\mu^a$, with $\varepsilon_\mu\in\{-1,1\}$, where $a=1$ if $F'$ is odd and $a=2$ otherwise. These are the elements of $\mathcal M_{n,F}$ at size $N$.
    
    The Lean target uses zero-based natural-number indexing and coherent restrictions of the deterministic coefficients to each finite pattern count. The paper describes hierarchy vectors with $n$ nonzero entries, in the regime $M(N)\ge n$.
