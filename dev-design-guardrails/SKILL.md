---
name: dev-design-guardrails
description: Applies language- and framework-independent object-oriented design guardrails before planning, implementing, or reviewing code that changes structure, dependencies, modules, APIs, events, plugins, or behavior.
metadata:
  version: "1.0.1"
---

# Design Guardrails

Make design decisions before coding. This Skill applies to object-oriented languages and governs design and dependency direction; it does not mandate a particular framework, naming scheme, or directory structure.

This Skill provides module-design, contract-finalization, and plugin-assembly rules for `$dev-workflow`. It can also be used independently for design and interface reviews.

## Working method

Before changing code, briefly and clearly establish:

1. What business capability has one clear responsibility, and which business boundary or plugin owns it?
2. Who owns the data, rules, transactions, and external contract? Which parts are optional or replaceable?
3. Is the collaboration a capability request that needs a synchronous result, or an independent response to a fact that has already occurred?
4. How should an established capability be extended, and why should the stable core remain unchanged?
5. Is there a stable abstraction, shared library, or established capability to reuse? Before reusing it, verify its actual contract and behavior; do not infer them from its name or documentation title.

Lightweight MVC is appropriate for simple CRUD. Introduce Ports, SPIs, events, domain models, or similar structures only for complex rules, cross-boundary collaboration, replaceable technology, or optional capabilities. Do not over-abstract to make a design look sophisticated.

## Required design-pattern gate after requirements are clear

Before coding, check whether the change follows confirmed design patterns, module boundaries, and dependency directions. When reusing an existing decision, record its source and scope; have providers and consumers review the interface behavior for this change. The decision should be shared by the related implementation tasks.

If the change introduces a new design pattern or changes a key dependency direction between modules, confirm that design decision as a unit:

1. Read the [23-pattern decision guide](references/gof-patterns.md). Evaluate the requirements and detailed design across change dimensions, object creation, external boundaries, collaboration, lifecycle, and state. Record only candidates and tradeoffs relevant to the problem.
2. Before coding, explain the candidate, dependency changes, and verification approach to the user. Reference an existing approval if the user has already confirmed it. Until confirmed, implementation governed by this decision waits; independent tasks may continue.
3. Record the confirmed decision, scope, and verification approach in the detailed design. Reconfirm only if an assumption, scope, or key dependency materially changes. Do not reintroduce a pattern rejected by the user under another name.

At minimum, explain each candidate pattern using:

```text
- Requirement location: the use case, module, plugin, or collaboration point
- Candidate pattern: its name and why it fits better than a nearby alternative
- Current problem: coupling, change, state, creation, workflow, or performance concerns
- Design: stable contract, object/event/plugin boundaries, and dependency direction
- Benefits: changes avoided and extensions or physical exclusions enabled
- Misuse safeguards: prerequisites, costs, non-goals, and why alternatives were not chosen
- Verification: contract, state-transition, event-delivery, compatibility, or integration tests
```

This gate does not replace SOLID, least knowledge, or reuse checks. Every pattern implementation must still follow the principles below.

## First-order principles

### 1. Single Responsibility Principle (SRP)

Each module, plugin, class, and method should have one primary reason to change. Isolate complete business capabilities vertically. Do not reach through another business boundary into its internals for convenience.

- Controllers and interface adapters handle protocol mapping, input validation, authorization context, and response mapping only.
- Application/use-case layers orchestrate use cases and define transaction boundaries.
- Domain objects, policies, and pure functions implement business rules.
- Adapters/infrastructure handle databases, networks, messages, caches, files, and third-party SDKs.
- If a class combines orchestration, rules, persistence, remote calls, event delivery, or configuration decisions, separate responsibilities before adding more behavior.

### 2. Open/Closed Principle (OCP)

Keep the external contracts of established business capabilities stable. Add a new implementation or plugin for a new vendor, channel, version, plan, or product capability instead of adding conditional branches to the core.

- Program against stable abstractions with business meaning; callers must not depend on concrete implementations.
- Do not invent an interface for one-time, purely internal logic with no replacement value.
- Fake abstractions such as `IThingService` or `BaseManager<T>` are not valid interfaces without clear consumer semantics.
- An extension point must define selection rules, default/missing behavior, lifecycle, and compatibility strategy.

### 3. Liskov Substitution Principle (LSP)

Every substitutable implementation—inheritance, strategy, SPI, plugin, adapter, or Noop/Lite/Pro variant—must preserve the behavior contract on which callers rely.

A replacement must not arbitrarily change preconditions, return/state postconditions, error semantics, transaction/idempotency semantics, ordering, performance, or resource guarantees. Run the same contract tests against replaceable implementations; “it compiles” does not prove substitutability.

### 4. Dependency Inversion Principle (DIP)

High-level business policies define the capabilities they need; low-level implementations adapt to those capabilities. High-level code must not bind in reverse to a concrete SDK, mapper, repository, gRPC stub, concrete service, or vendor.

- For cross-boundary, replaceable, external-technology, independently deployed, or test-double-friendly dependencies, define the smallest Port/SPI the consumer needs.
- Express the Port in the caller's business language and place it in a stable contract layer owned by the caller. Keep implementations in infrastructure or plugins.
- Do not replace explicit dependencies with service locators, static globals, or broad container lookups.
- A static facade, injected API, functional API, or streaming API can all be valid component entry points. Judge whether callers depend on implementation details, not the entry-point form.

