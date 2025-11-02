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

= 网络代理工具与Linux入门
=== 难度 #difficuty(rank: 4)
=== 受试人 杨清慧 | 负责人：吴建豪
\
*Part1*
- 了解Clash的定义以及Clash GUI(图形交互界面)工具系列
- #text(fill: blue)[#link("https://flzt.top/user/register?code=invited_by_1555778654tx")[点击此处以使用*机场*尝试代理服务]]
- 在个人电脑上上使用clash工具(具体自行选择)完成网络代理
- 学习此过程中计算网络相关知识，如IP、隧道、VPN、socket等
- 熟悉Clash GUI工具界面，对界面上的所有开关对应的功能都确保掌握

*Part2*
- 了解操作系统以及Linux的概念和历史
- 了解*Linux发行版*的概念、历史、趋势
- 理解操作系统在计算机中启动的过程
- 为自己的电脑安装原生Linux发行版Ubuntu 20.04 LTS，即自行安装双系统
- 学习使用Ubuntu，尝试使用Ubuntu应对日常开发与生活用途
- 了解shell的基本概念以及历史，区分Terminal与Shell
- 在Ubuntu命令行模式下使用Clash完成网络代理。

在本任务过程中，接触的软件应当保证全英文环境，仔细参阅每个工具或项目的官方英文文档。确保了解你接触的每一个概念，尽力理解执行的每一个操作背后的计算机机制，
= 前置知识
#align(center)[
  #block(width: 450pt)[
    #table(
      columns: (auto, 1fr),
      table.hline(start: 0, stroke: outerweight),
      table.header([*知识技能*], [*描述*]),
      table.hline(start: 0, stroke: innerweight),
      [网络代理器], table.cell(align: left)[ 用于在用户与互联网之间充当中介的服务器。],
      [VPN], table.cell(align: left)[ 虚拟专用网络，通过加密通道保护用户隐私并允许访问受地理限制的内容。 ],
      [Clash], table.cell(align: left)[ 一种支持多种代理协议的跨平台代理工具，通常用于网络加速和隐私保护。 ],
      [Linux], table.cell(align: left)[ 一种开源的操作系统内核，被广泛应用于服务器、桌面和嵌入式系统。 ],
      [CLI & GUI], table.cell(align: left)[ 命令行界面（CLI）和图形用户界面（GUI），分别指通过命令行操作系统和通过图形界面进行交互的方式。 ],

      [键盘], table.cell(align: left)[熟悉CLI界面快捷键，尤其Meta键的定义；对于87键以上的键盘，请确保熟悉键盘上每一个按键的作用],
      table.hline(start: 0, stroke: outerweight)
    )
  ]
]

= 检查形式
#align(center)[现场检查，完成基本知识问答，同时自带电脑，完成要求的任务和操作]
= 截止日期
#align(center)[请在#text(fill: red)[11月26日]前联系团队以完成检查]