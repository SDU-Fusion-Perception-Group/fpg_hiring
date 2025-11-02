#set page(paper: "a4", margin: (top: 10pt, x: 60pt, bottom: 40pt))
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

= Linux 与 Shell入门
=== 难度 #difficuty(rank: 4)
=== 受试人：张毅 | 负责人：吴建豪
\
#link("https://zh.wikipedia.org/wiki/Linux")[#text(fill: blue)[WIKIPEDIA - Linux]]
(若无法打开此网页，请自行解决)

- 了解操作系统以及Linux的概念和历史
- 了解*Linux发行版*的概念、历史、趋势
- 理解操作系统在计算机 中启动的过程
- 为自己的电脑安装原生Linux发行版Ubuntu 20.04 LTS，即自行安装双系统
- 学习使用Ubuntu，尝试使用Ubuntu应对日常开发与生活用途
- 了解shell的基本概念以及历史，区分Terminal与Shell
- 了解多种不同的shell之间的区别
- 安装zsh，使用zsh执行基本的文件管理与编辑、系统命令等功能
- 尝试使用zsh插件与美化
- 尝试使用命令行模式Ubuntu完成基本编程开发任务
- 了解shell编程的概念，使用shell语言编写包含遍历逻辑的程序

在本任务过程中，应当保证全英文环境，仔细参阅每个工具或项目的官方英文文档。确保了解你接触的每一个概念在应用或科研中的作用和地位，尽力理解你执行的每一个操作背后的计算机机制，
= 前置知识
#align(center)[
  #block(width: 430pt)[
    #table(
      columns: (auto, 1fr),
      table.hline(start: 0, stroke: outerweight),
      table.header([*知识技能*], [*描述*]),
      table.hline(start: 0, stroke: innerweight),
      [Linux], table.cell(align: left)[ An open-source operating system kernel used in various distributions and environments. ],
      [Ubuntu], table.cell(align: left)[ A popular Linux distribution known for its user-friendliness and widespread community support. ],
      [Shells], table.cell(align: left)[ Command-line interfaces used to interact with the operating system, like Bash or Zsh. ],
      [Linux Distribution], table.cell(align: left)[ Different versions of Linux systems tailored for various use cases, such as Ubuntu, Fedora, or CentOS. ],
      [OS Booting], table.cell(align: left)[ The sequence of steps the operating system follows from powering on the machine to loading the user environment. ],
      [键盘], table.cell(align: left)[熟悉CLI界面快捷键，尤其Meta键的定义；对于87键以上的键盘，请确保熟悉键盘上每一个按键的作用],
      table.hline(start: 0, stroke: outerweight)
    )
  ]
]

= 检查形式
#align(center)[现场检查，完成基本知识问答，同时自带电脑，完成要求的任务和操作]
= 截止日期
#align(center)[请在#text(fill: red)[11月25日]前联系团队以完成检查]

