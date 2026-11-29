---
name: dev-test-engineering
description: Plan, implement, review, or report risk-proportionate tests for backend, frontend, distributed workflows, and acceptance. Use whenever a task asks for tests, test cases, coverage, regression, integration, contract, E2E, UAT, QA, or validation evidence.
metadata:
  version: "1.0.1"
---

# 开发测试规范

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

## 分工验证与发布判定

版本拆任务时，将关键验收条件映射到可观察断言、验证层、取证负责人和证据位置。按任务推进，并在发布前从版本承诺反查证据，处理无人负责或仍缺结果的断言。

提供方与消费方共用版本化的成功和关键失败场景。消费方先用样例或替身验证调用和结果处理。提供方用真实实现验证契约。接线负责人验证正式组合选中正确的实现并跑通用户路径。根据实际风险追加权限、重复副作用、事务、异步或兼容性断言，将替身证据与真实实现证据分别记录。

依照[证据与风险矩阵](references/evidence-and-matrix.md#reuse-and-release-decisions)判断已有证据能否复用以及重跑范围。应通过的关键断言失败、缺失或环境不适用时，保持未通过并阻断发布。保留首次失败与重试原因。支持分段重跑的场景可以沿用有效前置证据，要求连续行为的场景须有一次完整通过。项目现有 CI 和发布要求继续适用。

## Full-stack conventions

- Keep domain IDs that can exceed JavaScript safe integers as strings end-to-end in fixtures, DTOs, URLs, and assertions.
- Keep test data tenant-scoped and isolated. Use disposable data, namespaced IDs, and documented cleanup; never persist real credentials, access tokens, personal data, or one-time secrets in test fixtures, screenshots, logs, or durable documentation.
- Reuse the application’s existing test, mock, HTTP, UI, error, and theme infrastructure. Do not introduce a second test runner, assertion style, or UI testing convention without a demonstrated need.
- For Angular, test the typed service/DTO mapping and user-visible state transitions. Use stable semantic selectors, retain keyboard/focus and dark/light theme checks when the changed UI depends on them.
- For retries and distributed recovery, verify both safety (no duplicate visible effect) and liveness (a valid pending item is eventually processed); record the exact lease, timeout, and clock assumptions.

## Reporting

Lead with the behavior proven. Then list tests run and evidence. State failures, skipped tests, unavailable environments, and every boundary that remains unverified. Never present “not run” as passing or infer live behavior from source code.
