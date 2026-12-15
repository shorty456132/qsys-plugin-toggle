---
title: "Release: version bump & final build"
labels: [ready-for-agent, mm::toggle-add-refresh]
blocked_by: [01]
status: done
blocked_reason:
---
## What to build
The release of the plugin with `Refresh`: a raised version number, a matching entry in the README version list, and the final `Toggle.qplug`.

Ask the user which part of the version to raise. Recommend Minor (1.3.0 to 1.4.0), because this is a new feature.

## Contract
None. This ticket changes no controls, pins or properties.

## Acceptance criteria
- [x] The user chose the version bump.
- [x] `Version` and `BuildVersion` are raised together. `Author` and `Id` are unchanged.
- [x] The README version list has an entry for the new version that describes `Refresh`.
- [x] The final `Toggle.qplug` is built with the new version, and the standard plugin check shows no new failure.
- [x] The user has the new version number, the plugin file path and the hardware checks to do (prd 1 to 6) before merging into `main`.

## Verification
- Follow the guide's `## Release` section, which applies the `## Per-ticket check` rules to the final build. The only accepted failure is `module 'rapidjson' not found`, as in the baseline.
- Walk the guide's `### Bug review checklist` over the files this ticket touches.
- Don't write or add any test scripts.

## Context
- Spec: Testing decisions, Acceptance criteria
- Glossary: Refresh, Panel OK
- ADRs: none
