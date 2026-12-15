# Toggle Plugin
builds an SVG for a slider like toggle.
## Setting the Colors
- Color entry must be in hex notation and must be prefixed with a '#'
  - use of hex shortcuts are valid. ex: #fff will display white
- Both colors need to have valid hex colors before the toggle will display them

## Setting the toggle position
- The toggle button can be set to the 'not' state by pressing the toggle button
- Using the `Trigger Off` and `Trigger On` buttons will set the toggle to the triggered position
  - the triggers have an input pin that can be exposed from the Control Pins properties to trigger the toggle from other components in the design

## Getting Feedback
- The toggle button will reflect the state change imediately. On intitalization, the Toggle will set itself to the off position
- The toggled outputs are available to show the state of the toggle. 
    -these outputs can be exposed from the Control Pins properties to trigger other components in the design

## Refreshing the image
- The `Refresh` button redraws the toggle in its current state. It does not change the state, the toggled outputs or the colors
- Use it when a touch panel connects to the core and the toggle image is missing
  - `Refresh` has an input pin that can be exposed from the Control Pins properties. Trigger it from the design shortly after the touch panel's status changes to OK
  - The `Touchscreen Status` pin has a value of 0 when it is OK, so use a script to watch for the change to OK instead of wiring the pin straight to `Refresh`

## TODO: 
- extend the toggle out horizontally and add text on either side
  - make the text optional to show or hide


## Versions:
- V1.0.1
  - Fixing issue when the core reboots or re-enters emulation mode, the custom colors will override any changes made to the colors during runtime
- V1.1.0
  - Adding the ability to change colors from the zoom / teams default and have it persist through reinitializes
- V1.2.0
  - Setting the ToggleButton to the control state on startup
- V1.3.0
  - Adding static on/off text embedded in the svg.
    - trade off for static text: bad - it forces you to use on/off text. good - you can hide/disable the toggle button within a flexbox a lot easier
- V1.3.1
  - Adding a Refresh button and input pin that redraws the toggle in its current state. Workaround for touch panels not drawing the SVG when they connect to the core

## Support

If you have any questions or concerns with this template, please contact qsyscontrolfeedback@qsc.com

Please note that QSC does not support plugins authored by third party developers or companies.
