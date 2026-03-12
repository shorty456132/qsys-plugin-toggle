table.insert(props, {
  Name = "Debug Print",
  Type = "enum",
  Choices = {"None", "Tx/Rx", "Tx", "Rx", "Function Calls", "All"},
  Value = "None"
})

table.insert(props, {
  Name = "ColorTheme",
  Type = "enum",
  Comment = "The color theme for the plugin",
  Choices = {"Zoom", "Teams", "Custom"},
  Value = "Custom",
  Header = "",
})