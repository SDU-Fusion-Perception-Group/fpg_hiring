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

#align(center)[#image("../Round.svg", width: 180pt)]

= Shell入门
=== 难度 #difficuty(rank: 3)
=== 受试人 | 负责人：吴建豪
\
#link("https://en.wikipedia.org/wiki/Unix_shell")[#text(fill: blue)[WIKIPEDIA - Unix shells]]
(若无法打开此网页，请自行解决)




在本任务过程中，请尝试深刻理解你执行的每一个操作背后对应了何种机制。
= 前置知识
#align(center)[
  #block(width: 400pt)[
    #table(
      columns: (auto, 1fr),
      table.hline(start: 0, stroke: outerweight),
      table.header([*知识技能*], [*描述*]),
      table.hline(start: 0, stroke: innerweight),
      [ ], table.cell(align: left)[ Complete it ],
      [ ], table.cell(align: left)[ Complete it ],
      [ ], table.cell(align: left)[ Complete it ],
      [ ], table.cell(align: left)[ Complete it ],
      [ ], table.cell(align: left)[ Complete it ],

      [键盘], table.cell(align: left)[熟悉CLI界面快捷键，尤其Meta键的定义；对于87键以上的键盘，请确保熟悉键盘上每一个按键的作用],
      table.hline(start: 0, stroke: outerweight)
    )
  ]
]

= 检查形式
#align(center)[现场检查，使用现场提供的电脑，操作终端完成要求的命令。]
= 截止日期
#align(center)[请在#text(fill: red)[11月24日]前联系团队以完成检查]