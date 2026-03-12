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

<br><br><br><br>

#
#


## PluginCompile

This is a submodule built for VS Code. Please note it is not intended to be used for any other source code editors.

The submodule will take the individual source Lua files in your local repo, compile them into a singular qplug file, and auto increment the desired octet of the BuildVersion.
For first time builds, it will auto-generate an UUID for you plugin as well.

Make sure to map a keyboard shortcut by navigating to File>Preferences>Keyboard Shortcuts. Type in "Tasks" and assign the desired shortcut to the Tasks: Run Build Task command

### Build Arguments

< ver_maj > : increments the first octet of BuildVersion to denote a major version change

< ver_min > : increments the second octet of BuildVersion to denote a minor version change

< ver_fix > : increments the third octet of BuildVersion to denote a bugfix

< ver_dev > : increments the fourth octet of BuildVersion to denote a new development version

< CANCEL > : cancels the build process
  
Please note that the public version (PluginVersion) only displays first and second octet. The second octets are intended for developer use and version tracking.

## Support

If you have any questions or concerns with this template, please contact qsyscontrolfeedback@qsc.com

Please note that QSC does not support plugins authored by third party developers or companies.