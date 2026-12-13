# 数学结论与 Lean 声明

[正文](PAPER.md) · [逐项打印与公理审计](Audit.lean) · [编译、重放与源文件哈希](verification/check.txt)

命名空间主要是 Rainbow.Spectrum，计数下界在 Rainbow.Ranks.EvenScale。没有列在下表的证明也在全库审计与重放范围内。表中每项链接都指向本库源码。

| 数学对象或环节 | 入口和范围 |
|---|---|
| 原问题 | [Graph.Copy 与 Graph.Universal](Rainbow/Graph.lean#L17)，[Matches](Rainbow/Simultaneous.lean#L11)，[Start 与 Law](Rainbow/Law92.lean#L13)。双向有序点对计无向边两次，目标边按交换端点取同一性 |
| 图的编码 | [Profile、vertices、Edge、Bounded、Twin、Full](Rainbow/Target96.lean)。私有点的第二坐标为正，底点为零。每条臂有指定根 |
| 定理 1 | [Profile.trichotomy、even、odd](Rainbow/Laws96.lean)，[Profile.cyclic](Rainbow/Target96.lean)，[unequal](Rainbow/Certificate96.lean)。少边情形只用一个双臂根。偶数分母允许只要求部分顶点有满长双臂 |
| 定理 2 | [geometry](Rainbow/Spectrum96.lean#L48)，[least](Rainbow/Spectrum96.lean#L64)，[fixed](Rainbow/Spectrum96.lean#L106)，[separation](Rainbow/Spectrum96.lean#L128)。先取分母再取颜色数。阈值为每个正颜色数的最小起点 |
| 27 点例子 | [six](Rainbow/Spectrum96.lean#L56) 与 [seven_sixths](Rainbow/Spectrum96.lean#L121)。[line、two、connected](Rainbow/Geometry96.lean) 检验简单路径底图、任意非空子集的低度点、非森林及连通性 |
| 定理 3 | [Deep、deepSet、Square.lock、upper](Rainbow/Lock96.lean) 和 [Certificate、certified](Rainbow/Certificate96.lean)。最后计入全部诱导边。只有上界检验不足以推出精确阶 |
| 正方形核 | [chooseSquareWidths、squarePlan](Rainbow/Square96.lean) 与 [squareRealization](Rainbow/Lock96.lean)。沿用 [payments](Rainbow/Batches.lean) 和 [build](Rainbow/Layers.lean)，两条核宽度相等 |
| 引理 4 | [Scale96](Rainbow/Scale96.lean)，[charge_room、stock_vector](Rainbow/Vector96.lean)，[round_order、stocks](Rainbow/Round96.lean)，[abundance、force](Rainbow/Abundance96.lean)。配额可实现且对任意实现都有效 |
| 计数输入与参数 | [crowd、Group.link](Rainbow/Crowd96.lean)，[team、root](Rainbow/Abundance96.lean)。既有 [makeBoard](Rainbow/Board92.lean)、[bounded](Rainbow/Mass92.lean)、[leftover](Rainbow/Extra92.lean)、[paired](Rainbow/Pairs92.lean) 都由本次构建编译重放 |
| 底图强迫 | [Forest、orientation、retained、forestCopy](Rainbow/Forest96.lean)。经 [core_loss](Rainbow/Peel.lean)、[fringe_layers](Rainbow/Fringe.lean) 统一放置，输入可以不连通 |
| 多根与多臂 | [pack、lab](Rainbow/Pack96.lean)，[Profile.join](Rainbow/Join96.lean)，[even_lower](Rainbow/Laws96.lean)。底点和底色先保留，各次延伸只释放当前根 |
| 删叶和旧档衔接 | [Twin.survive、deep_conflict](Rainbow/Target96.lean)，[survives、odd_conflict](Rainbow/Laws96.lean)。旧的 [PruneRank.upper](Rainbow/Upper92.lean) 和 [HubCore.linear](Rainbow/Linear92.lean) 分别控制奇数档和有核情形 |

原有数学定理、工具和本次的差异见[查新](PRIORITY.md)。证明依赖的源文件均在仓库内或锁定在 [Lake 清单](lake-manifest.json) 中。
