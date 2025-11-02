#set page(paper: "a4", margin: (top: 10pt, x: 90pt, bottom: 40pt))
#set text(font: ("Georgia", "Songti SC"))
#show heading: it => {
  align(center)[#it]
}

#set table(
  stroke: none,
  align: horizon,
  inset: .4em,
)
#let outerweight = (paint: black, thickness: 1pt)
#let innerweight = (paint: black, thickness: .7pt)

#let difficuty(rank: 3) = {
  // rank 在 1 - 5之间
  for i in range(rank) [
    ★
  ]
  for i in range(7 - rank) [
    ☆
  ]
}

#align(center)[#image("./Round.svg", width: 180pt)]

= 排版工具Typst
=== 难度 #difficuty(rank: 6)
=== 受试人 温云舒 | 负责人：吴建豪

\
团队核心文档与日常公告文件在2024年将均使用Typst完成，Typst是一个排版工具，相比Latex更加易于入门，Typst功能强大，无论是论文写作、乐谱制作、文档撰写均能完美胜任，团队纳新海报以及此文件均使用Typst生成，快速且简便。
\

#link("https://typst.app/")[#text(fill: blue)[typst.app 官方在线编辑器]]
#link("https://typst-doc-cn.github.io/guide/")[#text(fill: blue)[typst 小蓝书]]
#link("https://typst.app/docs/")[#text(fill: blue)[官方英文文档]]
\
typst非官方中文交流群：793548390 (建议加入)

*任务要求：*
- 了解排版语言的概念、优势
- 学会typst基本语法
- 探索#link("https://typst.app/universe/")[#text(fill: blue)[Typst Universe]]，了解Typst的模板以及包(Interesting)
- 学会typst样式修改以及set / show set / let等定义
- 使用VS-Code配置好typst工作流
- 使用typst将 "附件: `AeroPointer说明书.docx`" 重构为typst格式，此文件为第一版AeroPointer说明。

\
备注：学习Typst可能是你第一次接触用于排版的计算机语言，Typst在2023年上半年发布，因此简中互联网能搜到的资料极少，学习曲线会在一开始极为陡峭，请认真阅读*文档*(若为英文文档请勿翻译页面以造成混淆)，有疑问请联系社区以获得帮助，熟悉Typst预计花费15h+
= 前置知识
#align(center)[
  #block(width: 400pt)[
    #table(
      columns: (auto, 1fr),
      table.hline(start: 0, stroke: outerweight),
      table.header([*知识技能*], [*描述*]),
      table.hline(start: 0, stroke: innerweight),
      [排版语言], table.cell(align: left)[ 用于编排和布局文档内容的语言，常用于生成专业的学术、技术和出版物文档，如Latex和Typst。 ],
      [Latex], table.cell(align: left)[ 一种广泛用于学术和技术文档编排的排版系统，以其高质量的数学公式排版而著称。 ],
      [Typst], table.cell(align: left)[ 一种现代化的排版语言，旨在简化文档编写过程，同时提供直观且强大的排版功能。 ],
      table.hline(start: 0, stroke: outerweight)
    )
  ]
]

= 检查形式
#align(center)[现场检查，展示文档重构结果，并回答相关typst问题]
= 截止日期
#align(center)[请在#text(fill: red)[11月25日]前联系团队以完成检查]