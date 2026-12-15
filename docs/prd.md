# Toggle: spec
Slug: toggle-add-refresh · Platform: qsys · Mode: revise · Kind: logic only · Confirmed: 2026-12-15

This spec covers the whole plugin after the change. Only the `Refresh` control is new.

## Problem

With the latest Q-SYS Designer firmware, SVG images aren't drawn on buttons when a TSC touch panel connects to the Core. The toggle is missing from the panel until someone presses it.

## Solution

Add a `Refresh` button with an input pin. Triggering it redraws the toggle image in its current state. The programmer triggers it from their design at Panel OK, so the toggle appears without anyone pressing it.

## User stories

1. As a programmer, I want a `Refresh` input pin, so that my design can redraw the toggle at Panel OK.
2. As an end user, I want the toggle to appear after the touch panel reconnects, so that I can see and use it.
3. As a programmer, I want Refresh to leave the toggle state and outputs alone, so that a panel reconnecting doesn't trigger anything else in the design.
4. As a tech, I want a `Refresh` button on the plugin page, so that I can redraw the toggle by hand.
5. As a programmer, I want existing controls and pins to stay the same, so that I can update the plugin without rewiring.

## Properties

No property changes.

| Name | Type | Default | Effect on controls |
|------|------|---------|--------------------|
| Debug Print | enum: None, Tx/Rx, Tx, Rx, Function Calls, All | None | None. The plugin doesn't read it. |
| ColorTheme | enum: Zoom, Teams, Custom | Custom | Sets the default colors used when a color field is empty |

## Controls & pins

| Name | Type | Range / units | Pin | Count | Change |
|------|------|---------------|-----|-------|--------|
| ToggleButton | Button, Toggle | off / on | Both | 1 | — |
| SetOn | Button, Trigger | — | Input | 1 | — |
| SetOff | Button, Trigger | — | Input | 1 | — |
| ToggleIsOn | Button, Toggle | off / on | Output | 1 | — |
| ToggleIsOff | Button, Toggle | off / on | Output | 1 | — |
| OnColor | Text | hex color with `#` | Input | 1 | — |
| OffColor | Text | hex color with `#` | Input | 1 | — |
| Refresh | Button, Trigger | — | Input | 1 | added |

## Behaviour

**Refresh (new)**
- Pressing the button or triggering its pin redraws the toggle image in its current state.
- It's a plain redraw: the image is identical to the one already on the button.
- The image isn't cleared first.
- It doesn't write to the toggle state, `ToggleIsOn`, `ToggleIsOff`, `OnColor` or `OffColor`.
- It uses the colors the plugin currently holds, so a color edited since the last toggle shows on Refresh.
- It doesn't run by itself at startup. The existing startup draw is unchanged.
- It works the same in Emulation mode, but emulation doesn't show the firmware problem.

**Existing behaviour (unchanged)**
- `ToggleButton`: a press changes the state, redraws the image and updates `ToggleIsOn` and `ToggleIsOff`.
- `SetOn` and `SetOff`: set the state on or off, redraw the image and update both outputs.
- `OnColor` and `OffColor`: an edit is stored when both fields are filled, and shows at the next redraw.
- Startup: empty color fields are filled from `ColorTheme`, then the image is drawn in the saved toggle state.

## Layout

One page, `Control`. `Refresh` goes at the bottom, under the Off/On indicators, at 160 x 40 with the label "Refresh". Existing controls keep their positions and sizes.

## Implementation decisions

- Refresh reuses the existing drawing code, so a refreshed image looks the same as a normal one.
- The redraw is kept separate from updating the outputs, so Refresh doesn't write to them.
- The plugin doesn't monitor the touch panel.

## Decision log

| Decision | Choice | Source | ADR |
|----------|--------|--------|-----|
| Platform and kind | Q-SYS plugin, logic only | fact: existing plugin | — |
| Change type | Feature: workaround for a firmware problem | user request | — |
| Who triggers Refresh | The user's design, not the plugin | user request | — |
| Scope of Refresh | Redraws only; nothing else in the plugin changes | accepted recommendation | — |
| New control | `Refresh`, trigger button, input pin; nothing renamed or removed | accepted recommendation | — |
| Position | Bottom of the Control page, 160 x 40 | accepted recommendation | — |
| Forcing the redraw | Invisible difference in each image, without clearing it | accepted recommendation | — |
| A redraw restores the image | A toggle press brings back the missing image | fact: user | — |
| OK status value | `Touchscreen Status` is 0 for OK | fact: [Q-SYS help](https://help.qsys.com/Content/Schematic_Library/touch_screen_status.htm) | — |
| Monitoring | A script in the user's design triggers Refresh about 2 s after Panel OK | accepted recommendation | — |
| Target branch | `main` | accepted recommendation | — |
| Automated tests | None; no test scripts are added | user override: will test manually | — |
| Forcing the redraw (replaces the earlier choice) | Plain redraw, with nothing added to the image. Go back to the invisible difference if this doesn't restore the image on a panel. | user override: keep it simple, revert if it doesn't work | — |
| Manual checks | Done by the user on real hardware | user override: will test on actual hardware | — |

## Testing decisions

**Automated, after each ticket**
- The compile must pass.
- The standard plugin check must show no new failure. It already fails on v1.3.0 because it has no `rapidjson` library, so it checks the controls, page and layout but never runs the runtime code.
- No test scripts are written or added to the repo.

**Manual, by the user on a real Core with a TSC**
- Acceptance criteria 1 to 6. Criterion 1 is the only proof that the workaround fixes the panel.
- Criteria 5 and 6 are the regression checks.

## Acceptance criteria

1. After a TSC reconnects with the image missing, triggering `Refresh` makes the toggle appear, without flicker. (Stories 1, 2)
2. Triggering the `Refresh` pin from the design gives the same result as pressing the button. (Stories 1, 4)
3. With the toggle on, and again with it off, `Refresh` leaves the toggle state, `ToggleIsOn` and `ToggleIsOff` unchanged. (Story 3)
4. Triggering `Refresh` again without toggling in between still restores a missing image. (Stories 1, 2)
5. `ToggleButton`, `SetOn`, `SetOff` and the color fields work as they did in v1.3.0. (Story 5)
6. In an existing design, the new version keeps its wiring, toggle state and colors. (Story 5)
7. The plugin compiles to `Toggle.qplug`, and the standard plugin check shows no new failure. (Story 5)

## Out of scope

- The script that monitors the touch panel and triggers `Refresh`.
- Optional text on either side of the toggle (README TODO).
- Redrawing as soon as a color changes.
- `ColorTheme` changes having no effect once the color fields are filled.
- Correcting the button type key on `SetOn`, `SetOff`, `ToggleIsOn` and `ToggleIsOff`.
- The unused `Debug Print` property.
- Correcting the outdated README sections.

## Further notes

- The Q-SYS help doesn't say whether an identical image is sent to the panel again, so criterion 1 also tests the plain redraw. It also doesn't say what makes a trigger button's input pin fire. Because OK is 0, wiring the status pin straight to `Refresh` may not work, so the monitoring script is the agreed approach.
- The 2-second delay is a starting point to adjust on site.
