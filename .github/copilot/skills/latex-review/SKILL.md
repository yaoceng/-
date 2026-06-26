---
name: latex-review
description: '审查中文 LaTeX 论文的学术性错误和排版问题，并给出修改计划。触发词：检查论文、审查论文、论文查错、LaTeX 审查、检查 LaTeX、review paper。完成后询问是否复制 PDF 到指定目录并重命名。'
argument-hint: '[论文主文件路径，默认 main.tex]'
---

# LaTeX 论文审查与交付

## 触发场景
- 用户要求检查/审查 LaTeX 论文
- 用户要求找出论文中的学术错误、排版问题
- 用户说"检查论文"、"审查论文"、"论文有问题吗"
- 对中文 LaTeX 论文（ctex）特别适用

## 审查流程

### 第一步：收集上下文
1. 用 Explore 子代理（thorough 级别）读取：
   - 所有 `.tex` 文件完整内容
   - `build.bat` / `Makefile` 等构建脚本
   - `README.md`（如有）
   - 检查是否存在 `.cls`、`.sty`、`.bib` 文件
2. 读取仓库记忆 `/memories/repo/` 了解项目配置

### 第二步：分类审查
按以下三类逐一审查，记录具体位置（节/行）：

**A. 学术性错误（最高优先级）**
- 物理/数学推导中的逻辑漏洞（如循环论证、隐藏假设）
- 核心概念缺少明确定义
- 历史事实、公式表述错误
- 推导步骤的前提条件未声明

**B. 排版与格式问题**
- 编译器错误/警告（运行 `xelatex` 检查）
- 图片路径/文件不存在
- 缺少必要宏包（hyperref 等）
- 中文标点混用、引号不匹配
- 数学符号排版不当（limits、overline 等）
- 参考文献格式不规范
- 行距、页边距不符合中文论文标准
- 缺少摘要标题、关键词

**C. 改进建议（非错误）**
- 缺少目录、PDF 书签
- 编号格式不符合中文学术规范
- 可添加定理/定义环境
- 可添加符号表
- 可改进页眉、脚注等细节

### 第三步：生成审查报告
以表格形式呈现，用 🔴🟠🟢 标记严重程度：
- 🔴 必须修正（学术逻辑错误）
- 🟠 建议修正（排版格式问题）
- 🟢 可选改进（锦上添花）

### 第四步：按用户指令修改
根据用户选择的修改项逐一编辑文件。
原则：
- 每次修改后确认编译通过（运行 `xelatex` 2-3 遍直到无 undefined references）
- 用 `get_errors` 确认无语法错误
- 修改顺序：先学术错误 → 再排版问题 → 最后改进建议

### 第五步：复查
修改完成后再次通读全文，检查：
1. 新修改是否引入新问题
2. 原有问题是否全部解决
3. 编译是否干净（0 error, 0 warning）

### 第六步：交付 PDF
1. 最终编译确认无误
2. 询问用户两个问题：
   - 是否将 PDF 复制到其他目录？
   - 复制后的文件名是什么？
3. 执行复制操作

## 常见问题模式速查

| 问题 | 检查要点 |
|------|---------|
| 循环论证 | 推导中是否把结论当作前提使用 |
| 隐函数假设 | 从 F(x,y)=0 解出 y=f(x) 是否声明了可解条件 |
| 极限排版 | 行内 `\lim` 应改为 `\lim\limits` |
| 均值符号 | `\bar{\epsilon}` 不如 `\overline{\epsilon}` 美观 |
| 中文行距 | `\setstretch{1.25}` 偏小，中文论文建议 1.5 |
| subsection 编号 | `.` 结尾在中文中怪异，建议 `（一）` 格式 |
| hyperref | 中文论文务必加载，提供 PDF 书签和超链接 |
| 图片路径 | `\includegraphics` 需确认文件存在且路径正确 |
| 英文书名 | `thebibliography` 中英文书名需 `\textit{}` |

## 常用修改模板

### 导言区增强
```latex
\usepackage{amsthm}
\usepackage[colorlinks=true,linkcolor=blue,citecolor=blue]{hyperref}
\theoremstyle{definition}
\newtheorem{definition}{定义}[section]
\theoremstyle{plain}
\newtheorem{theorem}{定理}[section]
\setstretch{1.5}
\renewcommand{\thesubsection}{（\chinese{subsection}）}
```

### 摘要与目录
```latex
\renewcommand{\abstractname}{\centering\zihao{4}\textbf{摘\quad 要}}
% ... abstract content ...
\noindent\textbf{关键词：}关键词1；关键词2；关键词3

\tableofcontents
\newpage
```

### 符号表
```latex
\section{符号表}
\begin{center}
\renewcommand{\arraystretch}{1.4}
\begin{tabular}{c|l}
\hline
\textbf{符号} & \textbf{物理含义} \\
\hline
$p$ & 系统压强 \\
$V$ & 系统体积 \\
\hline
\end{tabular}
\end{center}
```
