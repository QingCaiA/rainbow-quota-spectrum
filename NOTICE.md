# 许可与归属

QingCaiA　·　2026 年 12 月 13 日。OpenAI Codex 参与研究、证明、形式化、核验、测试、查新和写作。未经独立同行评审。

* 代码、脚本、配置和 Lean 源码按 [MIT](LICENSE) 授权，保留 QingCaiA 的原许可全文和版权声明。
* 论文、图示、查新、说明、索引与实验说明按 [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) 授权。请注明 QingCaiA、[来源](https://github.com/QingCaiA/rainbow-quota-spectrum)、许可证与所作修改。[法律文本](https://creativecommons.org/licenses/by/4.0/legalcode.zh-hans)。
* 未随库分发工具链、外部依赖的编译产物、外部论文或第三方形式化源码。引用作品归原作者所有。

## 固定来源和修改

本库复用 [QingCaiA/rainbow-triangle-ranks 的固定提交 ba40547](https://github.com/QingCaiA/rainbow-triangle-ranks/tree/ba405479f99763a5127a010591df27fe6e59de1a)，[上游许可证](https://github.com/QingCaiA/rainbow-triangle-ranks/blob/ba405479f99763a5127a010591df27fe6e59de1a/LICENSE) 与本库相同。该版本的 [NOTICE](https://github.com/QingCaiA/rainbow-triangle-ranks/blob/ba405479f99763a5127a010591df27fe6e59de1a/NOTICE.md) 列出早期来源及各段许可。[精确文件与 SHA-256](verification/upstream.tsv) 包括 128 个证明模块及七项未改动的重放、许可和配置文件。采用证明所需的导入闭包，不引入无关项目文件。

带 96 后缀的文件组成本文的发展。Square 从 Widths 改用正方形核和新宽度序列，Lock 改写 Upper92 的作用对象，Scale、Vector、Round 和 Crowd 分别改写 Params92、Quota92、Round92、Count92 及 Bridge92 中的参数与估计。Abundance 使用 Teams92 与 Summit92 中取组、比较秩的思路。Forest 特化 EmbedGraph 的附点步骤，复用 Fringe 的逐层嵌入。Pack、Join 改写 Pack92 和 Union92 中的集合合并与编号，加入预指定共享根和全部底色的排除。Laws、Spectrum 的阈值与极限写法沿用 Law92、Results92。verify.py 和 Audit.lean 据上游同名文件调整，更新入口、声明清单和分阶段构建。数学差异见[查新](PRIORITY.md)。


## 外部依赖

| Dependency | License at the version used |
|---|---|
| Lean 4.19.0 | [Apache 2.0](https://github.com/leanprover/lean4/blob/v4.19.0/LICENSE) and [bundled notices](https://github.com/leanprover/lean4/blob/v4.19.0/LICENSES) |
| mathlib | [Apache 2.0](https://github.com/leanprover-community/mathlib4/blob/c44e0c8ee63ca166450922a373c7409c5d26b00b/LICENSE) |
| plausible | [Apache 2.0](https://github.com/leanprover-community/plausible/blob/77e08eddc486491d7b9e470926b3dbe50319451a/LICENSE) |
| LeanSearchClient | [Apache 2.0](https://github.com/leanprover-community/LeanSearchClient/blob/25078369972d295301f5a1e53c3e5850cf6d9d4c/LICENSE) |
| importGraph | [Apache 2.0](https://github.com/leanprover-community/import-graph/blob/e6a9f0f5ee3ccf7443a0070f92b62f8db12ae82b/LICENSE) |
| ProofWidgets | [Apache 2.0](https://github.com/leanprover-community/ProofWidgets4/blob/c4919189477c3221e6a204008998b0d724f49904/LICENSE) |
| aesop | [Apache 2.0](https://github.com/leanprover-community/aesop/blob/5d50b08dedd7d69b3d9b3176e0d58a23af228884/LICENSE) |
| Qq | [Apache 2.0](https://github.com/leanprover-community/quote4/blob/fa4f7f15d97591a9cf3aa7724ba371c7fc6dda02/LICENSE) |
| batteries | [Apache 2.0](https://github.com/leanprover-community/batteries/blob/f5d04a9c4973d401c8c92500711518f7c656f034/LICENSE) |
| Cli | [MIT](https://github.com/leanprover/lean4-cli/blob/02dbd02bc00ec4916e99b04b2245b30200e200d0/LICENSE) |

