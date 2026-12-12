# Gayrard’s Conjecture 1.4 on the classification of odd mixed memories in Hopfield networks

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

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

# Lean4Human Proof Workspace

**English** · [简体中文](#简体中文)

Use this template to host one mathematical proposition `P`. The target registry starts empty. A maintainer registers the source, its exact location and the Lean statement. Contributors can then submit a proof of either `P` or `¬ P`. To see which versions of the Books template and the Mathesis layer are installed, run `./tbook template status` from the repository root.

Browse the Lean4Human problem catalog. [English catalog](https://lean4human.org/en/problems) · [简体中文题库](https://lean4human.org/zh/problems)

## Set up a workspace

The template already contains the proof workflows and pinned Lean environment. If you used **Use this template** to create a repository, bind the empty registry and both tool configuration files to its repository name before registering a target. Then check the installed layout from the repository root. [Instance setup](PROJECT.md#merge-rules-for-proof-prs) · [How to register a proposition](lean/PROPOSITION.md)

```sh
bash docs/layer-mathesis/mathesis check --layout-only
```

The layout check reads `lean/targets.json`. With an empty registry, it reports `workspace-installed` and `research_ready: false`. Proof submissions open once the maintainer registers the target and marks it ready. The proposition is undecided while there is no verified solution, including after a failed build. A verified proof of the proposition gives `proved`. A verified proof of its negation gives `disproved`.

A proof can opt into the official trureturing library. The proof workflow resolves the version requested in the solution. [Choose an upstream version](lean/PROOF_SUBMISSION.md#use-a-theorem-from-trureturing)

## Try the examples

- Copy the Mathesis LaTeX manuscript to your writing directory and supply your authors, statement and references. [Sample manuscript](docs/layer-mathesis/manuscript/note.tex)
- With Lean installed, run `lake exe cache get && lake build Solution` inside `lean/demo/` to compile a proof of the binomial square identity for all integers. The demo is a standalone practice exercise. [Demo statement](lean/demo/Target.lean) · [Worked proof](lean/demo/Solution.lean)

## Submit a proof

1. Find the ready target ID and source location in `lean/targets.json`. Read the exact proposition in `lean/targets/<id>/Target.lean`.
2. To prepare a local editor workspace, run `bash docs/layer-mathesis/mathesis harness paper-prepare . <id>` from the repository root, using the registered ID.
3. Import `Target` in `lean/proofs/<id>/Solution.lean`. To prove the proposition, declare `wishpool_solution : wishpool_target_prop`. To disprove it, declare `wishpool_disproof : ¬ wishpool_target_prop`. If you have a counterexample, use it to derive the negation in Lean. Place any helper modules under `lean/proofs/<id>/Modules/`.
4. Enable Actions in your fork and push the branch containing your solution and helpers. In your fork’s Actions tab, open the **Paper target contribution** run for the commit you pushed and check the **Fork proof precheck** job. Once it passes for your latest commit, open a pull request against `main`. If you opened one early, close it and open a new PR from the same branch. You can also reopen the original PR to keep its discussion. Read **Mathesis paper proof** on the current PR commit. Open the linked run to see the original proof receipt. In a Lean4Human topic, the portal records whether Lean verified the proposition or its negation.

For a worked submission and the repository's branch and PR conventions, see the [proof submission guide](lean/PROOF_SUBMISSION.md) and [contributing guide](PROJECT.md#contributing). Contributors confirm CC BY 4.0 for original proof contributions in the PR body. [Content contribution terms](PROJECT.md#content-contribution-terms)

In a Lean4Human topic repository, the first verified proof or disproof merged into protected `main` settles the proposition. Lean4Human permanently records the author's GitHub identity in its ledger using the account's immutable numeric ID, and the author becomes the topic maintainer. After that merge, only the first author or users with write, maintain, or admin access to the topic repository may submit CI-verified updates. Lean4Human automatically closes PRs targeting `main` from other authors. [Attribution and merge rules](https://github.com/the-omega-institute/lean4human/issues/133)

Learn how Lean4Human verifies and credits proofs, and see who contributed the first accepted solutions. [Lean4Human Story](https://lean4human.org/en/story) · [Community Honors Leaderboard](https://lean4human.org/en/leaderboard)

Link the GitHub account you use to submit proofs to see your first accepted solutions and later verified PRs under **My verified solutions**. [Account](https://lean4human.org/en/account)

To correct credit for a proof or disproof, select **Report an attribution error on GitHub (public)** on its problem page.

In the A008365 example, the maintainer registered Detlefs's conjecture and a contributor used 17 as a counterexample. The solution-only PR received a `disproved` receipt. GitHub blocked a separate PR that also changed the target. [Registered proposition](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/2) · [Verified disproof](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/4) · [Rejected target change](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/5)

## 简体中文

[English](#lean4human-proof-workspace) · **简体中文**

这个模板为每个下游项目接收一个命题 `P`。模板自带空的目标登记表。创建项目后，维护者提交命题原文、出处和 Lean 陈述，贡献者可以用 Lean 证明 `P` 或 `¬ P`。克隆后，在仓库根目录用 `./tbook template status` 查看书库和 Mathesis 两层的安装状态。

可在 Lean4Human 题库浏览命题。[简体中文题库](https://lean4human.org/zh/problems) · [English catalog](https://lean4human.org/en/problems)

### 初始化与本地检查

模板已包含证明工作流和固定版本的 Lean 环境。手动从模板建仓后，先将空的命题登记表和两份工具配置绑定到新仓，再从仓库根目录检查布局。[实例初始化](PROJECT.md#命题-pr-的合并规则) · [命题准备指南](lean/PROPOSITION.md)

```sh
bash docs/layer-mathesis/mathesis check --layout-only
```

布局检查读取 `lean/targets.json`。登记表为空时，安装报告为 `workspace-installed`、`research_ready: false`。维护者登记并开放唯一命题后才接受证明。登记后，解答可以暂空，结论为待定。Lean 验证原命题后记为成立（`proved`），验证同一命题的否定后记为不成立（`disproved`）。编译失败时仍为待定。

解答可以按需启用 trureturing 官方库。证明工作流在验证本次提交时解析解答指定的版本。[选择上游版本](lean/PROOF_SUBMISSION.md#使用-trureturing-定理)

### 本地样稿与 Lean demo

- `docs/layer-mathesis/manuscript/note.tex` 是 Mathesis 的 LaTeX 样稿。复制到自己的写作目录，填写实际作者、陈述和参考文献。
- `lean/demo/` 是初始化安装的独立 Lean 练习。已安装 Lean 的贡献者可以在该目录运行 `lake exe cache get && lake build Solution`，编译对任意整数成立的完全平方公式。这个练习的命题与解答只用于演示。[命题](lean/demo/Target.lean) · [解答](lean/demo/Solution.lean)

### 提交证明

1. 从 `lean/targets.json` 找到已开放的命题 ID 与原文定位，并阅读 `lean/targets/<id>/Target.lean`。
2. 可在仓库根目录运行 `bash docs/layer-mathesis/mathesis harness paper-prepare . <id>` 生成供编辑器使用的 Lake 工作区。将 `<id>` 换成登记表中的 ID。
3. 在 `lean/proofs/<id>/Solution.lean` 导入 `Target`，选择一个方向。证明原命题时声明 `wishpool_solution : wishpool_target_prop`，否证时声明 `wishpool_disproof : ¬ wishpool_target_prop`。给出反例时，用它推出原命题的否定。需要辅助模块时放在 `lean/proofs/<id>/Modules/`。
4. 在自己的 fork 启用 Actions，推送只包含解答及辅助模块的分支。在 fork 的 Actions 页面打开本次提交的 **Paper target contribution** 运行，确认最新提交的 **Fork proof precheck** 通过后，向题仓的 `main` 发起 PR。如果已经提前开了 PR，关闭后从同一分支新开一个即可。想保留讨论，也可以重新打开原 PR。查看当前提交的 **Mathesis paper proof** 检查结果。打开对应运行可查看原始回执。在 Lean4Human 题仓中，门户记录 Lean 验证的是原命题还是其否定。

具体示例见 [Mathesis 解答提交指南](lean/PROOF_SUBMISSION.md)。提交人在 PR 正文确认对原创证明贡献采用 CC BY 4.0。[内容共创协议](PROJECT.md#内容共创协议) · [贡献与协作规范](CONTRIBUTING.md)

在 Lean4Human 题仓中，首个通过验证并合入受保护 `main` 分支的证明或否证确定命题的结论。Lean4Human 用作者 GitHub 账号不可变的数字 ID 将其身份永久记入账本，作者成为题仓维护者。此后，只有首证作者或拥有该题仓 `write`、`maintain` 或 `admin` 权限的用户可以提交经 CI 验证的更新。Lean4Human 会自动关闭其他作者发往 `main` 的 PR。[署名与合并规则](https://github.com/the-omega-institute/lean4human/issues/133)

了解 Lean4Human 如何核验证明和记录署名，也可以查看首证贡献者。[Lean4Human 的故事](https://lean4human.org/zh/story) · [社区荣誉榜](https://lean4human.org/zh/leaderboard)

绑定提交证明时使用的 GitHub 账户，即可在「我的已验证解答」中查看获接纳的首解和后续通过验证的 PR。[用户中心](https://lean4human.org/zh/account)

如需更正证明或否证的署名，请在对应题页选择「向 GitHub 公开反馈署名错误」。

A008365 示例先固定 Detlefs 猜想，再用 17 构造反例。只提交解答的 PR 得到了 `disproved` 回执；另一条 PR 同时改动了目标文件，GitHub 阻止了合并。[登记命题](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/2) · [提交否证](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/4) · [拒绝改题](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/5)
