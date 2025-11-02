#import "@preview/gentle-clues:1.2.0": *

#set text(font: ("Futura", "Source Han Serif SC", "Hack Nerd Font"))

#set page(height: 935pt, margin: (x: 30pt, top: 30pt, bottom: 30pt))

#set table(
  stroke: none,
  align: top + left,
  inset: .4em,
)

#align(center)[
  #text(size: 20pt)[= *纳新通知*]
  #text(size: 8pt)[= Fusion & Perception Group _Nov.2025_]
  #block(inset: -48pt)[#image("img/GroupLogo.svg", height: 170pt)]
]

// or a tip with custom title
#clue(
  title: grid(
    columns: (1fr, auto),
    [团队简介], [#text(fill: white)[Group Info]],
  ),
  icon: "\u{f4fd}",
  accent-color: gradient.linear(rgb("04b7c4"), rgb("2444dd")),
)[
  #grid(
    columns: (1fr, auto, auto),
    gutter: 5pt,
    grid.cell()[
      Fusion & Perception Group致力于围绕理工科的融合学科成果探索创造，包括无人机、智能机器人、计算机科学、电子信息技术、通讯技术、空间感知技术、体感技术、机械设计制造、化学、商科等多种领域。

      成员能力出众，获得国家级奖学金、优秀学生干部、优秀科研助理等诸多荣誉，来自低空学院四大系部以及法、商、艺术以及文传学院。

      得益于综合性与其他社团组织的紧密合作，团队参与竞赛广泛，包括但不限于：中国国际大学生创新创业大赛、挑战杯、软创、电赛、工训赛等A级比赛以及与领域相关的各类其他比赛，收获众多国家级省级奖项。\
    ],
    grid.cell()[#line(end: (0%, 14.85%), stroke: .5pt + gray)
    ],
    grid.cell(align: center, inset: 0pt)[
      #text(size: 15pt, weight: "black")[内容]
      \ 多学科融合探索
      \ 技能交流指导
      \ 竞赛指导与参与
      \ 实验场地与设备支持
      \ GPA提升指导
      \ 团队活动
      \ 软实力技能]
  )

]
#clue(
  title: grid(
    columns: (1fr, auto),
    [项目], [#text(fill: white)[Projects]],
  ),
  icon: "\u{f0674}",
  accent-color: gradient.linear(rgb("bbbbbb"), rgb("000000")),
)[
  团队同时维护多个长期项目以支持竞赛、科研或日常用途。
  #figure(
    table(
      columns: (10fr, 50fr, 10fr),
      table.header([*项目*], [*描述*], [*关键词*]),
      table.hline(start: 0, stroke: .5pt),
      [_AeroPointer/AeroVision_],[无人机无感交互系统，使用人体姿态和手势控制无人机精准运动，用于直接交互，正在完成感知技术与虚拟现实开发，由*飞行美学小组*维护。],[机器人学\ 计算机视觉],
      [_SenseGlove_],[用于机器人控制与数据收集的智能体感手套，能够检测手指关节弯曲、姿态和佩戴情况，具备UWB定位和动作反馈，由*体感设备小组*维护。],[嵌入式开发\ PCB设计\ ],
      [_CycloPilot_],[用于两轮载具自动驾驶的智能系统，具备自动避障、路径规划和平衡控制，集成了IMU、激光雷达、摄像头等传感器，并具备深度学习感知与导航决策，由*自动驾驶技术小组*维护。],[自动驾驶\ 现代控制\ 深度学习\ ],
      [_Aston Martin_],[携带机械臂与视觉惯导技术的四轮小车，用于测试与评估物品抓取、状态估计与三维建图等技术与功能],[机械设计\ 具身智能],
    ),
  )
  除上述项目外，团队制作或设计了许多产品或内容用于竞赛和科研，此处不再展示。
]

#clue(
  title: grid(
    columns: (1fr, auto),
    [加入之后], [#text(fill: white)[After Joining]],
  ),
  icon: "\u{f0008}",
  accent-color: gradient.linear(rgb("bbbbbb"), rgb("000000")),
)[
  - 学术与技能提升：在跨学科项目中获得实战经验，提升各领域的知识与技能。
  - 多样化竞赛机会：参与国家级、省级竞赛，提升竞赛能力并获得宝贵经验。
  - 专业指导与支持：获得来自团队与专家的竞赛与项目指导，并使用实验场地和设备支持。
  - 职业与网络拓展：与专家和团队成员建立联系，提升职业机会，获得荣誉与推荐。
  - 团队活动与个人成长：通过丰富的团队活动增强软技能，如沟通能力、领导力等，助力快速成长。
]

#clue(
  title: grid(
    columns: (1fr, auto),
    [加入我们], [#text(fill: white)[Join Us]],
  ),
  icon: "\u{ebdc}",
  accent-color: gradient.linear(rgb("ff533a"), rgb("f9281a")),
)[

  #align(center)[团队氛围积极且包容，需要*以兴趣为首位且自我驱动与探索力强大*的成员。]
  #table(
    columns: (1fr, 1fr),
    [#figure(numbering: none, image("./img/纳新群.png", width: 60pt), caption: "QQ纳新群")],
    [#figure(
        numbering: none,
        image("./img/问卷.png", width: 60pt),
        caption: "填写" + link("https://v.wjx.cn/vm/h1EOX9Q.aspx")[#text(fill: blue)[问卷]] + "以提交申请",
      )],
  )
]

// #text(fill: gray)[_created by typst_]
