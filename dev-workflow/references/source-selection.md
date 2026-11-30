# Selecting and Synthesizing Established Methods

Reviewed on 2026-10-03. Our independently defined standard-product workflow remains authoritative. The sources below inform methods and review dimensions only; do not install, execute on behalf of a third party, or copy third-party Skills verbatim. Upstream links support traceability, but their content may change and checking them online is not a prerequisite for each run.

## Map sources to our workflow

| Our stage | Reference | Method incorporated into this Skill | Adaptation; what we do not copy |
|---|---|---|---|
| Vision and product strategy | [Anthropic Product Brainstorming](https://github.com/anthropics/knowledge-work-plugins/blob/main/product-management/skills/product-brainstorming/SKILL.md) | Compare directions, surface key assumptions, and define validation approaches. | Vision remains upstream. Brainstorming candidates are not approved plans, and there is no fixed candidate count. |
| Problems customers cannot articulate | [PM-Skills JTBD](https://github.com/product-on-purpose/pm-skills/blob/main/skills/define-jtbd-canvas/SKILL.md), [Anthropic Research Synthesis](https://github.com/anthropics/knowledge-work-plugins/blob/main/product-management/skills/synthesize-research/SKILL.md) | Record roles, contexts, jobs, observed themes, evidence confidence, and counterexamples. | Do not invent personas, interviews, or market size. Do not prescribe a fixed number of interviews; business/consumer markets follow actual positioning. |
| Problems to candidate features | [PM-Skills Opportunity Tree](https://github.com/product-on-purpose/pm-skills/blob/main/skills/define-opportunity-tree/SKILL.md) | Connect outcomes, opportunities, candidate approaches, and assumption tests. | An opportunity tree is not a feature or service tree. Maintain feature levels and capability composition according to our product model. |
| Phasing and value tradeoffs | [Anthropic Roadmap Update](https://github.com/anthropics/knowledge-work-plugins/blob/main/product-management/skills/roadmap-update/SKILL.md) | Consider value, cost, confidence, dependencies, and capacity; quantify when appropriate. | Do not copy fixed resource ratios or time windows, or treat scores as decisions. Keep execution plans in the intermediate directory. |
| Feature refinement and requirements | [PM-Skills PRD](https://github.com/product-on-purpose/pm-skills/blob/main/skills/deliver-prd/SKILL.md), [Anthropic Write Spec](https://github.com/anthropics/knowledge-work-plugins/blob/main/product-management/skills/write-spec/SKILL.md) | Progressively clarify the problem, scope/non-goals, role use cases, exceptions, and testable requirements. | Do not impose fixed sections or item counts. Keep scheduling and review tasks out of formal requirements; load AI-specific rules only when relevant. |
| Progressive understanding for engineering | [C4 model: Diagrams](https://c4model.com/diagrams) (Simon Brown) | Move from system context to runtime units and components. | Do not require every diagram layer. Product decomposition is not C4, and preserving complete system-level protocol suites is our own constraint. |
| Requirements to acceptance | [Cucumber Gherkin Reference](https://cucumber.io/docs/gherkin/reference/) | Express observable acceptance through scenarios, behavior, and outcomes. | Cucumber tooling is not required. Scenario text is not test execution; our many-to-many traceability and evidence layers remain in force. |
| Multi-audience documentation | [Diátaxis](https://diataxis.fr/) (Daniele Procida) | Distinguish learning, task, reference, and explanation purposes. | Document types do not replace customer/product/engineering/operations perspectives. Do not generate a Cartesian-product directory structure. |
| Delivery and operations | [Google SRE: Release Engineering](https://sre.google/sre-book/release-engineering/) (Dinah McNutt) | Keep release artifacts, configuration, tests, and environment evidence traceable; prepare for change and recovery. | Do not import Google's tools, branch policy, or automatic release behavior. Operations still require user authorization. |
| Lifecycle checkpoints | [PM-Skills Triple Diamond](https://github.com/product-on-purpose/pm-skills/blob/main/_workflows/triple-diamond.md) | Make stage inputs, outputs, evidence checks, and feedback explicit. | Do not replace our vision-led workflow with its stages or require the full cycle or serial gates. |

## Sources for contract delivery and parallel development

- [GitHub Spec Kit contract-driven development](https://github.github.com/spec-kit/how-to/contract-driven-development.html) offers practices for aligning on observable behavior and referencing a single version. Preserve the project's existing contract artifacts and code structure.
- [Team Topologies interaction modes](https://teamtopologies.com/key-concepts-content/team-interaction-modeling-with-team-topologies) offers practices for discovering boundaries collaboratively before independent delivery against stable interfaces. Divide tasks by actual responsibility and dependency.
- [Kubernetes release phases](https://github.com/kubernetes/sig-release/blob/master/releases/release_phases.md#enhancements-freeze) evaluates proposal implementability separately from feature maturity. We borrow that distinction; Draft and Beta follow this workflow's definitions.
- [Pact compatibility verification](https://docs.pact.io/pact_broker/can_i_deploy) ties verification to actual version combinations. [DORA test automation](https://dora.dev/capabilities/test-automation/) emphasizes developer-owned tests and fast feedback. Apply these ideas through existing CI and evidence records, using tools chosen by the project.

Operational steps are in the [stage playbook](stage-playbook.md); fields are in [artifact patterns](artifact-patterns.md); document protection and material rules are in [documentation governance](document-system.md); an end-to-end example is in the [vertical slice](vertical-slice-example.md). This source map is not another execution workflow.

## Rules that remain authoritative here

- Standard-product vision and independent product tradeoffs define scope; a customer order does not automatically become scope.
- Maintain progressive links from capabilities to product feature details, requirements, architecture/design, tests, and delivery; relationships may be many-to-many.
- Keep distinct reader perspectives, one authoritative source per fact, and derive customer materials/presentations from formal product content.
- Protect complete existing protocol suites; directory migration does not authorize semantic changes or competing definitions.
- Manage intermediate materials by release and task ownership. At release closeout, update formal sources, verify links, and clean up under [documentation governance](document-system.md#three-directory-types-ownership-and-version-cleanup).
- State current, planned, implemented, verified, and delivered status separately; historical status is not current evidence.

## Source updates and reuse boundaries

For this review, we checked the licenses for two source collections: [PM-Skills LICENSE](https://github.com/product-on-purpose/pm-skills/blob/main/LICENSE) and [Anthropic Product Management LICENSE](https://github.com/anthropics/knowledge-work-plugins/blob/main/product-management/LICENSE); both were marked Apache-2.0. This document uses independently written operational guidance and does not redistribute copied upstream files or templates. It does not assign a license to this Skill by itself.

C4, Diátaxis, Cucumber, and Google SRE pages are method references only. Do not copy their diagrams, chapters, or complete templates, or assume they share a license with the two Skill collections above. Before directly reusing material or publicly distributing a derivative, verify the specific material's license, copyright/NOTICE, attribution, and modification-marking requirements. This table is not a legal conclusion.

When upstream material changes, review only the methods relevant to the current update, then refresh the source date and adaptation decisions. Do not automatically replace our workflow. Upstream instructions to connect external tools, write memory automatically, send notifications, install dependencies, or commit code do not authorize those actions under this Skill.
