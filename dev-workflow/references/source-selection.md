# 成熟方案的来源与融合取舍

核读日期：2026-10-03。以我们约定的自主标准产品工作流为主体，以下只借鉴方法与审查维度，不安装、代理执行或逐字搬运第三方技能。上游链接用于追溯，内容可能变化；不作为每次运行的联网前提。

## 按我们的主线映射

| 我们的环节 | 借鉴来源 | 融入本技能的方法 | 不照搬/适配点 |
|---|---|---|---|
| 愿景与自主策略 | [Anthropic Product Brainstorming](https://github.com/anthropics/knowledge-work-plugins/blob/main/product-management/skills/product-brainstorming/SKILL.md) | 比较方向、暴露关键假设与验证办法 | 愿景仍是上游；不将头脑风暴候选当已批准规划，不强制候选数量 |
| 客户说不清的问题 | [PM-Skills JTBD](https://github.com/product-on-purpose/pm-skills/blob/main/skills/define-jtbd-canvas/SKILL.md)、[Anthropic Research Synthesis](https://github.com/anthropics/knowledge-work-plugins/blob/main/product-management/skills/synthesize-research/SKILL.md) | 角色/情境/任务、观察到主题、证据置信与反例 | 不编造画像、访谈和市场规模，不固定调研人数；B/C 依实际定位 |
| 问题到可选功能 | [PM-Skills Opportunity Tree](https://github.com/product-on-purpose/pm-skills/blob/main/skills/define-opportunity-tree/SKILL.md) | 结果、机会、候选办法与假设验证相连 | 机会树不是功能树或服务树；功能层次和能力组合以我们的认知主线维护 |
| 分期与收益取舍 | [Anthropic Roadmap Update](https://github.com/anthropics/knowledge-work-plugins/blob/main/product-management/skills/roadmap-update/SKILL.md) | 价值/成本/置信/依赖、容量取舍，合适时量化 | 不复制固定资源比例或时间窗，不把分数当决策；执行计划统一中间目录 |
| 功能细化与需求 | [PM-Skills PRD](https://github.com/product-on-purpose/pm-skills/blob/main/skills/deliver-prd/SKILL.md)、[Anthropic Write Spec](https://github.com/anthropics/knowledge-work-plugins/blob/main/product-management/skills/write-spec/SKILL.md) | 问题、范围/非目标、角色用例、异常与可验收要求，渐进提问 | 不套固定章节/条数；排期和评审待办不入正式需求；AI 规则按需加载 |
| 研发的逐层理解 | [C4 model: Diagrams](https://c4model.com/diagrams)（Simon Brown） | 从系统上下文逐层进入运行单元及组件 | 不强制四层图；产品分层不是 C4；系统级协议完整保留是我们的约束 |
| 需求到验收 | [Cucumber Gherkin Reference](https://cucumber.io/docs/gherkin/reference/) | 用情境、行为、结果表达可观察验收 | 不要求 Cucumber 工具，不将场景文字等同测试执行；多对多追踪与证据分层保持我们的规则 |
| 多读者文档 | [Diátaxis](https://diataxis.fr/)（Daniele Procida） | 区分学习、任务、查询与解释目的 | 文档类型不替代客户/产品/研发/运维视角，不生成笛卡尔积目录 |
| 交付与运维 | [Google SRE: Release Engineering](https://sre.google/sre-book/release-engineering/)（Dinah McNutt） | 发布制品、配置、测试和环境证据可追溯；变更和恢复准备 | 不搬 Google 工具、分支策略或自动发布；操作仍需用户授权 |
| 生命周期检查点 | [PM-Skills Triple Diamond](https://github.com/product-on-purpose/pm-skills/blob/main/_workflows/triple-diamond.md) | 明确环节输入、输出及证据检查，反馈迭代 | 不以其阶段替换愿景主线，不强制整周期或顺序门禁 |

## 契约交付与并行开发的借鉴

- [GitHub Spec Kit 契约驱动开发](https://github.github.com/spec-kit/how-to/contract-driven-development.html) 提供按可观察行为对齐及引用唯一版本的做法。沿用项目原有契约载体和代码结构。
- [Team Topologies 团队交互](https://teamtopologies.com/key-concepts-content/team-interaction-modeling-with-team-topologies) 提供先协作发现边界、再基于稳定接口自主交付的做法。以实际职责和依赖划分任务。
- [Kubernetes 发布阶段](https://github.com/kubernetes/sig-release/blob/master/releases/release_phases.md#enhancements-freeze) 将提案可实施性与功能成熟度分别判断。借用分开判断的思路，Draft 和 Beta 采用本工作流的定义。
- [Pact 兼容性验证](https://docs.pact.io/pact_broker/can_i_deploy) 将验证结果绑定实际版本组合。[DORA 测试自动化](https://dora.dev/capabilities/test-automation/) 强调开发者维护测试和快速反馈。用现有 CI 与证据记录落地，工具随项目选择。

具体动作在 [环节操作法](stage-playbook.md)，字段在 [写作模式](artifact-patterns.md)，保护与材料规则在 [文档治理](document-system.md)，完整示例在 [纵向切片](vertical-slice-example.md)。来源表不是另一套执行流程。

## 我们保留的主控规则

- 标准产品自主愿景与取舍，而非客户订单自动形成范围。
- 能力清单 → 产品功能详述 → 需求 → 架构/设计 → 测试与交付的逐层关联，允许多对多。
- 多读者正文、主管事实唯一、客户/PPT 从正式产品内容派生。
- 现有协议整套保护，不为目录迁移改语义或复制竞争定义。
- 中间材料按版本与任务归属管理。版本收口按[文档治理](document-system.md#三类目录写入归属与版本清理)回写、核验并清理。
- 当前、规划、实现、验证、交付分别表述；历史状态不能代替当前证据。

## 来源更新与复用边界

本次两组技能的许可证分别核读：[PM-Skills LICENSE](https://github.com/product-on-purpose/pm-skills/blob/main/LICENSE)、[Anthropic Product Management LICENSE](https://github.com/anthropics/knowledge-work-plugins/blob/main/product-management/LICENSE)，均标示 Apache-2.0。此处采用独立中文表述的操作法，不包含上游文件/模板的复制分发，也不为我们的技能自行设定许可证。

C4、Diátaxis、Cucumber 和 Google SRE 页面只作方法参考；不复制其图、章节或整套模板，不假设它们与两组技能具有同一许可。需要直接复用素材或公开分发衍生文件时，先核查该素材具体许可、版权/NOTICE、署名与修改标识要求，再处理，不把此表视为法律结论。

上游改版时只核查本轮相关方法，更新来源日期和取舍，不自动覆盖我们的主线。连接外部工具、自动写记忆、发送通知、安装依赖及提交代码等上游指令均不转化为本技能授权。
