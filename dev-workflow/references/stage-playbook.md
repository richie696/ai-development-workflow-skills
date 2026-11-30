# Stage Playbook: Organize Methods Around the Product Workflow

## How to use this playbook

This reference turns the workflow into executable decisions. Read existing artifacts first and fill only the gaps for this turn; do not restart at stage 1. Each stage defines inputs, actions, minimum outputs, and checkpoints. Satisfying a checkpoint does not mean the user or owner has approved the result. Preserve unknowns and their impact. Ask for decisions on consequential choices such as commitments and compatibility; continue independent work.

Small features may express several levels in one formal source; split files only for complex features. Put research plans, schedules, open questions, and execution tasks in intermediate directories. Put research conclusions, confirmed requirements, and designs back in their respective authoritative sources. Retain sensitive evidence such as interview transcripts according to access policy; do not force it into public product documentation.

Navigation: 0 first product-document deliverable; 1 vision/strategy; 2 problems/JTBD/competitive evidence; 3 opportunities/capabilities/features; 4 value prioritization/phasing; 5 PRD/acceptance criteria/metrics; 6 architecture/protocols; 7 testing/AI evaluation; 8 reader documentation/operations/feedback; final section: change-impact review.

## 0. Build the feature inventory and problem map first

This stage defines the first product-document deliverable; it does not replace the product-decision workflow in stages 1–8. Reuse and complete an existing inventory first. A focused feature task updates only its relevant entries.

**Inputs:** Product positioning, applicable versions, existing feature materials, and evidence about user problems. For a new product, use the supplied context and explicit candidate-feature hypotheses.

**Actions:** Confirm core users and tasks from the latest explicit positioning. Organize feature areas around user business paths, then identify interaction entry points, processing mechanisms, and supporting relationships. Do not let a local screen or operation list define the whole product. Link each feature to its users/context, problem and source, solution, user outcome, and limits. Record access/runtime conditions and coverage separately when needed. For each step, state inputs, processing, outputs, and evidence; do not impose a particular business workflow. For an existing project, check formal documents and available implementation/delivery evidence within this turn's scope. Do not infer features from module names or execute tasks copied from old materials. When evidence is missing, preserve unknown status; do not expand source-code or runtime investigation without limit just to produce an inventory. Separate current scope from future goals. Use the first section of [artifact patterns](artifact-patterns.md) for detailed fields.

**Output:** A formal Project Feature Inventory and User-Problem Map as the product entry point for capability composition, requirement/design refinement, and customer/presentation content. Track inventory execution tasks separately in intermediate materials.

**Checkpoint:** Readers can first understand the product's core problems, how users work, and the outcomes they get. Supporting relationships, applicability, and limits are explainable. Coverage and unknown status are visible. Do not substitute a local screen list, technical capability list, architecture diagram, or development checkboxes for the product narrative. An unvalidated scope or problem may remain a draft, but must not be presented as a fully confirmed product inventory.

## 1. Vision, positioning, and independent product strategy

**Inputs:** User vision, target market, existing product boundaries, current release, and resource constraints.

**Actions:**

1. Translate the vision into “what long-term change for whom?” Distinguish users, buyers, and administrators. List only roles supported by the available material; mark candidate roles for validation.
2. State strategic choices and alternatives, including boundaries between standard behavior, configuration, extensions, and explicit non-goals. Assess whether a single customer's request fits the direction; do not automatically promise it for the shared core.
3. Identify key assumptions that determine success, such as customer pain, willingness to use, data availability, technical feasibility, and cost. State what evidence would support or refute them. Do not invent market data to support a vision.

**Output:** Positioning, tradeoff rationale, and target capability blueprint. Keep experiment tasks and pending decisions in intermediate materials.

**Checkpoint:** Explain why this product and why these choices over alternatives. Keep confirmed positioning separate from assumptions to validate. A broad vision may continue to evolve; short-term validation gaps do not automatically disprove it, and the vision does not prove every idea should be implemented immediately.

## 2. Identify customer problems and market opportunities

**Inputs:** Interviews, usage behavior, support tickets, sales feedback, market sources, or user descriptions. Work may begin with an idea alone, but the output remains a hypothesis, not a research conclusion.

**Actions:**

1. Organize inputs as `source/date/role/context/observed behavior or statement/impact`. Distinguish raw observations, synthesized themes, inferred explanations, and solution requests. Anonymize sensitive identities; never fabricate quotations.
2. Describe rough needs as tasks performed by roles in specific contexts. Use JTBD when applicable. Describe emotional/social goals and alternatives only when evidence supports them; do not fill persona fields mechanically.
3. Cross-check themes across sources, affected groups, severity, and counterexamples. Multiple tickets from one customer are not multiple independent customers; sample frequency does not directly prove market penetration.
4. Analyze business and consumer demand separately: organizational purchasing/governance and individual usage motivations may differ, but the product need not serve both markets. For competitor analysis, verify current official sources and compare the same role, task, version, deployment, and pricing conditions.

