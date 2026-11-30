# Vertical Slice Example: From Vision to Acceptance and Reader Documentation

## Scenario and status

This is a fictional teaching example for a business-to-business chain-operations product. IDs, requirements, roles, and designs are illustrative assumptions; they have not been validated through customer research, product review, implementation, or testing. Do not treat them as facts about a target project. Consumer users, AI, and microservices are not default assumptions.

Example vision: help regional operations staff identify store anomalies that warrant attention in time to act. This is not unlimited customization for a particular company, and the first release does not automatically penalize stores.

## 1. Rough need and problem hypothesis

Suppose a regional manager says, “There are too many reports to review every day; I want the system to tell me where something is wrong.” This is a hypothetical input, not an actual interview quote.

Breakdown: the example role is a regional manager; the context is reviewing the prior day's operations across assigned stores; the job is to identify stores needing attention, then check why. Problem hypothesis P-01: screening stores one by one causes missed issues or takes too long. Frequency, impact, current alternatives, and willingness to change the workflow are unknown.

Suggested validation: observe the current screening process and compare actual reports with missed cases; assess whether an alert improves identification efficiency. Put execution tasks in intermediate materials. Keep the formal problem record labeled “hypothesis, unvalidated”; do not invent interview counts or savings percentages.

## 2. Candidate approaches and prioritization

Example goal: reduce screening effort without hiding incomplete data. Candidate approaches: improve report filters, summarize rule-based anomalies, or take action automatically. A rule-based summary is the proposed first-release choice in this example: it is lower risk than automated action and easier for users to verify. This is not an actual engineering-cost conclusion.

The example assumes high potential value, but key dependencies are unverified: completeness of operational data, explainable thresholds, and store authorization scope. There is no audience coverage or engineering estimate, so do not calculate a fictitious RICE score. First check data and permission availability. List automatic action as a future candidate; do not promise a second-release date.

## 3. Capability, feature, and use-case levels

```text
Product landscape: operational anomaly detection and assistance (target example)
  Feature area: anomaly discovery
    F-01: prior-day store anomaly summary (proposed first release)
      U-01: regional manager views yesterday's summary for authorized stores
      U-02: manager inspects trigger conditions and data status
      Rules: authorization boundary, statistics completeness, explainable triggers
  Feature area: action tracking (future candidate, not implemented in this slice)
```

Proposed supporting capabilities: data retrieval/completeness checks, rule evaluation, permission filtering, and result display. Rule evaluation may support future features, but that does not justify prematurely designing a generic orchestration platform. Verify any proposed module sharing against the target project's code; do not infer existing capabilities from names.

F-01 boundary: present anomalies and their evidence. Do not assign blame, send external notifications, or change operational data automatically. Summary → condition details is the complete user path for this slice; “implement a scheduler” is not a feature deliverable.

## 4. Connecting requirements, acceptance criteria, and design

Everything below is an example awaiting review; it does not mean the thresholds are validated or reasonable.

| Requirement | Behavior and boundary | Acceptance criterion (expected, not executed) | Proposed design |
|---|---|---|---|
| R-01 | Show prior-day data matching configured rules for authorized stores. | A-01: Given the authorized scope and complete statistics, when the user views the summary, then show only in-scope matches and their trigger evidence. | D-01: permission filtering, rule evaluation, and summary projection. |
| R-02 | Do not treat incomplete statistics as “no anomaly.” | A-02: Given missing store statistics, when the user views the summary, then show incomplete data and make no normal-operations claim. | D-01 data status; D-02 source-completeness check. |
| R-03 | Details must not expose unauthorized store information. | A-03: Given a store outside the authorized scope, when the user requests its details directly, then deny access and return no operational values. | D-01 and D-03 detail authorization. |

Open questions: which time zone defines “yesterday,” how much delay makes data incomplete, when permission changes take effect, rule thresholds, and performance targets. Mark each question and its impact at the relevant formal requirement, and track research/confirmation tasks separately in intermediate materials. Do not select a value in code and present it as a product decision.

Architecture first explains users, product boundaries, and external operational-data dependencies, then responsibilities of existing deployment units. D-01 and D-03 may live in one service or separate modules; this is undecided. Do not require one service per feature. If the project already has identity or data protocols, reference their authoritative definitions instead of creating a second communication schema.

## 5. Layered tests and many-to-many traceability

| Test | Related requirements | Layer/action and expected result | Actual result |
|---|---|---|---|
| T-01 | R-01/A-01, R-03/A-03 | Rule/permission boundary: vary authorization, matching and non-matching inputs; assert the visible result set. | Not implemented or run. |
| T-02 | R-01/A-01, R-02/A-02 | Integration: connect data and authorization; complete records are evaluated, and missing records show data status. | Not implemented or run. |
| T-03 | R-03/A-03 | Negative API path: request unauthorized details directly; deny access and return no operational data. | Not implemented or run. |
| T-04 | R-01–R-03 | User path: open the summary, inspect conditions, and attempt to access unauthorized details; observe outcomes and limits. | Not implemented or run. |

D-01 supports several requirements. R-03 is covered at multiple layers by rules, interfaces, and the user path. These are design relationships, not execution evidence. If executed later, record artifact/configuration/protocol versions, environment, date, result, and evidence separately; do not put “passed” in the expected-result column.

Software correctness and value are separate. These tests cannot prove time savings. A proposed value check would compare screening time and missed cases before and after, using consistent samples and a defined measurement window. The baseline, target, and sample are unknown; do not advertise “80% more efficient.”

## 6. Different reader content for the same feature

- **Customer:** The proposed feature helps identify stores needing attention and explains the trigger evidence. It depends on data quality and does not assign blame automatically. It is still planned; do not say “available.”
- **Product:** Explain why a rule-based summary was selected, the roles/problem/evidence, the current scope, and non-goals. The formal feature detail remains the authority for product facts.
- **Engineering:** Navigate from the product map to F-01, then R-01–R-03, proposed D-01–D-03, existing contracts, and T-01–T-04. Readers do not need to read every document type first.
- **User:** After actual delivery, explain where to enter, how to inspect data status and trigger evidence, and how to handle permission issues. Do not derive a “currently available” guide from a draft.
- **Operations:** Explain dependencies on data/authorization services, how to distinguish stale data from no anomaly, configuration activation, version upgrades, and recovery. At this stage, these are design suggestions only; there is no runtime or recovery-exercise evidence.

Derive customer presentations from formal product details, preserving planned status and limits. Customers do not need, and should not receive, internal personal research data, architecture details, or intermediate task lists.

## 7. Execution materials and formal closeout

If the user authorizes task documentation, place it under `docs-intermediate/`, start with “Completion status: not all work complete,” and use tasks such as:

- [ ] Validate P-01 and key data/permission assumptions; update the authoritative problem and feature sources with conclusions.
- [ ] Confirm F-01 scope and key R-01–R-03 rules; update formal requirements and design.
- [ ] Implement and run risk-relevant tests; retain actual evidence.
- [ ] Check release scope; update formal product, customer, user, and operations materials.

No task in this example has been completed, so none may be checked off. Change the status to “All work complete” only after actual closeout. Follow [documentation governance](document-system.md#three-directory-types-ownership-and-version-cleanup) to update sources, verify them, and clean up. Formal documents must not point back to the task record. Long-term capability maps, requirements, and reusable test guidance must remain valid after the task document is removed.
