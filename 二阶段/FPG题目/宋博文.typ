#set page(paper: "a4", margin: (top: 10pt, x: 90pt, bottom: 40pt))
#set text(font: ("Georgia", "Songti SC"))
#import "@preview/showybox:2.0.3": showybox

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

= 技能:Fusion 360
=== 难度 #difficuty(rank: 3)
=== 受试人 宋博文 | 负责人:陈明誉
\
Fusion 360是团队协同建模工作中常见的工具,团队成员协作建模完成了许多设计工作,同时,软件具备PCB设计功能,我们使用此工具完成了体感手套设计的全流程。





#link("https://www.autodesk.com/products/fusion-360/overview")[#text(fill: blue)[Autodesk - Fusion360]]

*要求:*

- 使用教育邮箱注册Autodesk账号,下载安装最新版Fusion36英文版
- 查阅Fusion360官方英文文档与教程视频,学习使用Fusion360
- 掌握建模设计(要求精通)、绑定、动画、渲染
- 了解Fusion360支持的文件格式以及尝试团队协作功能
- 附件 #showybox(stroke: fuchsia
)[`Plate_base.f3d   Plate_top.f3d   motor&propeller.f3z   pillar.f3d`]分别为飞行器底板、顶板、电机+桨叶、立柱,你需要*重新绘制顶板与底板(抄板)*,并与电机桨叶完成绑定,两层板间由立柱连接支撑。
最终效果应如图所示:

#align(center)[#image("UAV.png",width: 60pt)]

= 前置知识
#align(center)[
  #block(width: 400pt)[
    #table(
      columns: (auto, 1fr),
      table.hline(start: 0, stroke: outerweight),
      table.header([*知识技能*], [*描述*]),
      table.hline(start: 0, stroke: innerweight),
      [Autodesk], table.cell(align: left)[ 一家提供计算机辅助设计(CAD)、三维设计和工程软件的公司,广泛应用于制造、建筑和娱乐行业。 ],
      [Fusion360], table.cell(align: left)[ Autodesk开发的一款集建模、仿真、制造和协作于一体的支持云端的3D CAD/CAM工具,适合产品设计和工程制造。 ],
      table.hline(start: 0, stroke: outerweight)
    )
  ]
]

= 检查形式
#align(center)[导出f3d/f3z模型文件,携带数据到团队实验室现场检查]
= 截止日期
#align(center)[请在#text(fill: red)[11月20日]前联系团队以完成检查]