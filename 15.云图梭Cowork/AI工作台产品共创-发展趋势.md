---
title: "AI工作台产品共创"
source: "https://idoc.longfor.com/word/wG6DILXdKyfMzWG8wJ9Gmc53Y7Yq?rootOnlineVersionId="
author:
published:
created: 2026-04-02
description:
tags:
  - "clippings"
---
返回

## 一、 AI工作台发展趋势

<table><colgroup><col> <col> <col> <col> <col></colgroup><tbody><tr><td colspan="1" rowspan="1"><p>阶段</p></td><td colspan="1" rowspan="1"><p>2024年</p><p>AI副驾，指令式驱动</p><p>嵌入式UI增强</p></td><td colspan="1" rowspan="1"><p>2025</p><p>GenUI -按意图即时生成UI</p></td><td colspan="1" rowspan="1"><p>2025</p><p>Agent驱动</p><p>混合UI：LUI+GUI</p></td><td colspan="1" rowspan="1"><p>2026</p><p>CLI 化与 Agent OS-意图优先架构</p><p>Agent 的运行容器。</p><p>系统逻辑从“人操作 UI”变为“AI 调度 CLI/API“</p></td></tr><tr><td colspan="1" rowspan="1"><p>典型竞品</p></td><td colspan="1" rowspan="1"><div><br></div><p>微软copilot</p><img src="https://idoc.longfor.com/word/HN18KK2H6BG1ukn903Kv6GFncf3IBKhQ0y66O4y7vJ8.png"><p>钉钉</p><img src="https://idoc.longfor.com/word/4AqWNq-TPpPeyJfjep7mgTiNABeOZPMpGKptfbABd_A.png"></td><td colspan="1" rowspan="1"><p>飞书AIly</p><img src="https://idoc.longfor.com/word/VNHkY4qo7DSBblMjrP1EqniCq5DgsuJuoid1xoPygGg.png"> <img src="https://idoc.longfor.com/word/f8gw8RDU8R7Jt5vAE5b7QS8YJl0JLt_bO1UcbAMTV-Y.png"><p>google canvas、Claudecode</p></td><td colspan="1" rowspan="1"><p>钉钉 ONE</p><p>Agent驱动的工作信息流</p><img src="https://idoc.longfor.com/word/8qR3B6w_O6y8SN7LfB6OisqGGtfTVIbEdYWGOjFPbhE.png" width="305px" height="315px"></td><td colspan="1" rowspan="1"><p>钉钉-悟空 ，全面CLI开放</p><img src="https://idoc.longfor.com/word/Z_usOO4QGb4kDhfy_XDtP_NHxdUG_P0lWKSJpIU8LgQ.png" width="197px" height="127px"> <img src="https://idoc.longfor.com/word/3hMokK0ULYr9emhfaCjfLh5D0OO-xy3TPtR2B6fHIqc.png" width="58px" height="127px"><p>钉钉CLI 原生化改造 — "沟通即执行"</p><p>产品功能全面 CLI 命令行化，提供 10,000+ 可调用指令。悟空 Agent 直接通过标准化 CLI 指令调用钉钉现有能力——审批、文档、会议、消息等</p><div><ol><li>之后：悟空 Agent 直接通过标准化 CLI 指令调用钉钉现有能力——审批、文档、会议</li></ol></div><div><ol><li>Claude cowork、Workbuddy</li></ol></div></td></tr><tr><td colspan="1" rowspan="1"><p>用户意图特征</p></td><td colspan="1" rowspan="1"><p>意图表达为细碎的、单步的过程描述，意图解析停留在对话框内的文本语义</p><p>如“润色这段话”、“总结这封邮件”</p></td><td colspan="1" rowspan="1"><p>主要解决意图模糊区（即用户难以通过纯文本准确描述复杂的代码架构、页面布局或长文本结构）的难题 。</p></td><td colspan="1" rowspan="1"><div><ol><li>用户意图的预测：不再依靠用户输入指令，Agent 会将逻辑路径的可视化预览。</li></ol></div></td><td colspan="1" rowspan="1"><p>委派：从“即时往复”降低为“长周期委派”</p><p>用户定义“最终目标/氛围 (Vibe)”。AI 能够解析模糊、长周期的业务目标（如“优化下季度的采购成本”</p></td></tr><tr><td colspan="1" rowspan="1"><p>交互方式</p></td><td colspan="1" rowspan="1"><p>手动唤起。基于聊天界面的 Prompt 交互，且不具备跨软件执行能力 。</p></td><td colspan="1" rowspan="1"><div><ol><li>UI 不再固定，而是随用户意图实时重组。界面仅作为“视察和纠正”的场所，而非工作的起始点 。</li></ol></div></td><td colspan="1" rowspan="1"><div><ol><li>从“人寻找功能”转变为“功能围绕意图重组”。</li></ol></div><p>Hybrid UI（混合界面，HUI），LUI + GUI 的务实路径，例如用户表达“优化差旅”意图时，界面瞬间生成包含进度条、预算和审批按钮的微型应用 。</p></td><td colspan="1" rowspan="1"><p>用户委派目标后即可断开连接。Agent 在后台进行长周期的闭环循环执行，并在关键进展时主动推送进度</p></td></tr><tr><td colspan="1" rowspan="1"><p>核心技术</p></td><td colspan="1" rowspan="1"><p>基础大模型 API、简单插件系统 (Plugins)、基础 RAG 。</p></td><td colspan="1" rowspan="1"><p>A2UI协议、模块化前端架构和语义化设计系统</p></td><td colspan="1" rowspan="1"><p>MCP 成为行业标准，使智能体能够一键链接上千个异构系统 。</p><p>Agent 自主驱动，HITL 人在回路干预与确认</p></td><td colspan="1" rowspan="1"><p>Agent OS架构、长期任务记忆、多智能体协同 (MAS) 。CLI化底层功能，智能体能操作</p></td></tr></tbody></table>

