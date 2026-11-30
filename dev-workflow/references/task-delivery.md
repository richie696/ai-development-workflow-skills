# Task Breakdown and Delivery

## Walk one path before planning the full release

The project owner first confirms requirements, release scope, and acceptance criteria. Use a representative user scenario for high-level design. State each module's single responsibility, key data ownership, interaction order, and interface inventory. For every interface Draft, name the provider, consumer, owner, exchange semantics, and unresolved questions. Use Drafts to divide work; if detailed design reveals a wrong boundary, update the Draft and affected tasks.

Record two kinds of dependencies separately:

- **Start dependency** determines whether implementation can begin. Independent tasks proceed directly. A task isolated by a contract waits until the required Beta is available in an accessible baseline. If a real protocol, transaction, or environment behavior has a critical unknown, assign a minimal verification task to a specific owner first.
- **Acceptance dependency** determines when completion can be proven. Identify assertions that require a real implementation, artifact, permission, or environment. Development may start with shared examples; assign formal wiring and verification of the real composition to a named owner.

Prioritize contracts that remove actual blockers. Providers and consumers complete detailed design together, then publish a citable Beta as early as possible. Each delivered contract unlocks its dependent tasks while independent work proceeds in parallel. Follow `dev-design-guardrails` for interaction semantics, native interfaces, and plugin assembly. Follow `dev-test-engineering` for verification ownership and evidence invalidation. Skill versions identify collaboration rules; Draft/Beta identify project-contract maturity.

Each task card records its owner, start dependencies, acceptance dependencies, deliverable and downstream work, permitted code/document write paths, shared-file integrator, authoritative document or contract version, acceptance assertions, and evidence owner. Give every developer or AI the same accessible baseline and example entry point. The release owner traces key acceptance criteria to assertions and evidence owners. Check for circular dependencies, unowned wiring, and overlapping writes to shared files.

Split work along a boundary when the two outcomes can fail or be handed off separately, or when one outcome is reviewable but must wait for the other's environment. Keep behavior together when it must be observed within the same transaction or fault window. Estimate a card at a size the team can review normally. Each card includes the relevant implementation, verification, and necessary usage notes; do not postpone all feature tests until the end of a release. Wiring and system exercises each need concrete paths and assertions.

## Create and maintain release task checklists

1. **Create the master checklist first.** Reuse or create one master checklist in the release's process directory. Give every decomposed, handoff-ready result its own task card. Preserve existing IDs and give each card a stable anchor independent of its title and ordering. Maintain one completion checkbox per card and fill in the owner, dependencies, permitted paths, deliverable, and acceptance responsibilities agreed above. When migrating an existing checklist, preserve progress, evidence, and open decisions.
2. **Create workstream indexes.** Give each workstream one entry page and list those entry pages in the master checklist. Each index contains only a title, a link back to the master checklist, and links of the form “task ID + title” to the relevant master-card anchors. Each claimable card belongs to exactly one primary workstream index. Cross-workstream dependencies link to the other task ID from the master card. See the [intermediate work-materials example](artifact-patterns.md#intermediate-work-materials).
3. **Check handoffs.** Open each task from its workstream index and return to the master. Compare master-card IDs with primary assignment IDs in the indexes. Check for omissions, duplicates, invalid anchors, and copied status or acceptance text. Trace release commitments back to their delivery and acceptance tasks.
4. **Maintain during execution.** Owners deliver results and verification evidence in their assigned isolated paths. The coordinator updates status and evidence links on the corresponding master cards. Update affected indexes when tasks are renamed, moved, or split. A split preserves the original ID and records where work moved; progress counts only tasks that can still be accepted independently. Clean up the master and indexes with the release's process materials according to existing rules.

## From contract handoff to the first real path

Record the Beta contract path, commit or artifact version, consumer-example entry point, provider, consumer, and integration owner. The designated owners confirm each of two handoffs separately:

- **Beta is ready for consumers.** The consumer obtains the specified version from the shared baseline, references the contract successfully, and runs the consumer example before the provider's real implementation is connected. Record the result, then start work against that version.
- **Real integration passes.** Once the first real implementations are ready, the integration owner verifies the assembled system and user path through the normal entry point. Record the actual composition and evidence before marking integration complete.

If the contract must change, its owner coordinates migration through the authoritative definition and updates affected tasks and verification scope.

## Assign acceptance and record evidence

Every task card states the assertions to prove and who collects the evidence; acceptance references actual results. Use `dev-test-engineering` and `references/evidence-and-matrix.md` for verification layers, invalidated evidence, rerun scope, and release decisions. Record the decision and evidence links for this run in the task checklist.

## Completion, handoff, and correction

- A completed card records the outcome, artifact version, command or evidence link, and remaining boundaries. An integration or exercise card owns combined behavior that downstream work has not yet verified. The release summary checks only agreed commitments and unresolved risks.
- To resume work, read the current card, direct dependencies, and the last failure summary first; open logs as needed. Store shared evidence once. A status update records only new results, blockers, and next steps.
- If one card repeatedly waits, the same regression suite runs repeatedly, or difficult tasks accumulate at the end, investigate over-broad ownership, environment queues, shared write paths, or unverified risk. Split results that can already be accepted, assign an owner to each remaining risk, and record the relationship between the original and child cards. Report progress from paths already connected and risks still unproven; preserve the original acceptance commitments.
