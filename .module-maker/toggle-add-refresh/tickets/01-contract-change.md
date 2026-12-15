---
title: "Contract change: add Refresh button and pin"
labels: [ready-for-agent, mm::toggle-add-refresh]
blocked_by: []
status: done
blocked_reason:
---
## What to build
A `Refresh` trigger button with an input pin, at the bottom of the Control page under the Off/On indicators, 160 x 40, labelled "Refresh". Pressing it or triggering its pin redraws the toggle image in its current state.

Each Refresh sends an image that differs invisibly from the last one, including when it's triggered twice in a row. The image isn't cleared first. Refresh doesn't write to the toggle state, the on/off outputs or the color fields, and it doesn't run by itself at startup.

Add a short README note saying what `Refresh` is for and that a design should trigger it at Panel OK. Leave the README version list to the release ticket, and leave the other README sections as they are.

## Contract
- `Refresh`: added. Button, Trigger, input pin, count 1.

No other entry is added, changed or removed.

## Acceptance criteria
Checked during the build:
- [x] The plugin compiles to `Toggle.qplug`, and the standard plugin check shows no new failure. (prd 7)
- [x] The standard plugin check lists `Refresh` among the controls and finds its layout entry. (prd 7)
- [x] From reading the code: Refresh writes only the toggle image, and not the toggle state, `ToggleIsOn`, `ToggleIsOff` or the color fields. (prd 3)
- [x] From reading the code: every Refresh produces a different image string, including two in a row. (prd 4)
- [x] The diff shows no change to existing controls, their layout or their behaviour. (prd 5, 6)

Checked by the user on real hardware after the release ticket. These don't block this ticket:
- prd 1 to 6

## Verification
- Run the guide's `## Revise mode` baseline once, before the first edit. Expected result: the compile passes, and the standard plugin check fails only with `module 'rapidjson' not found`.
- Run the guide's `## Per-ticket check`. The `rapidjson` failure is a gap in the check, not a plugin bug. It also means the runtime code is never run, so read the new code carefully.
- Walk the guide's `### Bug review checklist` over the files this ticket touches. Report findings outside this change; don't fix them.
- Don't write or add any test scripts. The user decided this (see the spec's Testing decisions).

## Context
- Spec: Controls & pins, Behaviour, Layout, Implementation decisions, Testing decisions, Out of scope
- Glossary: Refresh, Panel OK
- ADRs: none
