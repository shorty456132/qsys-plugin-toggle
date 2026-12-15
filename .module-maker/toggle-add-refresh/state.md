Slug: toggle-add-refresh
Platform: qsys
Mode: revise
Kind: logic only
Plugin dir: ./
Status: built

Goal: add a Refresh button with an input pin that redraws the toggle image in its
current state, as a workaround for SVGs not drawing on buttons when a TSC connects.

## Settled
- D0 Platform: qsys — fact: existing plugin (./)
- D1 Plugin kind: logic only — fact: no socket in runtime.lua
- D2 Change type: feature (workaround for a Q-SYS firmware bug) — user answer (Q1)
- D3 Add a Refresh button with an input pin that redraws the image in its current state — fact: request (Q1)
- D4 Refresh is triggered from outside the plugin, when the panel's status component reads OK; the plugin does not monitor the panel — fact: request (Q1)
- D5 TSC status pin: named "Touchscreen Status", OK = value 0, position 0; non-OK states are non-zero — fact: https://help.qsys.com/Content/Schematic_Library/touch_screen_status.htm
- D6 GetControls uses ButtonType; ButtonStyle belongs to GetControlLayout — fact: https://help.qsys.com/DeveloperHelp/Content/Standards_Definitions/Reserved_Functions.htm
- D7 What fires a plain Trigger button's input pin is not documented; needs a Designer test — fact: lookup found nothing
- D8 Whether an identical Legend is re-sent to panels is not documented, and no Lua redraw call is documented — fact: lookup found nothing (Control_Aspects_Metadata, Controls_IO, EzSVG, Uci help pages)
- D9 Done means: compiles to Toggle.qplug and passes the plugin checks; in Designer, Refresh (button or pin) redraws without changing state; on a real Core the toggle appears after a TSC reconnects and Refresh fires; existing designs keep their wiring — accepted recommendation (Q2)
- D10 Change scope: Refresh only redraws; toggle state, ToggleIsOn, ToggleIsOff and the color fields are not written; nothing else in the plugin changes. A color edited since the last toggle shows on refresh — accepted recommendation (Q3)
- D11 Contract delta: added control `Refresh`, Button, ButtonType Trigger, UserPin, PinStyle Input; nothing renamed or removed — accepted recommendation (Q4)
- D12 Layout: Refresh on the Control page under the Off/On indicators, 160 x 40, label "Refresh"; existing controls do not move — accepted recommendation (Q5)
- D13 Target branch: main — accepted recommendation (Q6)
- D14 A script in the user's design watches the panel status and triggers Refresh about 2 s after it changes to OK (delay tuned on site); that script is not part of the plugin — accepted recommendation (Q7)
- D15 A toggle press brings the missing image back on an affected panel — fact: user (Q8)
- D16 Each refresh adds a small invisible difference to the image (such as a hidden counter) so the Legend changes and is sent; the image is not cleared first — accepted recommendation (Q8)
- D17 No automated tests or test scripts are added; automated checks are the compile and the standard plugin check with no new failure (it already fails on rapidjson) — user override: "I'll manually test" (Q9, amends D9)
- D18 The user does the manual checks on real hardware — user override: "I'll manually test with actual hardware" (Q10, amends D9)
- D19 Refresh is a plain redraw of the same image, with no counter or other difference added; go back to the counter if it doesn't restore the image on a panel — user override: "just do a plain redraw" (replaces D16)

## Frontier (asked, awaiting answer)

## Blocked (waiting on a prerequisite)

## Pending lookups

## Parking lot
- README TODO: optional text on either side of the toggle
- Color changes don't redraw until the next toggle (runtime.lua UpdateColors)
- ColorTheme change may have no effect once the color fields are filled (runtime.lua SetInitialColors)
- ButtonStyle used instead of ButtonType on SetOn, SetOff, ToggleIsOn, ToggleIsOff (controls.lua)
- Debug Print property is never read
- README out of date (startup state, no v1.3.0 entry)
