# AU MSc in Computer Engineering — Notes & Methodology

> 个人硕士课程笔记与跨课程方法论总结仓库（中英混排书稿风 LaTeX + 增量自动编译 PDF）。

---

## 📚 课程与方法论索引 / Index

所有自动编译生成的最新 PDF 均托管在 GitHub Release [`latest`](https://github.com/JaehaerysRL/au-msc-ce-notes/releases/tag/latest)：

| 类别 / 课程 | Slug | 学期 | 源码目录 | 最新 PDF 下载 |
| :--- | :--- | :--- | :--- | :--- |
| **MSc CE Methodology（方法论总纲）** | `methodology` | Cross-Semester | [`methodology/`](./methodology) | [methodology.pdf](https://github.com/JaehaerysRL/au-msc-ce-notes/releases/download/latest/methodology.pdf) |
| **Security and Privacy** | `security-and-privacy` | Semester 1 | [`courses/security-and-privacy/`](./courses/security-and-privacy) | [security-and-privacy.pdf](https://github.com/JaehaerysRL/au-msc-ce-notes/releases/download/latest/security-and-privacy.pdf) |
| **Advanced Virtual Reality** | `advanced-virtual-reality` | Semester 1 | [`courses/advanced-virtual-reality/`](./courses/advanced-virtual-reality) | [advanced-virtual-reality.pdf](https://github.com/JaehaerysRL/au-msc-ce-notes/releases/download/latest/advanced-virtual-reality.pdf) |
| **Research Methodology** | `research-methodology` | Semester 1 | [`courses/research-methodology/`](./courses/research-methodology) | [research-methodology.pdf](https://github.com/JaehaerysRL/au-msc-ce-notes/releases/download/latest/research-methodology.pdf) |
| **Deep Learning** | `deep-learning` | Semester 1 | [`courses/deep-learning/`](./courses/deep-learning) | [deep-learning.pdf](https://github.com/JaehaerysRL/au-msc-ce-notes/releases/download/latest/deep-learning.pdf) |
| **Software Engineering** | `software-engineering` | Semester 1 | [`courses/software-engineering/`](./courses/software-engineering) | [software-engineering.pdf](https://github.com/JaehaerysRL/au-msc-ce-notes/releases/download/latest/software-engineering.pdf) |

---

## 🗂️ 目录结构 / Repository Layout

```text
au-msc-ce-notes/
├── common/
│   └── preamble.tex              # 统一书稿样式、防大块留白设置、可换页表格与框体环境
├── bib/
│   └── references.bib            # 跨课程共享参考文献（BibLaTeX + Biber）
├── courses/                      # 按课程平铺（学期信息写在元数据与索引表中）
│   └── <course-slug>/
│       ├── main.tex              # 课程独立入口（ctexbook）
│       ├── sections/             # 章节拆分子文件
│       ├── figures/              # 图表 / TikZ 资源
│       └── code/                 # （可选）独立代码文件，不嵌入 LaTeX 正文
├── methodology/                  # 跨课程工程与研究方法论书稿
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

1. **中英混排（方案 A）**：正文以中文阐述直觉、推导脉络与方法论，专业术语、公式、图表标题保留英文或中英对照；引擎固定为 `XeLaTeX` + `ctexbook`（`fontset=fandol`，Windows 本地与 Linux CI 渲染一致）。
2. **避免大量留白**：
   - 全局已启用 `\raggedbottom`、紧凑章节间距与 `\allowdisplaybreaks[2]`。
   - **所有表格请直接使用 `longtblr`（来自 `tabularray`）或 `longtable`**，切勿套在 `\begin{table}...\end{table}` 浮动体中，以保证表格跨页时自动断页并重复表头。
   - 所有框体（`conceptbox`、`methodbox`、`insightbox`、`examplebox`）默认启用 `breakable`，跨页时自动断开。
3. **代码不进 LaTeX**：如某门课程需要保留实现代码，请放到对应课程目录下的 `code/` 子目录中，在笔记正文中仅概括设计思路或引用文件名。
4. **新增课程**：复制任意现有 `courses/<existing-slug>/` 文件夹为 `courses/<new-slug>/`，修改 `main.tex` 中的标题与学期元数据，并更新本 `README.md` 索引表即可（CI 会自动发现新目标）。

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
