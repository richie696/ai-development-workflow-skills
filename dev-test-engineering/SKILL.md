---
name: dev-test-engineering
description: Plan, implement, review, or report risk-proportionate tests for backend, frontend, distributed workflows, and acceptance. Use whenever a task asks for tests, test cases, coverage, regression, integration, contract, E2E, UAT, QA, or validation evidence.
metadata:
  version: "1.0.2"
---

# Test Engineering

Use testing to demonstrate the requested behavior at the boundary where it matters. A passing build, a unit test, a health endpoint, or an open port is not proof of a rendered UI, cross-service protocol, distributed recovery, or real channel outcome.

Use this skill with `$dev-workflow` from task decomposition through release acceptance. Apply it independently for a focused test plan, regression assessment, or evidence review.

## Apply this workflow

1. Establish the change boundary from requirements, design, source, API/DDL/event contracts, and the actual environment. Preserve a distinction between designed, implemented, compiled, and live-verified behavior.
2. Build a small risk-to-test matrix before writing broad tests. Use [evidence-and-matrix.md](references/evidence-and-matrix.md) for layer selection, test-case records, data, and evidence rules.
3. Implement the smallest test set that proves each material risk. Add happy path, authorization/tenant isolation, meaningful boundary or failure behavior, and idempotency/state transition tests where applicable.
4. Run the relevant tests and report the command, outcome, and any unverified boundary. Do not claim an E2E or acceptance result from static inspection or a mock alone.

For a non-trivial feature, write or update its test design before implementation. Put feature-specific test design and acceptance records in the project’s designated test/acceptance documentation directory. For a narrow bug fix, a concise test matrix in the task response is sufficient unless the project requires a formal document.

## Layer selection

- **Pure rule, mapper, state machine, validation, or error normalization:** unit tests.
- **Application-service orchestration and failure handling:** service/component tests with clear dependency seams.
- **Database mappings, migrations, transactions, Redis locks, NATS/MQ, HTTP/gRPC/protobuf, or provider SPI:** integration and/or contract tests against the relevant real dependency or controlled compatible endpoint.
- **Angular/UI change:** component tests plus a rendered browser path for the user-visible primary flow, including loading, validation, denied/degraded, and success states that changed.
- **External chat/channel or callback protocol:** protocol-level tests with a controlled provider, then a real sandbox/channel acceptance path whenever the requested delivery depends on the vendor.
- **Multi-instance, leases, retries, outbox, owner routing, or failover:** at least two active instances and a fault/lease-expiry takeover test; stable idempotency keys must be checked at the persisted side-effect boundary.
- **Security, privacy, tenant, or permission change:** negative authorization and data-isolation tests; verify logs/UI/API do not leak secrets or raw infrastructure errors.

Do not use a mock to prove a DB, queue, browser, vendor, or multi-instance behavior. Use mocks to isolate a layer, and name the resulting unverified boundary.

## Coverage and gates

Treat coverage as a diagnostic, not the target. Do not impose a universal percentage without a trusted baseline and a supported measurement tool. Prefer documented targets for changed and critical modules, branch/state coverage for complex logic, and explicit critical-path evidence. Never add meaningless tests merely to raise a metric.

Before declaring a feature ready, require the gates proportionate to its risk:

- compilation/lint/static validation for changed code;
- focused automated tests for changed logic;
- contract and persistence checks for changed protocols/data;
- rendered UI evidence for UI work;
- real integration/channel evidence when the request or product promise depends on it;
- explicit acceptance of any unavailable external environment, credential, or vendor boundary.

## Workstream Verification and Release Decisions

When breaking a release into tasks, map each key acceptance criterion to observable assertions, verification layers, evidence owners, and evidence locations. Track progress by task. Before release, trace commitments back to evidence and resolve assertions with no owner or missing results.

Providers and consumers share versioned success and key failure scenarios. Consumers first use examples or test doubles to verify calls and result handling. Providers verify the contract against the real implementation. The integration owner verifies that the formal composition selects the correct implementation and completes the user path. Add authorization, duplicate-side-effect, transaction, asynchronous, or compatibility assertions according to actual risk. Record test-double evidence separately from real-implementation evidence.

Use the [evidence and risk matrix](references/evidence-and-matrix.md#reuse-and-release-decisions) to decide whether existing evidence can be reused and what must be rerun. If a required key assertion fails, is missing, or cannot be checked in the available environment, keep it unpassed and block release. Preserve the initial failure and the reason for each retry. Reuse valid prerequisite evidence when a scenario supports segmented reruns; scenarios that require continuous behavior need one complete passing run. Existing project CI and release requirements still apply.

## Full-stack conventions

- Keep domain IDs that can exceed JavaScript safe integers as strings end-to-end in fixtures, DTOs, URLs, and assertions.
- Keep test data tenant-scoped and isolated. Use disposable data, namespaced IDs, and documented cleanup; never persist real credentials, access tokens, personal data, or one-time secrets in test fixtures, screenshots, logs, or durable documentation.
- Reuse the application’s existing test, mock, HTTP, UI, error, and theme infrastructure. Do not introduce a second test runner, assertion style, or UI testing convention without a demonstrated need.
- For Angular, test the typed service/DTO mapping and user-visible state transitions. Use stable semantic selectors, retain keyboard/focus and dark/light theme checks when the changed UI depends on them.
- For retries and distributed recovery, verify both safety (no duplicate visible effect) and liveness (a valid pending item is eventually processed); record the exact lease, timeout, and clock assumptions.

## Reporting

Lead with the behavior proven. Then list tests run and evidence. State failures, skipped tests, unavailable environments, and every boundary that remains unverified. Never present “not run” as passing or infer live behavior from source code.
