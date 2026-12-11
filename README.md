# 中物院研究生院学位论文模板

## 编译

在 macOS 上安装 MacTeX，在 Windows 上安装 TeX Live。下面的命令适用于 TeX Live 2026。下载完整项目，在 `main.tex` 所在目录打开终端或 PowerShell，任选一种引擎编译。

| 引擎 | 命令 |
| --- | --- |
| XeLaTeX | `latexmk -xelatex main.tex` |
| LuaLaTeX | `latexmk -lualatex main.tex` |

生成的论文是 A4 幅面的 `main.pdf`，上边距为 3 cm，下、左、右边距均为 2.5 cm。`latexmk` 会自动运行 Biber 并更新引用和目录。如果使用编辑器手动编译，先用选定的引擎编译一次，再运行 `biber main`，最后用同一引擎编译两次。

若 macOS 上的 Biber 报 `extracting arm64 binary with lipo failed`，请使用表中的 `latexmk` 命令。仓库的 `.latexmkrc` 会从已安装的 Biber 提取本机架构版本到临时目录，供该次编译使用。

## 字体

请保留与 `main.tex` 同级的 `caep_fonts/` 目录。`fontset=none` 关闭 ctex 的系统字体预设，模板按文件名加载中英文字体，两个平台都免装这些字体。已有论文迁移到此版本时，请把 `fontset=none` 加到 `ctexbook` 的文档类选项中。

| 用途 | 字体 | 项目内的文件 |
| --- | --- | --- |
| 中文正文、`\songti` | 宋体 | `simsun.ttc` |
| `\heiti` | 黑体 | `simhei.ttf` |
| `\fangsong` | 仿宋 | `simfang.ttf` |
| `\kaishu` | 楷体 | `simkai.ttf` |
| 中文封面题名、四级标题、`\simkai` | 楷体_GB2312 | `GB2312.ttf` |
| 英文正文 | Times New Roman | `times.ttf`、`timesbd.ttf`、`timesi.ttf`、`timesbi.ttf` |
| 英文封面题名及其他无衬线英文 | Arial | `arial.ttf`、`arialbd.ttf`、`ariali.ttf`、`arialbi.ttf` |

两套英文字体均按常规、粗体、斜体、粗斜体的顺序列出。字体文件各自适用原厂许可。

中英混排可直接写 `\textbf{中文与 English}`，整段加粗可用 `{\bfseries ...}`。英文使用所属字体的粗体字形，中文在当前字体上加粗。在 `\textbf{\textit{中文与 English}}` 中，英文使用粗斜体，汉字保持直立粗体。

## 使用说明

- 参考文献放在文件`reference.bib`中, 如果搞不清楚模板的具体结构, 请不要改动这个文件的名字. 

- 按照学位论文要求, 脚注以文献的形式出现, 请参照模板中的例子进行编辑. 

- 编译如果出现问题, 可以看看`/packages/gscaepthesis.sty`文件中是否调用了与主文件中冲突的包。本模板已经默认加载了常用宏包，如：

```latex
\usepackage{graphicx} % 插图功能
\usepackage{bm} % 数学矢量用黑体
\usepackage{physics} % 物理常用符号
```

## 更新说明 2026-12-11

- 本次更新几乎由ChatGPT全权负责，发现问题请各位联系，我们共同把模板维护好，方便学弟学妹！
- 模板新增 LuaLaTeX 支持。现在可以在项目根目录运行 `latexmk -xelatex main.tex` 或 `latexmk -lualatex main.tex`，由 `latexmk` 自动调用 Biber 处理参考文献。
- 两种引擎都从 `caep_fonts/` 读取院里要求的中英文字体，仓库也补齐了仿宋字体文件。中英混排时，一条 `\textbf{中文与 English}` 就能给整段文字加粗。汉字在当前字体上加粗，英文使用 Times New Roman 或 Arial 自带的粗体字形。
- 模板明确指定 A4 纸张，上边距为 3 cm，下、左、右边距均为 2.5 cm。中文封面的长题名可以带下划线换行，声明页的签名栏也已调整到版心以内。
- 修正了目录中“参考文献”和“附录”的跳转位置。即使参考文献跨页，点击目录条目也会跳到参考文献首页。附录表格按所在附录重新编号，例如表 A.1、表 B.1。

**旧稿升级。** 请将新版 `caep_fonts/` 放在主文件旁，并在 `\documentclass` 的 `ctexbook` 选项中加入 `fontset=none`，让模板直接使用项目内的字体。

**本地编译验证。** 在 macOS 的 TeX Live 2026 环境中，两种引擎均通过了示例论文编译、字体和版面测试，生成的示例论文均为 33 页 A4。

## 更新说明 2025 - 05 - 12

- 增加命令`\displayudcinformation`, 见`main.tex`第17行. 注释掉这一行, 则不显示UDC, 反之亦然.

- 增加命令 `\displaythesistimedate` 见`main.tex`第56行. 如果要在封面最下面显示日期而非单独月份，请将这一行取消注释.

- 封面增加新的信息 `\degreedate`. 即学位授予时间. 如果要不显示学位授予时间，请注释掉`\displaydegreedate`

## 更新说明 2025 - 05 - 06

- 更新参考文献的超链接位置

- 加入参考文献不显示doi选项

- 现在带超链接的期刊会打印出[J]而非[J/OL]

- 参考文献显示全部作者(最多显示10个); 需要修改请查看`gscaepthesis.sty`文件第201行`maxnames=10`选项

- 封面等从奇数页开始

## 更新说明 2025 - 05 - 04

- 青年节快乐！

- 增加了双导师功能，使用方法见`main.tex` 32 到 34 行，需要的话请自行取消注释.

- 对封面的排版进行了修改和优化，现在`答辩委员会成员`一栏改为`评阅人`

- 支持 `评阅人` 分为两行

## 更新说明 2025 - 05 - 03

- 对附录的小节、图片、公式标号格式进行了修复

- 章节在偶数页结束时会加入空白页，以保证章节从奇数页开始

- 修复了摘要格式问题
  
  - 摘要首行缩进
  
  - 中文摘要超过一页时页码可能出错，现在已经修复

- 关键词末尾不再默认输出句号，需要自己加入

- 修复参考文献姓名格式冲突，现在编译不再报错

- 修改图标标题格式
  
  - 图标标题改为粗体，5号字
  
  - 标号分隔符从冒号改为空格

## 鸣谢：

- T. F. Cui 
- M. Z. Xing
- L. X. Cui

后续计划（挖坑）增加内容:

- 多文件独立编译

- 

email: zhairuoxun@126.com
