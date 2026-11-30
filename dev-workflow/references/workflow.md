# Workflow and Traceability

## Product discovery and problem validation

A product vision describes the long-term outcome to create. Positioning describes target customers, value, differentiation hypotheses, and non-goals. Vision, user problems, and market signals inform capability choices; do not jump from “a customer asked for this technology” directly to coding.

For each discovered need, record the role, context, goal, current approach, pain, impact, and source. Distinguish customer quotations, direct observations, and author inferences. For business-to-business products, distinguish purchasing decision-makers, business administrators, end users, and customer IT. For consumer products, consider individual contexts, adoption barriers, and retention value. A product may serve only one of these markets; do not invent the other audience to fill in a framework.

Interviews, support records, usage behavior, and market research can complement one another. If no research has been conducted, label the assumption and the validation method; do not claim the market has confirmed it. For competitor analysis, check primary vendor sources and record product version, date, comparison dimensions, and limitations. An advantage without evidence is a claim to validate. Adopting this workflow does not require purchasing tools, collecting user data, or scheduling a fixed number of interviews.

## From blueprint to current release

A capability blueprint describes the target product's capabilities, how they collaborate, and which constraints apply across them. It is not a list of implemented features. A feature catalog describes user-facing features, their domains, applicable roles, value, limits, and status. A technical capability may support several product features, and a product feature may combine several capabilities.

Build the feature landscape from core user tasks and outcomes. Let product positioning determine core and supporting relationships; do not let a historical list of local operations define the whole product. Derive business capabilities from complete user paths, placing local operations within their parent tasks. Do not assume a particular interface type is inherently core or supporting. Access/runtime coverage, implementation of individual steps, and verification of the complete path have separate evidence boundaries. An uncovered capability, entry point, or environment does not inherit results from another scope.

Choose stages based on value and demand evidence, risk, dependencies, verifiability, operating cost, and evolution cost. Do not mandate a scoring formula. Preserve only justified boundaries and room for future evolution. Prefer established infrastructure or platforms for reuse, but verify the actual API capability.

Formal product definition may state current-release scope and target scope. Manage development roadmaps, task schedules, and execution plans as intermediate materials; do not move an execution plan into the formal system by renaming it a “blueprint.” Clearly distinguish future goals in a blueprint from currently available scope. Scope commitments, releases, and cleanup of old materials still require authorization for the current task.

## Progressive decomposition

| Level | Question answered at this level | Do not confuse it with |
|---|---|---|
| Product landscape | What is the overall value, and how do the features form a complete product? | A menu list or service topology |
| Feature area | Who owns this group of goals and rules, and what does it hand off to other areas? | An arbitrary folder category |
| Feature | What observable outcome does the user get? What are the scope and non-goals? | A controller or component |
| Use case | Who triggers it, under what conditions, and what happens on success, failure, or cancellation? | Steps that cover only the happy path |
| Rules and acceptance | How are permissions, constraints, states, input boundaries, and outcomes evaluated? | A test title without assertions |

Scale the levels to the actual product. Do not make a small feature fill all five levels or split work mechanically to satisfy line counts or templates. Decompose around independent goals, rule owners, lifecycle, or change boundaries. A complex feature may have subfeatures, but do not refine indefinitely until every class or field has its own PRD.

Every feature must have a place in its parent map. Cross-cutting capabilities may be referenced from multiple features without copying ownership. Explain feature boundaries before implementation responsibilities so architecture dependencies do not distort the product's conceptual hierarchy.

## From requirements to design

Requirements cover roles and permissions, preconditions, triggers, inputs, normal/exception/cancellation flows, outcomes, side effects, business rules, and acceptance criteria. For non-functional requirements such as performance, capacity, availability, security, privacy, tenancy, cost, and accessibility, define a scenario and a measurable goal. If the target is missing, mark it for confirmation rather than inventing an SLA.

At the architecture level, explain system boundaries, contexts, deployment, and collaboration. Feature design explains responsibility allocation, dependencies, state, transactions, idempotency, concurrency, failure recovery, and data ownership. A feature may span components, and a component may support several features; connect them through mappings rather than requiring one service per feature.

The versioned protocol suite is the authority for shared communication rules; module design explains how to use it. Interface and data definitions describe field semantics, errors, permissions, compatibility, and invocation conditions rather than merely naming implementation classes. Configuration documentation explains purpose, when to use or avoid it, each value, explicit defaults, and how it takes effect.

Technical constraints may lead to changes in requirements and product tradeoffs. Do not silently lower acceptance criteria or describe an implementation gap as an approved scope reduction. First record the impact, then seek the relevant decision.

## Bidirectional traceability

Reuse stable IDs and sources from the project. A new project may use prefixes such as VISION, PROBLEM, CAP, FEAT, UC, REQ, AC, DES, CONTRACT, and TC when needed; do not renumber everything just to establish a framework.

The minimum traceability path is: problem/product goal ↔ feature/use case ↔ requirement/acceptance criterion ↔ design/contract ↔ test/evidence. Link implementation artifacts such as source code, migrations, and configuration when useful; not every level needs its own file.

Prefer local links and a necessary summary matrix over a large empty table for a small project. The matrix records relationships; the formal source documents define them. Do not copy the same business rule into a matrix, PRD, design, and test plan.

For a change, inspect impact in both directions: a requirement change may affect design, tests, customer explanations, and operations; runtime feedback may change a requirement or blueprint. Keep rule IDs stable or record explicit supersession rather than hiding differences through silent deletion.

## Testing and operational feedback

At the product/scenario level, verify the complete business outcome. At the feature level, verify collaboration across modules. At the use-case/rule level, verify normal and exceptional behavior, boundaries, permissions, state, and side effects. Add security, tenant isolation, concurrency, performance, or recovery scenarios when the risk warrants them; do not apply every test category indiscriminately to every feature.

Each test case includes linked requirements/acceptance criteria, preconditions, inputs and actions, expected results, and observable assertions. Record execution separately with actual version, environment, date, and evidence. Existing unit tests do not replace real end-to-end verification. A test design that has not been executed is not a passing test.

Validate product value separately from software correctness. Passing tests do not prove that users want the product, costs decreased, or a competitive advantage exists. Define observable outcomes, a baseline, and a measurement window for each value hypothesis. If user data or measurements are missing, state the limitation; do not turn a demo into a customer success story.

Deployment and release documentation covers prerequisites, permissions, dependencies, configuration, health checks, monitoring and alerts, upgrades, backup and recovery, and rollback. User guides explain business tasks and recovery from mistakes. These have different audiences and responsibilities.

Feed results into the next product decision cycle: continue, adjust, combine, stop, or defer. Documents can state decisions and evidence, but this Skill does not automatically change production configuration, send notifications, or release software.