**Output:** Problem statements, evidence summaries and confidence rationale, unknowns/contradictions, and their effect on product choices. Label competitive findings as vendor-stated, directly verified, inferred, or unknown. “No information found” does not mean a competitor lacks the capability.

**Checkpoint:** Explain where the problem occurs, who is affected, and the limitations of the evidence. When evidence is insufficient, propose a validation approach; do not present a feature wish as a validated need.

## 3. From opportunity to candidate approaches, capabilities, and features

**Inputs:** Positioning, problem evidence, and the outcome to change.

**Actions:**

1. Compare approaches through “target outcome → user problem/opportunity → candidate approach → key assumption test.” Use an opportunity tree when helpful, but do not rename it a product feature tree.
2. Offer meaningful alternatives for consequential choices: do nothing, improve the process, reuse an existing capability, or build a new one. There is no fixed number of alternatives. Test the assumption most likely to invalidate the approach first, using an appropriately sized interview, prototype, sample-data check, or technical experiment.
3. Explain the selected approach as product features and their supporting capabilities. Capabilities describe what the system can support; features describe what users can accomplish. One capability may support several features, and a feature may combine several capabilities.
4. Decompose into “product landscape → feature area → feature → use case → rule/acceptance criterion.” At each level, state responsibilities/non-responsibilities, inputs/outcomes, and upstream/downstream relationships. Menus, screens, and services are indexes, not substitutes for boundaries.

**Output:** Capability map, feature hierarchy, rationale, and relationships. Mark new relationships as proposed or confirmed. Start with a smallest complete slice of user outcome; do not present infrastructure work alone as delivered user value.

**Checkpoint:** Features trace to problems and positioning; capabilities support features; risks in key assumptions are visible; selected approaches are distinct from future alternatives.

## 4. Value prioritization, phasing, and investment tradeoffs

**Inputs:** Candidate features, expected value, existing capability status, dependencies, cost estimates, and team constraints.

**Actions:**

1. Compare value and reach, evidence strength, implementation/maintenance cost, compliance/reliability risks, key dependencies, and learning value. Identify mandatory security/compatibility requirements before ranking; a value score cannot override a hard requirement.
2. When data is insufficient, rank qualitatively and explain uncertainty. Use RICE or another quantified method only when data is sufficient and comparable; show sources, time windows, estimate ranges, and calculations. MoSCoW may help bound the current release, but is not a value calculation.
3. Check whether a low-ranked prerequisite unlocks a high-value feature. Identify a smaller vertical slice to validate value sooner. Do not automatically pull a later-phase task forward or prioritize an initially omitted item; reassess based on value, risk, and dependencies.
4. For each new item, explain which work it displaces or what additional capacity it requires. “Current/next/later” expresses confidence in the choice; do not assign release dates, owners, or external commitments without authorization.

**Output:** Ranking rationale and scope decisions to include, defer, or decline. Keep development tasks and phased execution schedules in intermediate materials. Put long-term target capabilities and confirmed release scope in formal product documentation; do not make an execution plan the formal dependency source.

**Checkpoint:** Explain why this work comes first, why alternatives do not, and what missing evidence could change the order. Keep proposed phasing separate from approved scope.

## 5. From feature detail to implementable requirements

**Inputs:** Parent feature, selected slice, problems and roles, and authoritative rules.

**Actions:**

1. Use existing context rather than asking questions that have already been answered. Ask only about choices that change scope, permissions, compatibility, key acceptance, or external commitments. Draft ordinary details with clear labels.
2. State the problem, outcome, goals/non-goals, applicable roles, and current scope first. Then describe use-case preconditions, triggers, inputs, normal/exception/cancellation flows, permissions, and side effects.
3. Turn goals such as “intelligent,” “stable,” or “convenient” into observable acceptance criteria. Use Given/When/Then to express context, behavior, and outcome. Do not require Cucumber or claim prose is an executed test.
4. Add negative acceptance for relevant risks: authorization denial, invalid input, unavailable dependency, duplicate submission, partial success, cancellation, or recovery. For non-functional goals, state scenarios, load, time window, and evaluation basis; mark unknown targets for confirmation.
5. Record product-value metrics separately with baseline, target, observation window, data source, and owner/status. State missing fields. Correctness acceptance criteria do not replace value validation.

**Output:** Maintainable feature requirements and acceptance criteria. Keep open questions and review tasks in intermediate materials. Where needed, preserve “unconfirmed” and its impact in the formal source so the boundary remains understandable without the task list.

**Checkpoint:** A third-party reader can understand behavior and boundaries from the document. Do not self-approve a key rule or place implementation steps and schedules in a PRD as if they defined the feature.

## 6. Progressive architecture and feature design

**Inputs:** Requirements/acceptance criteria, existing architecture, project constraints, stable protocols, and reusable platform capabilities.

**Actions:**

