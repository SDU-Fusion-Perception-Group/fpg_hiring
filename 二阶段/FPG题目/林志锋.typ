#set page(paper: "a4", margin: (top: 10pt, x: 60pt, bottom: 40pt))
#set text(font: ("Noto Sans", "Noto Sans CJK SC", "Symbols Nerd Font"))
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

= UDP 网络鼹鼠 (UDP Hole Punching)
=== 难度 #difficulty(rank: 7)
=== 受试人:林志峰 | 负责人:肖家骏

#v(2em)

*考核素材*:

- 一台 Dedicated IPv4 VPS (42.120.20.31), 系统为 Debian 13, 密钥名为 _seckey_
- 一台 NAT VPS (165.245.176.225:23380), 系统为 Debian 13, 密钥名为 _natkey_

关于两台 VPS 的密钥，后续通过加密压缩发送给你, 密码为 _kZP7qTlOOSUtTQt0kH6X_, 压缩格式为 7z

*永远别把私钥放在任何社交媒体，公开代码库 (github)，即时通话软件 (qq, 微信), 邮件, 短信中传递；#text(fill: rgb("#8B0000"))[一旦发现，立刻取消考核资格]*

*永远别将私钥原文发给 AI 分析*

关于服务器安全泄漏的可能后果:

- #link(
    "https://hackernoon.com/keep-it-secret-keep-it-safe-how-we-find-secrets-in-your-code-before-the-bad-guys-do-yz5t336a",
  )[#text(fill: blue)[What happens after you accidentally leak secrets to a public code repository - Paul Price]]
- #link("https://trevorvaughan.dev")[#text(fill: blue)[Who's knocking?]]

#v(1em)

*考核任务*:

- 学习使用 ssh 协议控制服务器
- 学习 Linux 的基本知识，和基础的 Linux shell 命令
- 学习 Debian 发行版的基础知识
- 学习基础的网络知识, 编写协调内网穿透的程序
- 使用提供的公网 VPS (42.120.20.31) 部署协调程序
- 实现 #underline[校园网内的本机] 与 #underline[NAT VPS] 之间的 IPv4 UDP 打洞
- 双方必须能够直接、双向发送和接收 UDP 数据
- 不得使用流量中继 (Relay)
- 不限制编程语言、工具及第三方库的使用

#v(2em)


*相关学习/工具网址*：

- #link("https://tailscale.com/blog/how-nat-traversal-works")[#text(fill: blue)[NAT 穿透的工作原理 - Tailscale]]
- #link("https://beej.us/guide/bgnet0/html/split/")[#text(fill: blue)[ Beej 的网络概念指南]]
- #link("https://www.youtube.com/watch?v=r2WZNaFyrbQ&list=PL6RdenZrxrw9inR-IJv-erlOKRHjymxMN")[#text(
    fill: blue,
  )[ Stanford CS144: 计算机网络 ]]
- #link("https://chromewebstore.google.com/detail/immersive-translate-ai-we/bpoadfkcbjbfhfodiogcnhhhpibjhbnh")[#text(
    fill: blue,
  )[ 沉浸式翻译 - Chrome 插件 - 你最好用它来阅读英文技术文章]]
- #link("https://www.wireshark.org/docs/wsug_html/")[#text(fill: blue)[ Wireshark - 最好的抓包和报文分析工具]]

英文博客 > 英文课程 > 中文博客 > 中文课程

#pagebreak()


= 前置知识
#align(center)[
  #block(width: 400pt)[
    #table(
      columns: (auto, 1fr),
      table.hline(start: 0, stroke: outerweight),
      table.header([*知识技能*], [*描述*]),
      table.hline(start: 0, stroke: innerweight),
      [TCP/IP 协议栈], table.cell(align: left)[能够了解报文是怎么封装的，以及：谁在内层，谁在外层？],
      [IPv4, NAT],
      table.cell(
        align: left,
      )[能够理解公网 IP 为什么稀缺，为什么 IPv4 地址已经耗尽，现代网络还能继续运行，为什么大多数网络设备都在 NAT 下],
      [TCP / UDP], table.cell(align: left)[能理解这两种传输层协议的基本区别，能理解端口、源地址和目的地址分别都是什么],
      [Socket], table.cell(align: left)[网络编程的基础，不学 Socket 基本无法进行网络编程],
      [Easy/Hard NAT], table.cell(align: left)[理解为什么有些 NAT 打洞起来很简单，有些 NAT 打洞起来很难],
      table.hline(start: 0, stroke: outerweight),
    )
  ]
]

= 检查形式
#align(
  center,
)[携带电脑前来实验室，展示双方的 Wireshark 抓包记录，证明任意数据通过双方的 NAT 公网端点直接传输，未经协调服务器转发，可使用任意数据进行传输，最好是 >2MB 的较大多媒体数据]

= 截止日期
#align(center)[请在#text(fill: red)[12月28日]前联系团队以完成进度汇报]