### 5. Interface Segregation Principle (ISP)

Split interfaces by caller use case so callers depend only on the methods and semantics they need.

- Do not use a large, all-purpose Service as a universal cross-module entry point.
- A caller that reads permissions should not depend on unrelated user creation, deletion, or synchronization capabilities.
- Business boundaries must not call one another's mappers, repositories, entities, concrete application services, or infrastructure implementations directly. Collaborate through minimal contract DTOs, events, or Ports.

### 6. Least Knowledge and Information Hiding (LoD)

Expose only the smallest stable contract callers need to complete a use case. Keep implementation choices, object construction, connection management, state machines, retries, caches, cross-cutting policies, and internal collaboration cohesive within the component.

- Configuration should express capability selection, policy, and supported behavior switches. It must not force business code to understand implementation details.
- Do not leak implementation types across public boundaries. For example, an MQTT SDK message type should not become a stable event type for other businesses or plugins to subscribe to.
- A streaming API must define backpressure, buffering, ordering, drop policy, threading model, error propagation, and subscription lifecycle. These are behavior contracts; do not omit them under the pretext of hiding details.
- Leaving behavior unwrapped is a deliberate decision: wrap it only when an equivalent substitute exists. Do not add valueless layers over physical facts or native semantics that cannot be normalized.

## Plugins, SPIs, and event-driven design

Plugin architecture is more than moving classes into a JAR. The host, plugins, and plugins collaborating with one another must communicate only through stable contracts.

```text
launcher -> core-contract + selected plugins
core     -> SPI / Event Contract
plugin   -> implements SPI
plugin   -> subscribes to Event Contract
```

- The launcher assembles selected plugins and general runtime capabilities; it does not contain business controllers or concrete business implementations.
- Use the smallest Port or SPI when a caller needs a synchronous result or capability.
- Publish a business event when a fact has occurred and multiple independent responsibilities may respond.
- Use ordinary internal calls for consecutive steps within one responsibility; do not create an event storm.
- Publishers emit stable business facts without depending on subscribers. Subscribers declare which events they handle. Adding or removing a plugin must not require changing the publisher.
- Event buses and dispatch mechanisms are business-neutral; each event must have clear business semantics. Do not shift coupling to strings and guessed fields with constructs such as `GenericEvent<Map<String,Object>>`.
- Place events understood by multiple modules in a stable `contract` or `protocol` module. Keep plugin-internal events within the plugin. An optional plugin's implementation package must not provide event types for the core or other plugins.
- Events crossing transaction, process, or plugin boundaries must define publication timing, delivery guarantees, duplication/idempotency, retry/compensation, ordering, backpressure, and observability.
- An SPI must not degrade into a service locator. Events must not create untraceable implicit call chains or circular dependencies.

## Cross-module contracts and plugin delivery

Cross-responsibility collaboration must follow the project's existing plugin, registration, and assembly approach. Each interface has one authoritative definition and owner. Consumers describe intent through success and key failure scenarios; providers confirm the inputs, outputs, states, errors, and side effects they can support. Define completion conditions, timeouts, retries, idempotency, ordering, and persistence guarantees for synchronous or asynchronous work as appropriate. Data owners own the rules and writes; consumers depend on public types and behavior.

High-level design Drafts support work assignment and discovery of unknowns. During detailed design, both sides review the same definition and validate external constraints when needed. Confirm design decisions using the [design-pattern gate](#required-design-pattern-gate-after-requirements-are-clear).

A Beta delivery includes the project's native interface or protocol, cross-boundary data structures, success and failure examples, and a runnable minimal consumer example. Prefer a shared baseline available to collaborators. A consumer must be able to reference the specified commit or artifact and run the example without the provider's real implementation. Keep test doubles on development or test paths. The designated owner connects the real implementation during formal assembly.

Owners propose compatibility changes from the authoritative source. When existing consumers are affected, describe semantic differences, affected versions, migration order, and retest scope. Compatibility review includes fields, errors, defaults, idempotency, and side effects on which callers rely. Use shared contract tests across implementations as needed, and distinguish “consumable Beta” from “real integration passed.”

## Pre-coding gate and delivery review

Before coding, provide a design explanation proportionate to the change. At minimum, answer:

- What is the business boundary, single responsibility, and data ownership?
- Which dependencies are synchronous capability requests, and which are asynchronous responses to facts?
- Who owns the smallest contract, and where is the concrete implementation hidden?
- How will new variation be extended without changing the stable core?
- Are plugins, SPIs, events, or ordinary internal calls needed, and why?
- Is the right existing abstraction or shared capability reused, with its actual contract verified?

Before submitting the implementation, check:

- Have controllers, business orchestration, rules, and infrastructure been mixed in one class or module?
- Have cross-boundary dependencies on mappers, entities, or concrete implementations been added?
- Have branches for a new vendor, plan, or plugin been added to the core?
- Do replaceable implementations preserve the contract and have contract tests?
- Are delivery and failure semantics clear for events and streams?
- Are design debts being hidden by suppression, swallowed errors, magic strings, broad scanning, or cross-layer SQL?

## Exceptions

State any exception explicitly: which principle it violates, why the exception is currently unavoidable, its scope, safeguards, exit condition, and recovery plan. Do not present a temporary tradeoff as a general rule without the user's explicit approval.

This Skill is an evolving design constitution. A new rule later confirmed by the user takes precedence over this file and should be added here in actionable, verifiable language.
