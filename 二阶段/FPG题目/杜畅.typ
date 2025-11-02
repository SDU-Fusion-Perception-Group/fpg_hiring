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

= 嵌入式开发：烧录与调试
=== 难度 #difficuty(rank: 3)
=== 受试人 杜畅| 负责人：吴建豪
\
#link("https://openocd.org/")[#text(fill: blue)[Open On-Chip Debugger]]

- 了解嵌入式开发过程中烧录与调试的机制
- 理解并区分串口、JTAG/SWD、ISP、USB烧录、网络烧录 这几种技术
- 尝试使用STLINK对STM32完成*调试*工作
- 学会STM32 CUBEIDE 或 VS-Code Platformio 开发工具之一，尝试将以往项目迁移至此结构。
- 尝试深入理解你使用嵌入式开发IDE的烧录机制
- 安装并学会使用openocd，使用openocd完成烧录

在本任务过程中，接触的软件应当保证全英文环境，仔细参阅每个工具或项目的*官方英文文档*。确保了解你接触的每一个概念，尽力理解执行的每一个操作背后的计算机机制，
= 前置知识
#align(center)[
  #block(width: 400pt)[
    #table(
      columns: (auto, 1fr),
      table.hline(start: 0, stroke: outerweight),
      table.header([*知识技能*], [*描述*]),
      table.hline(start: 0, stroke: innerweight),
      [IDE], table.cell(align: left)[ 集成开发环境（Integrated Development Environment），为程序开发提供编辑、编译和调试等综合功能的软件应用。 ],
      [STM32 CUDEIDE], table.cell(align: left)[ 基于Eclipse的STM32微控制器开发环境，提供项目管理、代码编辑和调试工具。 ],
      [Platformio], table.cell(align: left)[ 一个跨平台的嵌入式系统代码构建工具和IDE，兼容多种微控制器平台，提供库管理和调试支持。 ],
      [Openocd], table.cell(align: left)[ 开放芯片调试器（Open On-Chip Debugger），开源工具，提供嵌入式系统的调试、在系统编程和边界扫描测试功能。 ],
      table.hline(start: 0, stroke: outerweight)
    )
  ]
]

= 检查形式
#align(center)[现场检查，完成基本知识问答，同时自带电脑，完成要求的任务和操作]
= 截止日期
#align(center)[请在#text(fill: red)[11月22日]前联系团队以完成检查]