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

#let difficulty(rank: 4) = {
  // rank should be between 1 and 5
  for i in range(rank) [
    ★
  ]
  for i in range(7 - rank) [
    ☆
  ]
}

#align(center)[#image("./Round.svg", width: 180pt)]

= Git与CMake技能
=== 难度 #difficulty(rank:6)
=== 受试人:肖嘉骏 | 负责人:施宇阳
\
#link("https://git-scm.com/")[#text(fill: blue)[Git官网]]
#link("https://cmake.org/")[#text(fill: blue)[CMake官网]]

- 了解 Ubuntu 或者其他 Linux 系统
- 为自己电脑安装Ubuntu20.04LTS,使用双系统而非虚拟机
- 了解 Shell 基本指令
- 学习Git的基础操作,包括克隆、分支管理、提交、推送和拉取 #link("https://learngitbranching.js.org/?locale=zh_CN")[#text(fill: blue)[用于学习Git的趣味交互网站]]
- 理解版本控制系统在软件开发中的重要性和使用场景
- 了解CMake的基础知识,特别是如何编写和使用CMakeLists.txt文件
- 熟悉常用的CMake命令和选项,理解其在编译项目中的作用
- 克隆名为"小觅相机"的Git仓库,并使用CMake进行编译出样例 #link("https://slightech.github.io/MYNT-EYE-D-SDK/build_linux.html)")[#text(fill: blue)[用户指南]] 
- 使用CMake生成构建文件(如Makefile或Visual Studio项目文件)
- 尝试构建和运行小觅相机项目,解决可能遇到的编译错误

在完成任务时:

- 确保在纯英文环境下进行操作,增进对英文文档的理解
- 深入阅读小觅相机项目的README和其他相关文档,确保理解项目结构和编译要求
- 每次操作前思考其目的,尝试理解每个步骤背后的原理
- 小觅相机样例编译仅能无障碍地在Ubuntu16.04上通过,在20.04上编译会遇到障碍导致编译失败,本任务中需要你尝试定位与解决此问题使得其在Ubuntu20.04上成功编译。
- 编译完成后,前往实验室获得相机用于测试。

= 前置知识
#align(center)[
  #block(width: 400pt)[
    #table(
      columns: (auto, 1fr),
      table.hline(start: 0, stroke: outerweight),
      table.header([*知识技能*], [*描述*]),
      table.hline(start: 0, stroke: innerweight),
      [Git], table.cell(align: left)[分布式版本控制系统,用于跟踪文件变更及协作开发。],
      [CMake], table.cell(align: left)[跨平台的生成系统,用于管理软件构建过程,生成本地化构建文件。],
      [编译器], table.cell(align: left)[将高级语言代码转换为机器码或字节码的程序,如GCC或Clang。],
      [Build System], table.cell(align: left)[构建系统,负责将源代码编译成可执行程序或库文件,支持自动化构建流程。],
      table.hline(start: 0, stroke: outerweight)
    )
  ]
]

= 检查形式
#align(center)[现场检查,展示Git仓库克隆和CMake编译的全过程,回答相关问题,演示构建后的程序]

= 截止日期
#align(center)[请在#text(fill: red)[11月25日]前联系团队以完成进度汇报]