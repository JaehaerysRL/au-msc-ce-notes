# AU MSc in Computer Engineering — Notes & Methodology

> 个人硕士课程笔记与跨课程方法论总结仓库（中英混排书稿风 LaTeX + 增量自动编译 PDF，共 **6 册 · 42 章 · 185 页**）。

---

## 📚 课程与方法论总览 / Complete Navigation Index

所有自动编译生成的最新 PDF 均托管在 GitHub Release [`latest`](https://github.com/JaehaerysRL/au-msc-ce-notes/releases/tag/latest)：

| 类别 / 课程 | Slug | 状态 | 章节 / 页数 | 源码目录 | 最新 PDF 下载 |
| :--- | :--- | :---: | :---: | :--- | :--- |
| **MSc CE Methodology（跨课程元方法论总纲）** | `methodology` | ✅ | 5 章 · 14 页 | [`methodology/`](./methodology) | [methodology.pdf](https://github.com/JaehaerysRL/au-msc-ce-notes/releases/download/latest/methodology.pdf) |
| **Security and Privacy** | `security-and-privacy` | ✅ | 7 章 · 36 页 | [`courses/security-and-privacy/`](./courses/security-and-privacy) | [security-and-privacy.pdf](https://github.com/JaehaerysRL/au-msc-ce-notes/releases/download/latest/security-and-privacy.pdf) |
| **Software Engineering** | `software-engineering` | ✅ | 7 章 · 29 页 | [`courses/software-engineering/`](./courses/software-engineering) | [software-engineering.pdf](https://github.com/JaehaerysRL/au-msc-ce-notes/releases/download/latest/software-engineering.pdf) |
| **Research Methodology** | `research-methodology` | ✅ | 7 章 · 28 页 | [`courses/research-methodology/`](./courses/research-methodology) | [research-methodology.pdf](https://github.com/JaehaerysRL/au-msc-ce-notes/releases/download/latest/research-methodology.pdf) |
| **Deep Learning** | `deep-learning` | ✅ | 9 章 · 50 页 | [`courses/deep-learning/`](./courses/deep-learning) | [deep-learning.pdf](https://github.com/JaehaerysRL/au-msc-ce-notes/releases/download/latest/deep-learning.pdf) |
| **Advanced Virtual Reality** | `advanced-virtual-reality` | ✅ | 7 章 · 28 页 | [`courses/advanced-virtual-reality/`](./courses/advanced-virtual-reality) | [advanced-virtual-reality.pdf](https://github.com/JaehaerysRL/au-msc-ce-notes/releases/download/latest/advanced-virtual-reality.pdf) |

---

## 🧭 各册核心内容速览 / Volume Highlights

- **[MSc CE Methodology（14 页）](https://github.com/JaehaerysRL/au-msc-ce-notes/releases/download/latest/methodology.pdf)**：贯通五门课程，凝练**能力五边形认识论**与**七大跨课程工程/科研元定律**（现实取证与双锚定、窄契约与可逆边缘、诚实失效状态与纵深防御、验证成为 AI 时代核心瓶颈、反泄漏与反循环论证、以人为本约束），并附可用于后续研发与硕士论文的**五阶段通用实战手册**。
- **[Security and Privacy（36 页）](https://github.com/JaehaerysRL/au-msc-ce-notes/releases/download/latest/security-and-privacy.pdf)**：覆盖 Risk Leverage 与 STRIDE 威胁建模、纵深防御与零信任微分段、IAM 访问控制矩阵（RBAC/ABAC）与现代认证（OAuth2/OIDC/FIDO2）、现代密码原语与安全协议工程、隐私工程与 PETs（$k$-Anonymity / 差分隐私 / Mixnets），以及安全治理与可用性。
- **[Software Engineering（29 页）](https://github.com/JaehaerysRL/au-msc-ce-notes/releases/download/latest/software-engineering.pdf)**：梳理过程模型与 Scrum/XP 敏捷实践、RE/NFR 架构权衡与 C4 建模、软件演化与可审计复用（GPL 洁净室流程）、黑盒/白盒与 CI 测试金字塔、非功能/安全测试与敏捷项目管理，并包含匿名化的桌面端邮件客户端项目 **RainbowMail** 架构决策（ADR）与 AI 辅助开发验证复盘。
- **[Research Methodology（28 页）](https://github.com/JaehaerysRL/au-msc-ce-notes/releases/download/latest/research-methodology.pdf)**：从科研哲学、PICOC+ 与结构化研究设计出发，系统覆盖 **PRISMA 2020** 双轨流程与 **SEGRESS** 二次研究指南、三大实证方法（实验/案例/调查）与 Cook & Campbell 四类效度威胁、测量尺度与参数/非参数假设检验、科研数据可视化规范、**科学与技术研究伦理（NENT 24 条准则、丹麦高校良好科研传播七原则、PRV 四大知识产权与 AI/VR Ethics-by-Design）**，以及硕士论文六章闭环结构与 LO1–LO3 映射。
- **[Deep Learning（50 页）](https://github.com/JaehaerysRL/au-msc-ce-notes/releases/download/latest/deep-learning.pdf)**：整合课程讲义、*Dive into Deep Learning* 数学推导与 PyTorch/NumPy 工程实践，覆盖自动微分与张量步长内存模型、AdamW 解耦优化与正则消融、现代视觉主干与目标检测/语义分割、迁移/LoRA/多任务/基础模型、AE/VAE/GAN/Diffusion、RNN/Attention/RoPE/**S4/Mamba/xLSTM/TimesFM**/Modern NLP、RL/DQN/Policy Gradient、HPO (ASHA) 与 PyTorch 分布式/排错清单，以及周度实验（W1–W10）与作业 1–2（昆虫数据集、五臂螺旋、一维强噪声波形端检测）全复盘。
- **[Advanced Virtual Reality（28 页）](https://github.com/JaehaerysRL/au-msc-ce-notes/releases/download/latest/advanced-virtual-reality.pdf)**：聚焦面向 Meta Quest 3 的生物自适应 VR——生理信号基石（ECG/HRV vs. Wearable EEG）、纯 5V 电池隔离树莓派/PiEEG 与无阻塞 `LSL4Unity` 并发管线、Feature Contract 与双门控轻量 AI、用户研究设计（规避循环论证、按人统计、五类故障注入），以及对齐最终项目报告的大作业 **Calm Beats Storm（心定雪停）**深度复盘（54 条 ADR 演进轨迹、PhysioNet 与 31 ms 延迟基准、市电混叠转折与双路 HR 共识门禁、数学可达性校核、破解“挫败放大环”与“永不惩罚用户”核心洞见）。

---

## 🗂️ 目录结构 / Repository Layout

```text
au-msc-ce-notes/
├── common/
│   └── preamble.tex              # 统一书稿样式、防大块留白设置、可换页表格与框体环境
├── bib/
│   └── references.bib            # 跨课程共享参考文献（BibLaTeX + Biber）
├── courses/                      # 按课程平铺（学期信息写在元数据与索引表中）
│   ├── security-and-privacy/     # SP2026F（7 章 · 36 页）
│   ├── software-engineering/     # SE2026F（7 章 · 29 页）
│   ├── research-methodology/     # RM2026F（7 章 · 28 页）
│   ├── deep-learning/            # DL2026F（9 章 · 50 页）
│   └── advanced-virtual-reality/ # AVR2026F（7 章 · 28 页）
├── methodology/                  # 跨课程工程与研究方法论总纲（5 章 · 14 页）
│   ├── main.tex
│   ├── sections/
│   └── figures/
├── scripts/
│   └── build.ps1                 # 本地一键构建脚本
├── .github/workflows/
│   └── build-pdfs.yml            # 增量编译 CI（改哪门编哪门）并更新 latest Release
├── .latexmkrc                    # 统一输出至各目标下的 build/ 目录
├── .gitignore
└── README.md
```

---

## ✍️ 写作与排版约定 / Authoring Conventions

1. **中英混排**：正文以中文阐述直觉、推导脉络与方法论，专业术语、公式、图表标题保留英文或中英对照；引擎固定为 `XeLaTeX` + `ctexbook`（`fontset=fandol`，Windows 本地与 Linux CI 渲染一致）。
2. **避免大量留白**：
   - 全局已启用 `\raggedbottom`、紧凑章节间距与 `\allowdisplaybreaks[2]`。
   - **所有表格直接使用 `longtblr`（来自 `tabularray`）或 `longtable`**，不套在 `\begin{table}...\end{table}` 浮动体中，保证跨页时自动断页并重复表头。
   - 所有框体（`conceptbox`、`methodbox`、`insightbox`、`examplebox`）默认启用 `breakable`，跨页自动断开。
3. **代码不进 LaTeX**：笔记中仅抽象架构思路、数学推导、契约与实验取舍，不堆砌源码实现；若需保留代码，统一置于对应目录下的 `code/` 子目录。
4. **隐私与脱敏底线**：公开仓库严禁写入任何个人本地路径、真实个人姓名、学号或私密链接，所有课程项目与用户数据复盘均采用完全脱敏及统计汇总表述。

---

## 🛠️ 本地构建与增量 CI / Local Build & Incremental CI

### 本地构建（PowerShell）

```powershell
# 构建单门课程或方法论
.\scripts\build.ps1 deep-learning
.\scripts\build.ps1 methodology

# 仅构建当前有本地修改的目标（若修改了 common/、bib/ 或 .latexmkrc 则全量构建）
.\scripts\build.ps1 -Changed

# 全量构建所有目标，输出统一复制到 dist/<slug>.pdf
.\scripts\build.ps1 -All

# 清理 build/ 与 dist/
.\scripts\build.ps1 -Clean
```

### GitHub Actions 增量构建策略

推送至 `main` 分支后，[`.github/workflows/build-pdfs.yml`](./.github/workflows/build-pdfs.yml) 会对比变更文件列表：
- 仅修改 `courses/<slug>/` 或 `methodology/`：只重新编译发生改动的对应 PDF，其余目标跳过编译。
- 修改共享文件（`common/`、`bib/`、`.latexmkrc` 或 workflow 本身）：自动全量重编全部 PDF。
- 仅修改 `README.md`、`scripts/` 或其他非 LaTeX 文件：跳过全部编译。
- 编译产物通过 `gh release upload latest ... --clobber` 增量覆盖到滚动 Release `latest`，未重编的 PDF 保持不变。也可以在 GitHub Actions 页面手动触发 `workflow_dispatch` 指定单个 `target` 或 `all`。
