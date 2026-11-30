# Artifact Patterns and Minimum Records

Choose fields from these patterns based on the task and adapt them to existing templates. They are not a required set of files. For discussion-only work, deliver in the conversation; the presence of a reference does not authorize writing files.

## First product-document deliverable: project feature inventory and user-problem map

When creating product documentation, first create this formal product definition or complete the existing authoritative source. Do not start by generating an engineering-level directory tree or empty templates. State product positioning, applicable versions, inventory scope, and verification status. Then list all known in-scope features using **product landscape → feature area → feature**. If information is incomplete, call the inventory a draft or mark it for verification; do not claim the complete inventory is finished.

Use a minimum table such as the following. Reuse existing feature IDs and fields; file naming is not prescribed.

| Feature identity and area | Product feature | Target user/context | User problem, source, and status | How the feature solves it | User outcome/value | Boundaries and limits | Current/planned; implementation, verification, and delivery status | Evidence and formal details |
|---|---|---|---|---|---|---|---|---|

Link every feature to its user problem. A problem may be solved by several features, and a feature may serve several problems. Describe the difficulty and impact of the current approach. State what the user can do in the solution, and describe value as a user outcome; never invent a percentage for an unmeasured benefit. If evidence is missing for an existing feature, retain the entry and mark it “to verify.” Do not invent customer quotations to complete the map.

Distinguish current features, partial implementations, unknown status, and future candidates. Include actual user, administrative, and operational features in scope rather than listing only the core demo path. List purely technical modules or lower-level capabilities separately as supporting capabilities and link them to features; do not exaggerate them into independent customer features.

Completeness does not mean flattening every screen and operation into one list. Start with core user tasks, then distinguish interaction entry points, processing mechanisms, and supporting features according to product positioning. Explain how they combine into a user outcome. Do not let the richest documentation define the product by default, and do not assume that administrative tasks are supporting in every product.

If a product has multiple access methods or operating conditions, optionally create a coverage summary that shares the authoritative source rather than copying feature definitions. Not every product needs this table:

| Access method/operating condition | Product target scope | Partial implementation status | Complete business-path availability/verification scope | Source, version, and limits |
|---|---|---|---|---|

Access-method names and deployment conditions are not user value, and intended coverage is not actual support. Explain inputs, processing, outputs, and user outcomes individually, with sources and limits for each mechanism and result. Do not use evidence for one step or scenario to fill in other scopes, and do not use abstract marketing phrases instead of explainable, verifiable capability statements.

Feature details and requirements remain defined by their respective authoritative sources. The inventory summarizes identity, scope, and explanation; it does not copy every business rule. Include it in formal product documentation and derive customer introductions/presentations from it according to disclosure permissions. Do not link to specific intermediate plans or task lists, and do not use task checkboxes in the inventory. Only execution tasks for creating or completing documents belong in intermediate materials.

## Product vision and capability blueprint

Start by stating the audience, long-term problem, product positioning, non-goals, and differences between current release and future goals.

Cover long-term outcomes, key assumptions and evidence, roles and needs, the capability landscape and dependencies, reasons for differentiation, and boundaries between standardization, configuration, and extensions. Mark future goals with their status; do not attach one-off task checklists. Record competitive claims with source, date, version, and qualifications.

Optional minimum problem record: `Problem ID | role/context/job | original observation and source date | inference | impact and counterexample | confidence rationale | confirmed/assumed status`. Separate a customer's original “build this feature” request from the underlying problem. Mark unavailable fields unknown; do not invent interviews to fill them.

Optional approach decision record: `intended outcome | alternatives | supporting/opposing evidence | key failure assumptions | validation results or missing evidence | choice/rejection and cost | decision status`. Put confirmed decisions in the formal source; keep open questions and experiment plans in intermediate materials.

Use a prioritization record when needed: `candidate feature | value and coverage | evidence strength | implementation/maintenance cost | risk | dependencies | prioritization rationale | current/future status`. Compare qualitatively when reliable numbers are unavailable. Do not fabricate scores. Tasks, owners, and schedules belong in a separate intermediate execution plan.

## Product feature detail

For each feature, record its identity and area, target roles/customers, problem or requirement source, context and user outcome, composed capabilities, applicability and limits, current/target scope, evidence status, and authoritative requirements source.

Customer introductions derive problems, features, and value from this source. Presentations derive audience-specific narratives from it. Derivation adds no facts and does not turn internal assumptions into external commitments.

Distinguish capability records from feature records. A capability describes supported behavior, inputs/outputs, limits, reuse, and evidence. A feature describes a user outcome for a role and the capabilities it combines. A capability catalog is not a class/module list; a feature inventory is not a development checklist.

Minimum competitor-comparison fields: `role/task | comparison product and version/deployment conditions | official source and date | vendor claim/measured/inferred/unknown | our scope and evidence | defensible difference and limits`. Explain why the product is better suited to the same task. Feature counts and missing competitor documentation are not evidence of an advantage.

