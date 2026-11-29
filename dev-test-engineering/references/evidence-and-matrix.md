# Test evidence and risk matrix

Read this reference when designing a non-trivial test plan, implementing tests across more than one layer, or deciding release gates.

## Risk-to-evidence matrix

| Change or risk | Minimum evidence | Stronger evidence when release-critical |
|---|---|---|
| Pure business rule, mapping, validation | Focused unit tests | Boundary/property tests for complex inputs |
| Application workflow / state change | Service test with dependency failures | Persisted state assertion plus API test |
| Schema, migration, mapper, transaction | Real database integration test | Upgrade/rollback rehearsal with representative data |
| HTTP, gRPC, event, SPI contract | Provider and consumer contract checks | Compatible deployed service integration test |
| UI behavior | Component test | Rendered browser workflow, responsive and visual evidence |
| Queue, outbox, retry | Real or compatible broker/worker test | Broker outage plus database-reconciliation recovery |
| Lock, lease, cluster owner, failover | Two-instance integration test | Process failure, lease expiry, stale-owner fencing, dedup assertion |
| External vendor/channel | Controlled protocol fixture | Real sandbox/vendor acceptance, capture vendor acknowledgement |
| Tenant, authorization, privacy | Negative API/service tests | Browser/direct-link and log/UI leakage checks |
| Performance/capacity | Baseline measurement with monitored dependencies | Load, spike, soak, and scale-out exercises against agreed SLOs |

## Test-case record

For a meaningful test, record enough information to reproduce and review it:

| Field | Required content |
|---|---|
| ID / priority | Stable ID; P0 blocks release, P1 protects key regression, P2 is secondary |
| Source | Requirement, acceptance criterion, API/DDL/design decision, or defect ID |
| Layer and automation | Unit, component, integration, contract, browser E2E, UAT, resilience, or nonfunctional; automated/manual |
| Preconditions | Role, tenant, feature/configuration, service count, fixtures, and external sandbox state |
| Action | User action, API call, event, fault injection, or time advance |
| Assertions | Visible result, persisted state, emitted/consumed message, provider acknowledgement, and absence of duplicate/leaked effect |
| Observability | IDs, logs, metrics, screenshots, traces, or database rows to retain as evidence |
| Cleanup | Idempotent removal or expiration path for data and external side effects |

## Test data and environments

- Separate local/unit, integration, and UAT/real-external environments. Document differences that affect conclusions.
- Use stable, synthetic tenant/user/channel fixtures by default. Production extracts require approved, irreversible masking and a defined retention/cleanup path.
- Put secrets only in approved runtime secret management or an interactive credential entry path; documentation names the source and restart requirement but never includes the secret value.
- Run destructive cleanup only against explicitly named, disposable test data. Do not use broad globs, shared tenant IDs, or production-looking resources.

## Reuse and release decisions

Record the acceptance criterion, owner, assertion, test and result, commit or artifact, dependency versions, and relevant configuration and environment. For cross-component behavior, identify both implementations and the contract version. Cite existing evidence when its assertion and execution conditions still cover the current risk. Compare the actual changes when reusing earlier evidence.

| Change | Verification to repeat |
| --- | --- |
| Local behavior with clear impact | Focused checks for that behavior and any affected caller |
| Contract shape or semantics, including errors or retry rules | Checks for affected producers and consumers, then the relevant real composition |
| Dependency version, key configuration, shared infrastructure or deployment path | Checks that depend on the changed condition |
| Unclear impact or a project-wide gate | Broader regression appropriate to the uncertainty and required project CI |

Preserve the earliest failure and identify its cause when retrying. Record rerun scope and why prior evidence remains applicable. A passing rerun with an unresolved intermittent failure leaves the affected assertion open. Keep blocking gaps visible until the required behavior is demonstrated.

## Release evidence record

For each release-critical feature, report:

1. Requirement/acceptance IDs covered and the tests that prove them.
2. Commands or pipelines run, result, commit/artifact/environment identity, and timestamps where relevant.
3. Browser screenshots/recording for visual acceptance, and request/run/delivery IDs for asynchronous or channel acceptance.
4. Any failed, skipped, flaky, mocked, or unavailable dependency and the exact risk left open.

Maintain one final acceptance report per version. Keep necessary evidence in a durable location or reference accessible CI or release artifacts with sufficient retention. Verify that the report and its evidence can be retrieved after the version process directory is removed.