结论：

1. 行业竞品拥抱AI快速迭代，在企业工作台的迭代中起步试水阶段，工作台形态上，目前并没有稳定最佳范式

1. 工作台作为面向用户的意图理解器，将用户意图规划并分发

1. 范式变化：人 - > UI 到 人-> 智能体 -> 系统，老旧应用全面CLI化，接入工作台；例如飞书、钉钉、企微

1. 工作台处理用户意图的路径和更加完整

  

## 二、产品设计原则/理念：面向意图，意图是绝对C位，一切以用户意图为驱动

### 1、交互范式演变：

1. 第一范式：批处理时代（1945-1964）：一次性输入完整逻辑，没有任何实时反馈，错一个字就要推倒重来。

1. 第二范式：命令式交互（1964-2023）：用户不仅要发起意图，还要亲自规划执行路径。比如想订餐，解锁 -> 找 App -> 搜索 -> 筛选 -> 支付。系统只是被动地响应你的每一次点击。

1. 第三范式： 意图驱动的结果规范（2023-未来）：交互中心从用户理解如何操控页面到用户“想要什么”。系统从被动的执行者变成了具备感知和推理能力的“个人助理”。

1. 第二范式VS第三范式

![](https://idoc.longfor.com/word/zhXQaXMvDNW1vW9ZyN1dZaAbp9hqbwCQ2eqLXxRMzcs.png)

1.

1. 旧模式：如想订餐，解锁 -> 找 App -> 搜索 -> 筛选 -> 支付。

1. 新模式：用户 ：我想点奶茶，系统直接调用“订餐App”的OrderFood意图，告知你附近有哪些，确认后执行支付，原本的App界面可能根本不会被打开。

![](https://idoc.longfor.com/word/G0bz9OlRggwVWpmrDs9ehJ5LZyNxHh8P29mYumQLnOY.jpg) ![](https://idoc.longfor.com/word/-U3pWDHgTMOTWdHSzc8iYjA9KMkuvTVB_dY8iOvrTeA.jpg)

### 2、意图驱动设计理念 (Intent-Based Design)

意图驱动是声明式交互在UX层面的具体化。

### 其核心在于系统能够捕捉、理解并预测用户的意图，而不仅仅是响应物理操作。

根据 Taras Bakusevych 的研究，专业层面的 AI 交互驱动着 8 种核心用户意图 ：

1. 学习、创造、寻找、娱乐；

1. 以及更具代理性的：委派、监督、监测和连接。

![](https://idoc.longfor.com/word/n1xQsgA7U81xRg-0vM45tBX3hhQ4mdFUoe9wbhr58I8.png)

参考文章 [《驱动AI交互的八大用户意图》](https://mp.weixin.qq.com/s/cNj3rEa6h4E2mg9lZXB2dw)

1.

意图驱动的设计哲学：UI 不应该是预设好的死板树状结构，而应该是“流动的”。

1. 结果重于过程：产品不再设计点击流，而是设计“理解流”和语义逻辑 。

1. 生成式 UI（GenUI）：界面不再是持久的工件，而是“用完即走”的即时编排。当意图达成，界面随之消散 。

  

### 交互范式适用的意图类型

<table><colgroup><col> <col> <col> <col></colgroup><tbody><tr><td colspan="1" rowspan="1"><p>GUI</p></td><td colspan="1" rowspan="1"><p>LUI</p></td><td colspan="1" rowspan="1"><p>GenUI</p></td><td colspan="1" rowspan="1"><p>HUI</p></td></tr><tr><td colspan="1" rowspan="1"><div><ol><li>图形界面：用户告知系统“如何做”（How） 。</li></ol></div><div><ol><li>交互特征：强调直接操纵（点击、拖拽）和显性控制，用户是执行路径的规划者 。</li></ol></div></td><td colspan="1" rowspan="1"><div><ol><li>命令式交互：用户告知系统“想要什么”（What） 。</li></ol></div><div><ol><li>交互特征：以自然语言会话为媒介，将控制点从用户移交给系统</li></ol></div></td><td colspan="1" rowspan="1"><div><ol><li>实时编排：为当下意图而生的即时界面 。</li></ol></div><div><ol><li>交互特征：AI 根据意图实时组装 UI 组件（如对比表、微型看板），界面是流动的、用完即走的 。</li></ol></div></td><td colspan="1" rowspan="1"><div><ol><li>意图融合：兼顾“对话式体验”与“操作体验” 。</li></ol></div><div><ol><li>交互特征：结合 LUI 的广度与 GUI 的精度，解决 AI 时代 Chat（意图表达）与 Do（任务执行）的平衡 。</li></ol></div><div><br></div></td></tr><tr><td colspan="1" rowspan="1"><img src="https://idoc.longfor.com/word/q_L-g5dzRaLBolI_IiUPb_hyccfMZca8Za1p5TOWNKs.png"></td><td colspan="1" rowspan="1"><img src="https://idoc.longfor.com/word/ylcVzZpmiX4fD79T4jO4jqPAdi-1lZUl2BeI1TOQB4k.png"></td><td colspan="1" rowspan="1"><img src="https://idoc.longfor.com/word/qcB9HatLIQXTEc27guGOrp4tgfBvdisFQWuxzhDL7iE.png"><div><br></div></td><td colspan="1" rowspan="1"><img src="https://idoc.longfor.com/word/4AqWNq-TPpPeyJfjep7mgTiNABeOZPMpGKptfbABd_A.png"></td></tr><tr><td colspan="1" rowspan="1"><p>监测（数据看板）</p><p>监督（流程审批）</p></td><td colspan="1" rowspan="1"><p>查找与发现（咨询企业知识）</p><p>学习（员工培训）</p></td><td colspan="1" rowspan="1"><p>学习（思维导图、知识图谱）</p><p>创造（生成演示页面）</p></td><td colspan="1" rowspan="1"><p>委派（定时任务、操作系统）</p><p>创造（生成文档，在原生画布修改）</p></td></tr></tbody></table>

  

### 从GUI到LUI/Generative UI的转变结论

1. 掌控感的移交：它解放了用户的双手，但要求更高的信任架构。设计不再关注“如何让用户操作得更快”，而是“如何让用户更放心地放手”。

1. 意图是新的原子：未来的App将消融，取而代之的是一个个可被调用的意图。操作系统将成为意图的编排动态组装体验。

1. 拥抱不确定性：GenUI根据意图变换的不确定性，给到用户从原来确定的页面，变为让用户保留最终的决断权。

  