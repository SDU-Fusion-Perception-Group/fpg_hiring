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

#let difficuty(rank: int) = {
  // rank 在 1 - 5之间
  for i in range(rank) [
    ★
  ]
  for i in range(7 - rank) [
    ☆
  ]
}

#align(center)[#image("./Round.svg", width: 180pt)]

= Linux入门与ROS Noetic安装
=== 难度 #difficuty(rank: 4)
=== 受试人 安峙佳 | 负责人：吴建豪
\
*Part1*
- 了解操作系统以及Linux的概念和历史
- 了解*Linux发行版*的概念、历史、趋势
- 理解操作系统在计算机中启动的过程
- 为自己的电脑安装原生Linux发行版Ubuntu 20.04 LTS，即自行安装双系统
- 学习使用Ubuntu，尝试使用Ubuntu应对日常开发与生活用途
- 了解shell的基本概念以及历史，区分Terminal与Shell
- 自行完成网络代理

*Part2*
- 了解ROS系统的历史，以及不同版本之间的区别与机制
- 安装ROS Noetic版本
- 查阅catkin文档，深入理解此构建工具
- 使用Gezabo展示你完成的任意仿真
- 学会使用rqt

*在完成任务时：*
- 确保在纯英文环境下进行操作，增进对英文文档的理解
- 每次操作前思考其目的，尝试理解每个步骤背后的原理
- 熟悉你接触的每一个工具或项目的官方文档，遇到问题请尝试查阅官方文档。

= 前置知识
#align(center)[
  #block(width: 450pt)[
    #table(
      columns: (auto, 1fr),
      table.hline(start: 0, stroke: outerweight),
      table.header([*知识技能*], [*描述*]),
      table.hline(start: 0, stroke: innerweight),
      [Linux], table.cell(align: left)[ 一种开源的操作系统内核，被广泛应用于服务器、桌面和嵌入式系统。 ],
      [CLI & GUI], table.cell(align: left)[ 命令行界面（CLI）和图形用户界面（GUI），分别指通过命令行操作系统和通过图形界面进行交互的方式。 ],
      [ROS], table.cell(align: left)[ Robot Operating System是一套软件库和工具，帮助构建机器人应用程序。 ],
      [键盘], table.cell(align: left)[熟悉CLI界面快捷键，尤其Meta键的定义；对于87键以上的键盘，请确保熟悉键盘上每一个按键的作用],
      table.hline(start: 0, stroke: outerweight)
    )
  ]
]

= 检查形式
#align(center)[现场检查，完成基本知识问答，同时自带电脑，完成要求的任务和操作]
= 截止日期
#align(center)[请在#text(fill: red)[11月26日]前联系团队以完成检查]