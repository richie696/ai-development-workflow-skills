# Multi-Audience Documentation and Material Governance

## Multiple perspectives, one source of truth

Organize documents around reader goals. Adding audience entry points is not enough, and merely shortening the same article does not create distinct documentation.

| Suite | Reader's question | Content | Boundary of authority |
|---|---|---|---|
| Customer introduction | What features exist, what problems do they solve, and is the product a fit for me? | Scenarios, features, value, conditions, and limits. | Does not define feature rules or make unverified implementation/value claims. |
| User guide | How do I complete a business task, and what do I do when it fails? | Onboarding, operations, permissions, examples, and FAQs. | Follows the actual release and authoritative rules; a UI design is not a user guide. |
| Product detail | Who has which needs, and why were these features selected? | First show the project feature inventory mapping user problems to solutions and outcomes, then expand on vision, positioning, capability composition, requirements, business scope, and competitive positioning. | Summarizes product facts; detailed rules remain owned by their feature requirements. |
| Engineering suite | How is the product understood and implemented from the whole system down to each feature? | Overall architecture, feature hierarchy, requirements, solution, detailed design, protocols, data, UI, and testing. | Each definition type has exactly one authoritative document. |
| Operations manual | How do I deploy, operate, upgrade, troubleshoot, and recover the system? | Overall topology, prerequisites, configuration, procedures, alerts, and recovery. | Authoritative source for executable operations; distinguish design goals from exercises actually completed. |

Connect these suites through stable feature identities and versions. A fact may be explained or summarized for different readers, but must not acquire conflicting definitions. Summaries state applicable versions and link to the authoritative source. External materials link only to sources the reader may access; do not expose internal links, sensitive architecture, or credentials. If a summary is delivered independently, it must be self-contained and must not force customers to read internal engineering documents.

The first product-document deliverable is the feature inventory and user-problem map. Reuse existing authoritative sources instead of creating a competing copy. The inventory is part of formal product detail, not an execution checklist. It helps customers understand features and value, product teams assess needs and tradeoffs, and engineering refine the work progressively. Presenting the whole feature landscape first does not remove vision's upstream role in product decisions.

Create presentations by tailoring formal product detail, scenarios, and credible evidence to the audience. Preserve feature status and limits. A presentation is not another source of product facts. If no presentation was requested, establish only the content relationship; do not create a slide deck.

## Reader goals and writing types

Within each reader suite, use the Diátaxis writing distinctions to avoid making one article serve learning, execution, lookup, and explanation at once:

- **Tutorial:** Guide a newcomer through a controlled learning example, including the starting point, steps, and observable success.
- **How-to guide:** Solve a specific business or operations problem. State applicability first, then steps, failure handling, and result verification.
- **Reference:** Describe stable feature rules, interfaces, configuration, and limits completely, without execution progress.
- **Explanation:** Describe concepts, relationships, and tradeoffs to build a mental model; do not pretend to replace procedures.

These are writing purposes, not four new audience suites or a mandatory directory structure. Write customer introductions and product definitions for their actual use; do not force them into technical references. Maintain authoritative requirements, design, protocols, and tests at their existing project layers. Split a mixed mega-document around reader tasks and preserve necessary links; do not copy content just to classify it.

At the start of each document, state its audience, applicable version/status, what readers should understand beforehand, and what they will be able to do or understand afterward. Feature details show their parent context, boundaries, authoritative source, and necessary next steps. Readers should not have to follow directory numbering to read the entire repository. Explain concepts in audience-appropriate language without changing business-rule meaning.

## Directory structure and reading paths

Adapt the existing system first; do not migrate by default. A repository with an engineering hierarchy may retain its existing 01–08 structure and add customer, user, product, and overall entry points. Do not create competing copies of operations or interfaces. The following is a candidate structure, not a fixed requirement for every project:

```text
formal-docs-root/
  index                         # entry points by reader, feature, and scenario
  overview/                     # concepts, landscape, boundaries
  customer/                     # customer introductions
  guides/                       # user and business-administrator guides
  product/                      # vision, positioning, capability catalog, feature detail
  protocol/                     # complete versioned communication specs, if present
  existing requirements, design, contracts, data, UI, test, and operations layers/
  decision-records/
docs-intermediate/              # process materials, not linked from the formal home page
```

The default engineering reading path is “product landscape → feature areas and relationships → selected feature → requirements/design/contracts → tests and evidence.” Do not require readers to traverse every document type. Each level states its scope and relationships and links to its parent and necessary next step. Decomposition levels describe conceptual relationships; they do not each require a directory or copied content.

