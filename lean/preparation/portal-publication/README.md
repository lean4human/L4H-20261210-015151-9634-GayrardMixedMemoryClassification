# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Gayrard’s Conjecture 1.4 on the classification of odd mixed memories in Hopfield networks

## Original statement

    Let $(\Omega,\mathcal F,P)$ be a probability space with a doubly indexed, jointly independent family of fair signs $(\xi_i^\mu)_{i,\mu\ge1}$, and let $F\colon\mathbb R\to\mathbb R$ be smooth with $F'(x)>0$ for $x>0$. Fix a positive odd integer $n$ independently of the neuron count $N$, and let the number of patterns $M(N)$ be nondecreasing in $N$ and satisfy $M(N)\ge n$ at every size $N$. Take a deterministic sequence of mixture coefficients $m=(m_\mu)_{\mu\ge1}$ in $[-1,1]$, restricted to the first $M(N)$ coordinates at size $N$.
    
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
    For each retained composition the block vector repeats $\gamma^{(k)}$ on the corresponding block of length $n_k$ and is padded by zeros after the first $n$ coordinates to length $M(N)$. Include every permutation of the resulting $M(N)$ entries and multiply each entry by $\varepsilon_\mu^a$, with $\varepsilon_\mu\in\{-1,1\}$, where $a=1$ if $F'$ is odd and $a=2$ otherwise. These are the elements of $\mathcal M_{n,F}$ at size $N$.
    
    The Lean target uses zero-based natural-number indexing and coherent restrictions of the deterministic coefficients to each finite pattern count. The paper describes hierarchy vectors with $n$ nonzero entries, in the regime $M(N)\ge n$.

## Source attribution

Authors: Véronique Gayrard

Location: Section 1.2.1, printed and PDF page 6, Conjecture 1.4, following Theorem 1.2 and Proposition 1.3.

Véronique Gayrard proves the sufficient direction in Theorem 1.2 and states the equivalence in Conjecture 1.4. The Trureturing dossier gives a written counterexample to the necessary direction for quadratic activation equal to one half the square of its argument. The pattern count is always five and all five patterns are in the support. The coefficients are five eighths, three eighths twice, and one eighth twice. The strong law gives the required almost-sure overlap limits, and the largest coefficient exceeds the magnitude bound for the five-pattern hierarchy. The archived Lean theorem refutes the earlier statement with a broader domain for the pattern count.

Previous manuscript commit: `ce202b1c16df31706f0f35163d4a2a65b199d9f0`

## 中文题名

Gayrard 猜想 1.4：Hopfield 网络中奇数混合记忆的分类

## 中文题面

设 $(\Omega,\mathcal F,P)$ 为概率空间，$(\xi_i^\mu)_{i,\mu\ge1}$ 为一族联合独立、等概率取正负一的随机变量。设 $F\colon\mathbb R\to\mathbb R$ 为光滑函数，且对 $x>0$ 有 $F'(x)>0$。固定不依赖于神经元数 $N$ 的正奇数 $n$，模式数 $M(N)$ 随 $N$ 单调不减，且在每个规模 $N$ 下均满足 $M(N)\ge n$。取确定性的混合系数序列 $m=(m_\mu)_{\mu\ge1}$，其中各项属于 $[-1,1]$，在规模 $N$ 时取前 $M(N)$ 个坐标。

定义构型
$$
\xi_i^{(N)}(m)=\operatorname{sign}\!\left(\sum_{\mu=1}^{M(N)}\xi_i^\mu F'(m_\mu)\mathbf 1_{\{m_\mu\ne0\}}\right),\qquad 1\le i\le N.
$$
Gayrard 猜想，对上述任意选择，$\xi^{(N)}(m)$ 是定义 1.1 意义下的 $F$ 型 $n$ 混合记忆，当且仅当在每个规模 $N$ 下其系数向量都属于由有序分拆构造的集合 $\mathcal M_{n,F}$。此等价关系是否成立？

## 中文假设

随机符号可测并满足 $P(\xi_i^\mu=1)=P(\xi_i^\mu=-1)=1/2$。按式 (2.25) 约定 $\operatorname{sign}(0)=0$。

$n$ 混合记忆要求每个构型的坐标几乎必然属于 $\{-1,1\}$，并存在固定支撑集 $V$，其基数为 $n$，且在每个规模 $N$ 时均包含于可用的模式下标中。在可用下标中，$m_\mu\ne0$ 当且仅当 $\mu\in V$。对于每个 $\mu\in V$，归一化重叠几乎必然满足
$$
\lim_{N\to\infty}\frac1N\sum_{i=1}^N\xi_i^\mu\xi_i^{(N)}(m)=m_\mu.
$$
对任一在某个规模下可用且属于 $V$ 之外的下标 $\mu$，同一极限几乎必然为零。

定义 $\mathcal M_{n,F}$ 时，取正整数 $n$ 的有序分拆 $n=n_1+\cdots+n_\ell$，其中 $k<\ell$ 时 $n_k\ge2$ 且为偶数，$n_\ell$ 为奇数。令
$$
\alpha^{(a)}=2^{1-a}\binom{a-1}{\lfloor(a-1)/2\rfloor},\qquad
\gamma^{(k)}=\prod_{j=1}^k\alpha^{(n_j)}.
$$
只保留满足以下不等式组的分拆
$$
2F'(\gamma^{(k)})>\sum_{r=k+1}^{\ell}n_r F'(\gamma^{(r)}),\qquad 1\le k<\ell.
$$
对每个保留的分拆，构造分块向量，在长度为 $n_k$ 的第 $k$ 块上重复取值 $\gamma^{(k)}$，前 $n$ 个坐标之后补零，使向量长度为 $M(N)$。对得到的 $M(N)$ 个坐标进行任意排列，并将各项乘以 $\varepsilon_\mu^a$，其中 $\varepsilon_\mu\in\{-1,1\}$，若 $F'$ 为奇函数则 $a=1$，否则 $a=2$。这些向量构成规模 $N$ 时的 $\mathcal M_{n,F}$。

Lean 目标使用从零开始的自然数下标，并将同一确定性系数序列限制到各个有限的模式数。论文所描述的含恰好 $n$ 个非零项的层级向量对应 $M(N)\ge n$ 的情形。
