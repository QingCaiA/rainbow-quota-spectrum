# 退化度二图的彩虹配额阈值谱

[中文论文与证明](PAPER.md) · [Lean 定理索引](CLAIMS.md) · [查新与边界](PRIORITY.md) · [核验日志](verification/check.txt) · [English](README.en.md)

本文用路径和三角形松链构造固定图，补齐了阈值指数 $1+1/d$ 中从六起的全部偶数分母。结合已有结果，对每个整数 $d\ge4$，都存在一个固定的连通图 $H_d$，其退化度恰为二，且
$$
g(H_d,k)=\Theta_d(k^{1+1/d}).
$$
若 $4\le d<e$，则 $g(H_e,k)/g(H_d,k)\to0$。[主定理](Rainbow/Spectrum96.lean#L106) · [分离极限](Rainbow/Spectrum96.lean#L128)

沿用 [Wu 与 Yan 的定义 1.3 与问题 1.5](https://arxiv.org/pdf/2309.05606v1#page=2)。先固定图 $H$。每个正整数 $k$ 给出一个最小起点 $N$，从这一起点开始，每个 $n\ge N$、每份总和为 $\binom n2$ 的有序非负整数向量，都能在 $K_n$ 中精确实现各色边数并避开彩虹 $H$。若无这样的起点，阈值为无穷。允许额外边，目标全部边全局异色。

## 底图结构与增长阶

取非空固定底图，每点接至少两条长度恰为 $r$ 的臂，可另接更短的臂。每条臂是仅相邻片共一点的三角形松链。固定 $r\ge2$ 时，有[三种情形](Rainbow/Laws96.lean#L120)。

| 底图 | 阈值的阶 |
|---|---|
| 含非空最小度二子图 | $k$ |
| 至多一条边 | $k^{1+1/(2r+1)}$ |
| 森林且至少两条边 | $k^{1+1/(2r+2)}$ |

最后一行还适用于 $r=1$。甚至只要求有两条底边的端点都各有两条满长臂，其余点可不挂臂，见 [unequal](Rainbow/Certificate96.lean)。一般图有[充分证书](Rainbow/Certificate96.lean)和[单侧上界](Rainbow/Lock96.lean)。

对给定 $d$ 令 $r=\lfloor(d-1)/2\rfloor$。偶数分母取三点路径，奇数分母取两点路径，每点恰接两条满长臂。以往已经有[松链的奇数分母](https://github.com/QingCaiA/rainbow-triangle-ranks/tree/ba405479f99763a5127a010591df27fe6e59de1a)和[分母四](https://github.com/QingCaiA/rainbow-cone-trees/tree/5447fd8bfdf435a73db15936f04dc81cf409de5e)。本次填入从六起的全部偶数分母。该系列仍未完成所有退化度二图或所有有理指数的分类。

## 指数 $7/6$ 的 27 点构造

画一条三点路径。在每个点上各接两条由两片三角形组成的松链，所有新点均私有。[图的大小与退化度](Rainbow/Spectrum96.lean#L56) · [双侧界](Rainbow/Spectrum96.lean#L121)

![左图为三点路径每点各接两条长二松链，右图为一次删叶后两条桥在上界实现中都被迫使用颜色 j](witness.svg)

单独的五片松链仍是 $6/5$ 阶。图中的两条桥都不属于三角形，最后却必须一起计算。上界使深处的整块顶点集单色。下界先强迫一批能避开禁点禁色、反复长出松链的根，足以在其上放置一片彩虹森林，再接出各条臂。

## 复现

使用 Lean 4.19.0（提交 6caaee842e94）、Python 3.12、Git 与 [九项外部依赖的固定版本](lake-manifest.json)。已有编译好的同版 Lake 包时在仓库根目录运行

~~~sh
python verify.py --packages /path/to/packages
python examples.py --check
python examples.py --denominator 6
~~~

也可以先用匹配工具链执行 `lake exe cache get`，再运行 `python verify.py`。加 `--record` 可在成功时更新日志。默认一次完成全套核验。开发时可用 `--await-final` 指定一个本地信号文件，先在空目录编译固定依赖，等信号出现后在同一进程中检查前缀源码摘要并继续。不在仓库中分发中间构建产物。

[verify.py](verify.py) 固定依赖提交、检查已跟踪改动、筛查证明源码并确认所有公开有名定理均列入 [Audit.lean](Audit.lean)。逐个模块单线程编译，警告按错误处理。144 个模块，含本轮 15 个证明模块。627 条公开具名定理和引理中，82 条在本轮模块。全库 2,805 个不同声明通过传递公理审计，只用到 propext、Quot.sound 和 Classical.choice。[Replay.lean](Replay.lean) 仅加载外部导入作为底层环境，再向内核提交所有项目声明，其中定理声明 2,246 个。三个重名生成定理的类型和证明项分别相同。重用锁定的外部包构建，未从源码重建整个 mathlib。[2,195 组诊断](EXPERIMENTS.md)不进入证明。

QingCaiA，2026 年 12 月 13 日。OpenAI Codex 参与研究、证明、形式化、脚本、核验和写作。代码 MIT，论文、图示和说明 CC BY 4.0。[署名及许可](NOTICE.md)。未投稿或经外部同行评审，不声称全球优先权或首次形式化。