Customers start with tasks and value; product teams start with roles, needs, and feature mappings; operations starts with the system's deployment landscape and moves into specific procedures. Roles, scenarios, service names, and pages are different indexes, not competing factual sources.

## Three statuses and disclosure scope

Record document status (such as draft or reviewed), feature implementation status, and verification status separately, using project-defined values. If the project has no existing convention, the following meanings are available; labels may use the project's language:

- **Target/planned:** Not yet available as a current capability.
- **Partially implemented:** State what is implemented and what is missing.
- **Implemented, verification pending:** Source/configuration/migration exists; availability is not yet proven.
- **Verified within scope:** State version, environment, scenario, date, and evidence; do not imply availability in every production environment.

Maintain product, protocol, and document-revision versions independently. A document's update date is not an implementation version. Preserve dates, versions, and limits for market information and historical runtime results. Do not upgrade a future goal to implemented during document review without implementation evidence.

Historical “planned” or “not implemented” statements do not prove that a capability is currently absent. If it has not been checked, preserve the historical statement and mark current status unknown. External delivery status also requires confirmation of release scope; finding source code and tests alone does not establish that a capability shipped.

Public, customer-deliverable, internal, and restricted are a separate dimension, not a consequence of document length or reader role. Manage internal competitor hypotheses, personal research information, commercial terms, network topology, and operations-sensitive material according to project policy; do not assume it is public.

## Three directory types, ownership, and version cleanup

| Default directory | Purpose | Ownership |
|---|---|---|
| `docs/user/` | Final user-facing guidance, installation/configuration, usage, upgrades, and troubleshooting. | The project owner creates and maintains it independently; the team contributes verified procedures, facts, and limits. |
| `docs/engineering/` | Long-lived blueprints, formal requirements, high-level/detailed design, contract descriptions, reusable test designs, and final acceptance reports. | Assign an owner by feature, module, or contract. Designate maintainers for system blueprints, cross-module contracts, indexes, and final reports. |
| `docs-intermediate/<version>/<task-id>/` | Drafts, interface Drafts, task work, integration records, iteration logs, and temporary summaries. | Task owners write in isolated paths. The coordinator maintains shared master tables that link to task records. |

Use equivalent mappings in an existing project structure. Task assignments may state code/document paths, shared-file integrators, and authoritative documents/contracts and versions. Split files by responsibility; assign one owner per shared file, with other collaborators providing input or review. Define shared rules at their authoritative source and have modules reference them. Put executable Beta contracts and shared examples in formal code locations; engineering documents reference their paths and versions.

Start a release master checklist with `Completion status: not all work complete` and use checkboxes for tasks. Check a task only when its delivery and evidence are available. Preserve decisions when scope is canceled or transferred. Change the status to `Completion status: all work complete` only after all agreed work is finished.

Close out a release in this order:

1. Update finalized requirements, designs, decisions, and reusable tests. Keep one final acceptance report per release with candidate commit or artifact, environment, assertions, results, and limits.
2. Archive evidence required by the report in a durable location, or reference CI records/artifacts with sufficient retention and access. Keep iteration logs and other process materials in the intermediate directory.
3. Treat the release's process directory as removed and verify that user documents, engineering documents, the final report, and their links/evidence remain independently accessible. Clean up the whole release directory in one operation, performed by the project owner or with explicit authorization.

## Legacy-document migration and protocol protection

If authorized only to inventory or recommend, classify materials and propose destinations without moving files. An actual migration requires an authorized source inventory, mapping, content checks, reference checks, and status boundaries. Ordinary mixed material may be split by document ownership, but this does not authorize changes to product commitments.

Preserve a user-designated protocol/standards suite in full, including its entry point, versions, schema/protobuf, examples, governance, and compatibility definitions. Before action, record the content files and hashes or equivalent comparison evidence. Preserve asset counts, content, and reference paths. List generated non-content files separately if needed; do not delete them without authorization.

Old and new suites must not remain as independently editable authoritative definitions. Confirm the new owner during migration. After changing entry points, set the old location to read-only historical status or redirect it only if authorized; deletion requires separate authorization. Review link repairs separately from semantic changes. Directory migration does not authorize version-compatibility changes.

Some links may already be broken in the old directory. State this as a pre-existing issue; do not claim that “all links are correct” merely because files are identical before and after migration. Static preservation/integrity, source consistency, compile/test results, and runtime/end-to-end results are different verification scopes.
