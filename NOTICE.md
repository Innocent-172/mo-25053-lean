# 来源、署名与许可说明

本仓库独立归档该分类定理的 Lean 证明，不代表 Left to Solve 已接受或核验本证明。新增的数学形式化由 ChatGPT/Codex 按用户提供的分类及证明路线编写；本轮没有为这些新编文件另行指定公开许可证。

数学题目与自然语言证明来源：

- 发现题目的目录：[Left to Solve 的 mo-25053 条目](https://lefttosolve.com/p/mo-25053)。

- 原题：https://mathoverflow.net/questions/25053
- 已发布的更正题面提案：https://github.com/lefttosolve2/open-math-agents/issues/199128#issuecomment-7486432277
- 用户提供的自然语言分类与证明：https://github.com/lefttosolve2/open-math-agents/issues/199128#issuecomment-7485286533
- Conze–Lin 数学来源：https://www.numdam.org/articles/10.1214/11-AIHP468/

本包自行证明本题所需的局部谱条件到固定指示函数反例的后果；没有把 Conze–Lin 文献定理声明为公理，也没有声称形式化了该论文的一般强扫出定理。

第三方 Lean 源码：

1. **Mathlib**：固定提交 `0df444a360eaa60ab8c11dca51a86af692955474`，Lean 4.33.1。完整依赖许可副本位于 `Mathlib-LICENSE`。依赖本身通过锁定的 Lake 清单获取，本包不附带整套 Mathlib 源码或缓存。
2. **ATLAS 的逐点 Birkhoff 模块**：来自 `https://github.com/Deicyde/atlas-lean`，提交 `035e1808ca0c8983682b74153a02628d616d77ce`，路径 `MathlibExt/Dynamics/Ergodic/Birkhoff.lean`。原版权头为 “Copyright (c) Meta Platforms, Inc. and affiliates. All rights reserved.”，在模块化源码和单文件中均完整保留。

ATLAS 的完整原始许可位于 `ATLAS-LICENSE`，并逐字嵌入单文件 `Mo25053Complete.lean`。该文件包含 Apache 2.0 正文以及正文前关于机器学习用途的附加说明，因此不将其简写为无附加说明的标准 Apache-2.0。

ATLAS 上游原工具链是 Lean 4.35.0 / Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`。先前轮次已将所需模块适配到本题固定环境，保留原证明强度并实际编译和审计。本轮复用该适配，没有重新实现它。原始文件、精确差异和 SHA-256 记录分别保留在完整复现包的下列路径（本仓库以合并后的单文件交付）：

- `provenance/ATLAS-Birkhoff.original.lean`
- `provenance/ATLAS-Birkhoff.patch`
- `provenance/ATLAS.json`

此前对该上游提交根目录的只读检查未发现根目录 NOTICE 文件。以上说明和完整许可均随本包保留，不替代上游许可正文。
