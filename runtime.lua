RapidJson = require("rapidjson")
EzSVG     = require "EzSVG"

ColorTheme = Properties["ColorTheme"].Value

local toggleState = Controls["ToggleButton"].Boolean

-- Number of refreshes since the script started. Makes each refreshed image unique
RefreshCount = 0


function UpdateColors()
  if Controls.OnColor.String ~= "" and Controls.OffColor.String ~= "" then
    OnColor   = Controls.OnColor.String
    OffColor  = Controls.OffColor.String
  end
end


function SetInitialColors()
  if ColorTheme == "Zoom" then
    if Controls.OnColor.String == nil or Controls.OnColor.String == "" then 
      OnColor = "#0862d1" 
    else
      OnColor = Controls.OnColor.String
    end
    if Controls.OffColor.String == nil or Controls.OffColor.String == "" then 
      OffColor = "#424241" 
    else
      OffColor = Controls.OffColor.String
    end
  elseif ColorTheme == "Teams" then
    if Controls.OnColor.String == nil or Controls.OnColor.String == "" then 
      OnColor = "#7B83EB" 
    else
      OnColor = Controls.OnColor.String
    end
    if Controls.OffColor.String == nil or Controls.OffColor.String == "" then 
      OffColor = "#464EB8" 
    else
      OffColor = Controls.OffColor.String
    end
  elseif ColorTheme == "Custom" then
    -- set initial values to a default. this can be changed during runtime
    if Controls.OnColor.String == nil or Controls.OnColor.String == "" then 
      OnColor = "#4cbb17" 
    else
      OnColor = Controls.OnColor.String
    end
    if Controls.OffColor.String == nil or Controls.OffColor.String == "" then 
      OffColor = "#a9a9a9" 
    else
      OffColor = Controls.OffColor.String
    end
  end

  -- set the text boxes to the current colors
  Controls.OnColor.String = OnColor
  Controls.OffColor.String = OffColor
end


-- Function to draw the toggle button
function DrawToggleButton()
  local doc = EzSVG.Document(1000, 500)
  local backgroundColor = toggleState and OnColor or OffColor
  local circleColor = "white"
  local shadowColor = "#333333"  -- Faux shadow color

  -- Define the size of the square and the radius for rounded corners
  local squareSize = 500  -- Size of the square
  local cornerRadius = 250  -- Radius of the corners

  -- Draw a square with rounded corners as the toggle button background
  doc:add(EzSVG.Rect(10, 20, 950, 450, 200, cornerRadius):setStyle("fill", backgroundColor))

  -- Define the size and position of the white circle
  local circleRadius = 200
  local circleX = toggleState and 725 or 250  -- X position of the circle
  local circleY = 250  -- Y position of the circle (centered vertically)

  -- Draw faux shadow circle
  doc:add(EzSVG.Circle(circleX + 10, circleY + 10, circleRadius):setStyle("fill", shadowColor))

  -- Draw the white circle on top of the shadow
  doc:add(EzSVG.Circle(circleX, circleY, circleRadius):setStyle("fill", circleColor))

  -- Draw state label on the opposite side of the circle
  local labelText = toggleState and "On" or "Off"
  local labelX    = toggleState and 250 or 725
  local textEl    = EzSVG.Text(labelText, labelX, circleY + 55)
  textEl:setStyle("fill", "white")
  textEl:setStyle("font-size", "160")
  textEl:setStyle("font-family", "Arial, sans-serif")
  textEl:setStyle("font-weight", "normal")
  textEl:setStyle("text-anchor", "middle")
  doc:add(textEl)

  -- Convert the SVG document to a string
  local svgString = doc:toString()
  return svgString
end

-- Function to put an SVG image on the toggle button control
function SetToggleImage(svgString)
  Controls.ToggleButton.Legend = RapidJson.encode({
    DrawChrome = false, -- Draw the button face and edges
    IconData = Crypto.Base64Encode(svgString),
  })
end

-- Function to update the toggle button state
function UpdateToggleButton(state)
  toggleState = state

  -- Update the SVG on the toggle button control
  SetToggleImage(DrawToggleButton())
  
  -- set descreet outputs
  if toggleState == true then 
    Controls.ToggleIsOff.Boolean = false
    Controls.ToggleIsOn.Boolean = true
  else 
    Controls.ToggleIsOn.Boolean = false
    Controls.ToggleIsOff.Boolean = true
  end
end

--[[Summary:
    Redraws the toggle image in its current state, without writing to the
    toggle state, the on/off outputs or the color fields.
    Workaround for touch panels that don't draw the SVG when they connect.
    The SVG comment is never visible. It makes every image different, so Q-SYS
    sees a change and sends it to the panel.
]]
function RefreshToggleButton()
  RefreshCount = RefreshCount + 1
  SetToggleImage(DrawToggleButton() .. "<!-- refresh " .. tostring(RefreshCount) .. " -->")
end



----------------------------------------------------------------------------------------
-- EventHandlers
----------------------------------------------------------------------------------------

-- Assign the update function to the button's event handler
Controls.ToggleButton.EventHandler = function(c)
  UpdateToggleButton(c.Boolean)
end

Controls.SetOn.EventHandler = function()
  Controls.ToggleButton.Boolean = true
  UpdateToggleButton(true)
end 

Controls.SetOff.EventHandler = function()
  Controls.ToggleButton.Boolean = false
  UpdateToggleButton(false)
end

Controls.Refresh.EventHandler = RefreshToggleButton

Controls.OnColor.EventHandler = UpdateColors
Controls.OffColor.EventHandler = UpdateColors


-- Initialize the toggle button with its initial state
SetInitialColors()
-- Controls.ToggleButton.Boolean = false
UpdateToggleButton(Controls.ToggleButton.Boolean)