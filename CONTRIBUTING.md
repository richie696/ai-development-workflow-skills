# Contributing

Thanks for helping improve the workflow. Contributions should make the Skills more useful across projects without turning one project's decisions into universal rules.

## Before opening a pull request

1. Describe the user problem and the expected improvement.
2. Identify which Skill owns the change and whether related Skills or references need coordinated updates.
3. Keep each Skill's purpose and boundaries focused. Prefer editing one authoritative location over duplicating guidance.
4. For a change to workflow behavior, explain how the change affects task decomposition, parallel ownership, contract handoff, verification, and documentation lifecycle.
5. Update version metadata for any Skill whose behavior or user-visible scope changes. Use semantic intent: patch for clarifications and compatible corrections, minor for additive capability, major for incompatible workflow changes.
6. Keep the README, changelog, and install instructions aligned with the repository.
7. Do not include credentials, private project material, generated machine files, or unlicensed third-party content.

## Pull request checklist

- [ ] The change has a clear problem statement and acceptance criteria.
- [ ] Cross-Skill references remain accurate.
- [ ] Any new reference is linked from its owning `SKILL.md`.
- [ ] Installer behavior and supported paths are documented when changed.
- [ ] The changed scripts pass their syntax checks on the platforms available to the contributor.
- [ ] Limitations and platform paths not verified locally are stated.

Small, independent changes are preferred. If a contract or shared rule changes, update the canonical owner and its consumers in the same pull request where practical.