1. Explain system boundaries, external actors, and dependencies first, then runtime units, responsibilities, and collaboration; go into components for complex areas. Borrow C4's zooming approach and tailor it to readers instead of drawing every layer. Here, a container means a runnable/deployable software unit, not necessarily Docker.
2. Map product features to software structure; do not require one service per feature. Before changes, inspect existing implementations and platform APIs. Follow the target project's ownership rules for new modules, classes, or shared contracts.
3. For the target feature, describe relevant data ownership, state transitions, timing, permissions, concurrency, idempotency, transaction boundaries, and failure recovery. Compare consequential alternatives and costs. Put decisions in the formal decision source; keep pending decisions in intermediate materials.
4. Reference the exact version, definition, and compatibility rules of system-level protocols. Local design explains usage but does not duplicate or compete with those definitions. Authorize and verify structural organization separately from protocol semantic changes.
5. If a requirement conflicts with feasibility, state the tradeoff and impact; do not silently weaken acceptance criteria. For configuration fields, state when to use/avoid them, allowed values, defaults, and activation behavior.

**Output:** Overall relationships, feature design, contract references, requirement links, and tradeoff rationale.

**Checkpoint:** Engineering can move from the product context to implementation responsibilities; key paths and failure semantics are clear; existing protocols are not redefined. A proposed implementation is not proof that source code already exists.

### 6.1 Connect high-level assignment to detailed-design delivery

Use a representative user path in high-level design to define module responsibilities, data ownership, key interactions, and interface Drafts while maintaining the task master checklist. Distinguish start dependencies from acceptance dependencies and assign test/document ownership. Deliver consumable Beta contracts in dependency order during detailed design; let unlocked workstreams proceed. See [task breakdown and delivery](task-delivery.md) for the steps.

## 7. Risk-proportionate testing and acceptance traceability

**Inputs:** Requirements/acceptance criteria, design/contracts, implementation scope, and the verification environment authorized for this turn.

**Actions:**

1. Build local relationships among problem/feature/use case/REQ/AC ↔ design/contract ↔ tests, preserving existing IDs. Many-to-many links are valid; mark a relationship confirmed only when it has a clear source.
2. At product level, verify complete user outcomes; at feature level, verify cross-module collaboration; at rule level, verify decisions, boundaries, and side effects. Select permission/tenant, duplicate/concurrency, recovery, and performance checks according to risk. A passing unit test does not replace the real path.
3. For each case, state preconditions, inputs/actions, expected observations, negative assertions, environment, and necessary cleanup. Record actual version, environment, time, result, and evidence separately. Distinguish design, implementation, successful build, real runtime behavior, and external delivery.
4. If a feature includes AI behavior, define evaluation samples, criteria, refusal/clarification/human-handoff boundaries, and risk slices for relevant scenarios; evaluate components separately. Curated cases prove results only for that set, not the true overall success or safety rate. Do not add an AI section to products without AI behavior.

**Output:** Formal test design, execution evidence, and residual risks. Track gap-fix tasks in intermediate materials; do not fix them without authorization for this turn.

**Checkpoint:** During assignment, give every release commitment an assertion, evidence owner, and verification layer. Before release, trace each commitment back to evidence and candidate scope. Make gaps, failures, environment differences, and measurement rules traceable. See `dev-test-engineering` for test-specific rules.

## 8. Multi-audience delivery, operations readiness, and feedback

**Inputs:** Formal product scope, requirements/design, actual evidence, release version, and disclosure policy.

**Actions:**

1. Customer materials explain problems, features, value, and limits. Product materials explain choices and requirement mapping. Engineering materials move from overview to detail. User guides explain tasks. Operations materials explain topology and runtime procedures. Each should stand alone while sharing stable facts and applicable versions.
2. Separate tutorials, task procedures, reference, and explanations by reader goal. These are writing types, not replacements for audience suites; do not create empty “role × document type” directory matrices.
3. Cover operational prerequisites, configuration, health checks, monitoring, upgrades, rollback/recovery, and verification according to actual risk. Explain success and failure criteria. Having a backup does not prove recovery; when a release changes data, distinguish application rollback from data recovery.
4. Bind release evidence to actual artifacts, configuration, protocols, and environments; do not infer shipped-version status from tests on an arbitrary development branch. Reusable release guidance may be formal documentation, but one release's task status and progress belong in intermediate materials. This Skill does not deploy or notify automatically.
5. Derive presentations only from public-appropriate formal product content and evidence, preserving status and limits. Unknown competitor details are not evidence of an advantage. Use value metrics, usage, incidents, and cost to decide whether to continue, adjust, stop, or form a new hypothesis.

**Output:** Authorized formal reader documents and actual release evidence. Feed conclusions back into the authoritative vision, feature, or requirement source.

**Checkpoint:** Readers can understand formal documents without intermediate task lists. Mark all work complete only when every agreed task is truly finished and formal conclusions are updated. Use [release cleanup](document-system.md#three-directory-types-ownership-and-version-cleanup) to verify archival and references.

## Minimum impact review for changes

For positioning changes, inspect customers/roles/features. For feature-scope changes, inspect requirements, design, tests, customer materials, and presentations. For rule changes, inspect contract consumers, data, permissions, and regression scope. For delivery-environment changes, inspect configuration, operations, and evidence applicability. Update only affected authoritative sources and necessary summaries; do not copy an entire document suite or expand implementation scope in the name of “consistency.”