## Detailed feature requirements

Open by locating the feature in the product map and stating its responsibilities, non-responsibilities, and collaborators. Cover roles, preconditions, normal/exception/cancellation flows, business rules, non-functional requirements, and acceptance criteria.

Write acceptance criteria observably. For example, under explicit permission and input conditions, an operation produces the required outcome and side effects; on failure, it does not produce a forbidden state. Mark missing targets or decisions as provisional and state their impact; do not fabricate review approval.

Acceptance-criteria record: `ID | linked use case/requirement | Given preconditions | When action/event | Then observable outcome and forbidden side effects | applicable boundary`. This defines expected behavior; it does not record an actual pass. Add failure and boundary cases when appropriate. Do not make database implementation details the only user outcome.

Product-metric record: `desired outcome | metric definition/denominator | baseline and source | target or pending decision | window and sample scope | data collection method | owner/status | guardrails/counter-effects`. Mark missing measurements, unconfirmed targets, and missing owners separately. A metric's existence does not prove value was achieved.

## Design and contracts

Explain context, responsibilities, dependencies, and tradeoffs in the high-level solution. Explain state, timing, data ownership, transactions, and recovery in detailed design. Reference the authoritative interface/event/protocol/data definition instead of copying competing rules.

Link each design element to a requirement or explicit technical constraint. Do not force necessary internal infrastructure into a customer feature; state the product or non-functional goal it supports and why.

Handoff review: can a third person find the formal rules/contracts, permitted change scope and protected assets, success/failure criteria, and the owner of unresolved key choices? Record execution scope and check steps in intermediate material only when an asynchronous handoff is needed. Do not impose these fields on every formal PRD.

## Test cases

Minimum fields: test ID, linked requirement/acceptance criterion, test layer, preconditions, inputs and actions, expected assertions, and dependency environment. Add cleanup and side-effect checks when needed.

Record execution separately: actual version/commit, environment, date, result, evidence location, and untested scope. Never put the expected result in the actual-result column as if the test passed.

For AI behavior, separately define risk slices, sample sources/selection, expected behavior and scoring, refusal/clarification boundaries, and evidence at component and full-path levels. Do not invent success rates; mark missing thresholds, samples, and actual measurements. Omit this section when there is no AI behavior.

## Minimum traceability example

This fictional knowledge-import example does not represent an actual product implementation:

| Requirement | Feature and problem | Design/contract | Test relationship | Actual evidence |
|---|---|---|---|---|
| REQ-IMPORT-01: Authorized users can import material and see the processing result. | FEAT-IMPORT; material is hard to search and use. | DES-IMPORT; versioned import interface. | TC-IMPORT-OK, TC-IMPORT-DENIED. | Not run. |
| REQ-IMPORT-02: Retrying must not create duplicate valid records. | Same feature; a failed retry creates duplicates. | Idempotency rules and state design. | TC-IMPORT-RETRY; feature integration. | Not run. |

One end-to-end test may cover import, retrieval, and answering across several features. A permission rule may be verified by tests at several layers. Relationships may be many-to-many; do not create a new file for every table cell.

## Intermediate work materials

For assignment and acceptance fields in release-development checklists, see [task breakdown and delivery](task-delivery.md). At the top of the release master checklist, record the Skill versions actually used, read from each `SKILL.md` `metadata.version`. Tasks reference this combination. If a Skill is upgraded during the release, record the old and new combinations, applicability, and tasks that need synchronization.

```markdown
# Release Task Master Checklist

> Completion status: not all work complete
> Document type: intermediate execution material; not part of formal documentation or the formal overview
> Scope for this cycle: work explicitly included and excluded
> Skill versions used: dev-workflow@<actual-version> / dev-design-guardrails@<actual-version> / dev-test-engineering@<actual-version>
> Cleanup: update formal conclusions and verify references, then remove this release's process directory when authorized

Workstream index: [Export module](workstreams/export.md)

<a name="task-t01"></a>

- [ ] **T01 Export query results**
  - Owner and write scope: export-module owner, `src/export/`, `tests/export/`.
  - Start dependency: query contract Beta. Acceptance dependency: query example for the same version.
  - Deliverable and acceptance: the export entry point creates a file containing all matching rows. The module owner compares it with the example and links the verification result here.
```

Assuming the example is saved as `task-master-checklist.md`, the corresponding `workstreams/export.md` index contains:

```markdown
# Export Module

[Return to the release task master checklist](../task-master-checklist.md)

- [T01 Export query results](../task-master-checklist.md#task-t01)
```

Link each task to its formal result and evidence; do not make the formal source point back to the task list. At the end, mark work complete only when it has actually closed. Do not carry the example's task status into a real report.
