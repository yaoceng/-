# 中文 LaTeX 论文模板

可复用的中文 LaTeX 论文写作工作区。每次以本文件夹为基础新建 VS Code 会话即可开始一篇全新论文。

## 快速开始

1. 在 VS Code 中打开此文件夹。
2. 编辑 `main.tex`，将 `TODO` 占位内容替换为你的论文内容。
3. 运行构建任务 **`Build LaTeX PDF`**（`Ctrl+Shift+B`），或双击 `build.bat`。
4. 编译成功后自动打开 `main.pdf` 预览。

## 与 Copilot 协作生成论文

你可以直接告诉 Copilot 你的论文主题和要求，让 AI 帮你生成 `main.tex`：

> **"帮我写一篇关于 XXX 的中文论文，要求包含摘要、引言、方法论、结果分析、结论和参考文献"**

Copilot 会按以下工作流处理：

1. 确定论文标题、摘要、章节结构、参考文献格式、是否需要图片或公式
2. 生成完整的 `main.tex` 内容（包含中文环境、数学公式、图表等元素）
3. 若主题明确就直接围绕主题写正文；若主题不明确则先给出默认论文框架

**技术约束（已内建在模板中）：**

- 中文排版使用 `ctex` 宏包，适合课程论文 / 学术论文版式
- 使用 `xelatex` 编译两遍（不使用 `latexmk`），确保交叉引用和目录稳定
- 图片占位使用 `\IfFileExists` 处理缺失图片，避免编译失败
- 编译脚本 `build.bat` 执行两遍 `xelatex`，成功后自动打开 PDF，失败时提示错误
- 输出为可直接保存的完整文件，不添加无关的项目结构或说明

## 编译方式

| 方式 | 操作 |
|------|------|
| VS Code 任务 | `Ctrl+Shift+B` → 选择 `Build LaTeX PDF` |
| 命令行 | 双击根目录的 `build.bat` |
| 清理辅助文件 | `Ctrl+Shift+P` → `Tasks: Run Task` → `Clean LaTeX Aux Files` |

编译引擎为 **XeLaTeX**（基于 MiKTeX），自动执行两次编译以生成目录和交叉引用。

## 文件结构

```
论文/
├── main.tex              ← 论文主文件（从这里开始写）
├── build.bat             ← 一键编译脚本
├── restore.ps1           ← 恢复干净模板脚本（备选方案）
├── .gitignore            ← 排除编译产物
├── README.md             ← 本文件
├── .git/                 ← Git 仓库（隐藏）
├── _template/            ← 干净模板备份（请勿修改）
│   └── main.tex
├── images/               ← 图片目录
│   └── example-image.tex ← TikZ 绘图示例（可选参考）
└── .vscode/
    ├── settings.json     ← LaTeX Workshop 配置
    └── tasks.json        ─ VS Code 构建任务
```

## 版本控制（Git）

本模板已初始化 Git 仓库并提交了干净模板的初始快照。

### 常用命令

| 场景 | 命令 |
|------|------|
| **开始新论文** | `git checkout .` — 丢弃所有修改，回到初始模板 |
| **保存当前进度** | `git add -A && git commit -m "写了某节"` |
| **查看修改记录** | `git log --oneline` |
| **查看改了什么** | `git diff` |

### 开始新论文

写完一篇论文后，想写下一篇时：

```powershell
git checkout .         # 丢弃所有修改，回到初始模板
git clean -fd          # 删除 untracked 文件（如旧图片）
```

或对 Copilot 说 **"恢复干净模板"**，我会帮你执行。

### 备选方案（无 Git 时）

```powershell
.\restore.ps1
```

从 `_template/main.tex` 恢复空白模板并清理编译产物。

## 模板功能

`main.tex` 预置了以下开箱即用的配置：

- **中文支持**：`ctex` 宏包，章节编号为一、二、...格式
- **数学环境**：`amsmath` / `amssymb` / `amsthm`
- **定理环境**：定义（definition）、定理（theorem），可按需添加引理、命题等
- **插图**：`graphicx`，图片放入 `images/` 后用 `\includegraphics` 引用
- **页眉页脚**：`fancyhdr`，页眉显示论文标题，页脚显示页码
- **超链接**：`hyperref`，目录和引用可点击跳转
- **页面布局**：A4 纸，2.5cm 页边距，1.5 倍行距

## 写新论文的步骤

1. 运行 `git checkout .` 或 `.\restore.ps1` 清理上次残留
2. 编辑 `main.tex`（或让 Copilot 帮你生成内容），修改标题、摘要、关键词、章节内容、参考文献
3. 将论文用到的图片放入 `images/` 目录
4. 编译并检查 PDF 输出
5. 反复修改、编译，直至完成

## 图片使用

```latex
% 放入 images/ 目录后引用
\includegraphics[width=0.7\linewidth]{images/your-image.png}

% 支持 PNG、JPG、PDF 等格式
```

`images/example-image.tex` 是一个 TikZ 绘图示例，可作为参考或用 `\input` 引入。

## 自定义

- **添加宏包**：在 `main.tex` 导言区添加 `\usepackage{...}`
- **修改页边距**：调整 `\geometry{...}` 参数
- **修改行距**：调整 `\setstretch{...}` 值
- **添加定理环境**：取消注释 `main.tex` 中对应的 `\newtheorem` 行

## 注意事项

- 文件名和路径中避免使用中文和空格，防止编译问题
- 首次编译若缺少宏包，MiKTeX 会提示自动安装
- PDF 查看器已设为外部打开，避免 VS Code 内置 PDF 视图锁定文件

## 论文查错

可使用 `latex-review` 技能对完成的论文进行学术性错误和排版问题审查。在 Copilot Chat 中输入"检查论文"即可触发。
