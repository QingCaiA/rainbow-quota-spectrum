# 查新与贡献边界

核对日期为 2026 年 12 月 13 日。包括证明完成后对题名、术语组合、独立变量及公开定理的复查。日期按 arXiv 首次提交、讲义署期或项目固定版本分别标记。

## 结论

在下列能读取的范围内，未找到以相同量词给出所有 $d\ge4$ 的 $1+1/d$ 次幂实现、$7/6$ 固定图、任意底图接等深双臂的三种量级分类，或本文整块单色上界与长臂根集下界的配对定理。没有据此认定全球优先权、首次形式化或外部同行评审。一般有理指数实现、任意退化度二图的完整分类仍未由本工作解决。分母问题来自本系列追问，不能说原作者逐字提出了它。

## 原题与独立前身

| 首次日期与来源 | 实际覆盖范围 |
|---|---|
| 2019-03-11，[Gyárfás、Pálvölgyi、Patkós、Wales](https://arxiv.org/abs/1903.04380) | 彩虹三角形规避下的颜色分布问题 |
| 2019-10-30，[Feffer、Fu、Yan](https://arxiv.org/abs/1910.13623) | 三角形上下界改进。使用不同大小的配额已有前身 |
| 2023-03-19，[Yan 单作](https://arxiv.org/abs/2303.10748) | 三角形工作，后来撤回并入合著稿。不能算另一份独立证明 |
| 署期 2023-05-19，[Yan 讲义末页](https://warwick.ac.uk/fac/sci/maths/people/staff/yan/distribution_of_colours_in_rainbow_h-free_colourings.pdf#page=31) | 退化度二的量级问题。署期不能确定首次上线日。以下采用合著稿的一般简单图范围 |
| 2023-09-11，[Wu 与 Yan 的 arXiv 记录](https://arxiv.org/abs/2309.05606)，[原稿第 1 至 3 页](https://arxiv.org/pdf/2309.05606v1#page=2) | 定义 1.3 和问题 1.5。固定目标图、每个大阶数和每份有序非负整数配额，要求存在一种实现。所有目标边全局异色。引理 1.4 给出子图反单调性。定理 1.9 给退化度二的通界。本文未重新认领这些问题或通界 |
| 同稿 [定理 2.1](https://arxiv.org/pdf/2309.05606v1#page=3) | 任意固定树在每个色类占边总数充分小的比例时已可强迫，足以给出森林嵌入的定性步骤。本文另用已有的删层估计写成带显式常数的 Lean 版本。新的核心是让一个能避开任意固定禁表并供应长臂的点集达到使用这类定理所需的大小 |

## 与最接近的同系列结果逐项比较

下列均为 QingCaiA 的 2026 年 12 月 13 日系列固定版本，彼此有方法和代码继承关系。核对了提交、主张及有关证明和核验记录。本库实际复用内容列于[清单](verification/upstream.tsv)，核对了直接上游 136 个核验输入的摘要与固定源码树。未将同系列复核当作外部证据。

| 来源 | 已有结果及与本文的差异 |
|---|---|
| [rainbow-cone-trees，5447fd8](https://github.com/QingCaiA/rainbow-cone-trees/tree/5447fd8bfdf435a73db15936f04dc81cf409de5e) 与 [rainbow-two-tree-orders，50e6d74](https://github.com/QingCaiA/rainbow-two-tree-orders/tree/50e6d74f98c8a4d3db984a2d5ae6671891903315) | $5/4$ 已有明确 2-树实例，完整 2-树分类还包含 $4/3$ 和线性档。本文 $r=1$ 的偶数分母结果将 $5/4$ 安放在新的图族，不主张新增该量级 |
| [rainbow-loose-paths，a0b6204](https://github.com/QingCaiA/rainbow-loose-paths/tree/a0b620428e1d7535c18b69866ccc5b30df1cf04c) 与 [rainbow-long-chains，0877003](https://github.com/QingCaiA/rainbow-long-chains/tree/0877003a3e5f5ca456f42eb518d28d2305a2a0be) | 四、五片松链同为 $6/5$，六片达 $8/7$。五片给出 $7/6$ 的候选已被排除。本文改用三处各有两条两片臂的根与两条桥 |
| [rainbow-coherent-cores，556e2ba](https://github.com/QingCaiA/rainbow-coherent-cores/tree/556e2bab3cccbe0bee821fff1ee0ef7c1fad3c63) | 对三角形强制点、全部诱导边和其中的三角形边已有区分。本文用三角形邻接迭代筛点，再对全部幸存点的诱导边施加单色限制 |
| [rainbow-chain-recursion，8c17040](https://github.com/QingCaiA/rainbow-chain-recursion/tree/8c1704040448424f5b90110119cc6fc97934f4d6) | 递归宽度、单色预付、整笔支付及任意固定深度单链上界。正文正方形是这个支付系统的变体，保留其整笔支付引理。新指数来自多一级宽度、正方形核、最后一次检验的对象与独立下界 |
| [rainbow-triangle-ranks，ba40547](https://github.com/QingCaiA/rainbow-triangle-ranks/tree/ba405479f99763a5127a010591df27fe6e59de1a) | 已有全部奇数分母 $2r+1$、无穷分离、松链不交并的部分分类、持久核线性判据、任意固定禁表的秩和跨组计数。直接继承奇数档的困难向量。新下界把平方根作为删点单位，改用 $r$ 个色组和一批可重复延伸的根，先预留整片森林的点色。奇数档推广到最多一条底边及多条共根臂。严格比值极限属于量级定理的直接推论 |
| [rainbow-chain-powers，d378cb3](https://github.com/QingCaiA/rainbow-chain-powers/tree/d378cb33c6f7399b12588b2a2a6b40470295a789)，[删点区间](https://github.com/QingCaiA/rainbow-chain-powers/blob/d378cb33c6f7399b12588b2a2a6b40470295a789/Rainbow/Interval.lean)，[偶链组间冲突](https://github.com/QingCaiA/rainbow-chain-powers/blob/d378cb33c6f7399b12588b2a2a6b40470295a789/Rainbow/Populations.lean#L157) | 同期互补工作。长 $2r$ 和 $2r+1$ 链的删点代价分别为 $k(k/n)^r$ 和 $k(k/n)^{r+1}$ 阶，限其规定区间。我们的删点数与前一个表达式在所用尺度相符。直接从删点后存在某条长链，不能认定某个预先选定根能避开任意禁色接臂。其证明中也有失败秩和大行冲突，方法有实质重叠。本次另行证明对任意固定禁表预算成立的供应点数量以及森林底边和臂的同时嵌入。未重复发布该删点代价定理 |

## 相邻但不同的问题

* [Sudakov、Volec，2015-04-23](https://arxiv.org/abs/1504.06176)涉及颜色重数限制下的正常或彩虹嵌入。我们在一批特选顶点上只嵌入森林，整体配额的最大色类可以大于顶点数。
* [Gallai–Ramsey 小树乘数问题，2023-09-15](https://arxiv.org/abs/2309.08370)另含单色目标。[友谊图的反 Ramsey 数，2024-11-13](https://arxiv.org/abs/2411.08475)和[不交三角形，2025-06-08](https://arxiv.org/abs/2506.07115)控制使用多少种颜色，不能直接给出每份配额可实现的起点。
* [随机图上的虹图规避熵，2026-08-05](https://arxiv.org/abs/2608.04845)与[避开彩虹团的染色计数，2026-09-19](https://arxiv.org/abs/2609.23179)的目标是统计染色。数量大不保证覆盖每一个有序配额向量。
* [给定长度的不交彩虹奇圈，2026-12-01](https://arxiv.org/abs/2612.12595)使用很高的最小颜色度条件。在这里 $k/n$ 可趋零。
* Google DeepMind 的 [formal-papers-2023 固定源码](https://github.com/google-deepmind/formal-papers-2023/tree/07aeb63067d9f2b6e2e31b0f56f66747f4ec7bfc/arxiv/2309.05606/Papers/arxiv_2309_05606) 已有原文的定义、退化度二通界和树嵌入。核对了 Defs、DegeneracyTwo 与 Trees 中的声明。未引入其源码，不声称首次形式化。

## 检索轨迹与局限

以英文题名、两位作者、arXiv 编号、定义和引用为起点，分别查询 colour distribution sequence、prescribed colour class sizes、edge multiplicities、rainbow H-free、Gallai、g(H,k)、2-degenerate、graph threshold、forest、loose triangle chains、triangle cactus、anti-Ramsey、rational exponents、7/6、rainbow quota、GitHub 和 Lean 等组合，另查了作者主页、原文前驱及代码。证明完成后复查了指数、三角形与森林底图、邻近模型的结果。

[OpenAlex 对应记录](https://openalex.org/W4386655748) 在本次读取中列出零条前向引用，按标识查询未得到额外论文。Semantic Scholar 接口返回 HTTP 429，部分网页和公开代码目录无法由搜索索引直接打开，对固定仓库改用 GitHub 官方接口及本地对应提交。前向覆盖不完整，未全面检索未公开成果、不同编号版本和付费库。未检出相同定理不足以证明没有先例。
