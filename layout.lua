local CurrentPage = PageNames[props["page_index"].Value]

if CurrentPage == "Control" then
-- build version
table.insert(graphics, {
  Type     = "Label",
  Text     = "Build Version: " .. PluginInfo.BuildVersion,
  FontSize = 7,
  HTextAlign = "Left",
  VTextAlign = "Top",
  Size     = {150, 20},
  Position = {0, 0},
})


-- Colors
table.insert(graphics, {
  Type     = "Header",
  Text     = "Colors",
  Size     = {200, 30},
  Position = {16, 10},
})

table.insert(graphics, {
  Type     = "Label",
  Text     = "On Color",
  Size     = {50, 30},
  Position = {16, 40},
})

layout["OnColor"] = {
  PrettyName = "OnColor",
  Style = "Text",
  Position = {90, 40},
  Size = {90, 30},
}

table.insert(graphics, {
  Type     = "Label",
  Text     = "Off Color",
  Size     = {50, 30},
  Position = {16, 75},
})

layout["OffColor"] = {
  PrettyName = "OffColor",
  Style = "Text",
  Position = {90, 75},
  Size = {90, 30},
}

-- Toggle Button Controls
table.insert(graphics, {
  Type     = "Header",
  Text     = "Toggle Button",
  Size     = {200, 30},
  Position = {6, 110},
})

layout["ToggleButton"] = {
  PrettyName = "ToggleButton",
  Style = "Button",
  ButtonStyle = "Toggle",
  Position = {30, 150},
  Size = {150, 60},
}

-- Setup for the Toggle Button
table.insert(graphics, {
  Type     = "Header",
  Text     = "Controls",
  Size     = {200, 30},
  Position = {6, 220},
})

layout["SetOff"] = {
  PrettyName = "SetOff",
  Style = "Button",
  ButtonStyle = "Trigger",
  Position = {25, 250},
  Size = {80, 60},
  Legend = "Trigger Off",
}

layout["SetOn"] = {
  PrettyName = "SetOn",
  Style = "Button",
  ButtonStyle = "Trigger",
  Position = {105, 250},
  Size = {80, 60},
  Legend = "Trigger On"
}

layout["ToggleIsOff"] = {
  PrettyName = "ToggleIsOff",
  Style = "None",
  Position = {25, 320},
  Size = {80, 60},
  Legend = "Off",
}

layout["ToggleIsOn"] = {
  PrettyName = "ToggleIsOn",
  Style = "None",
  Position = {105, 320},
  Size = {80, 60},
  Legend = "On",
}

layout["Refresh"] = {
  PrettyName = "Refresh",
  Style = "Button",
  ButtonStyle = "Trigger",
  Position = {25, 390},
  Size = {160, 40},
  Legend = "Refresh",
}

else
  -- TBD
end