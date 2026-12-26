-- Track current color for cycling between black and green
local isBlack = true

function initUi()
  app.registerUi({["menu"] = "Open File", ["callback"] = "open_file", ["accelerator"] = "w"})
  app.registerUi({["menu"] = "Pen", ["callback"] = "pen", ["accelerator"] = "a"})
  app.registerUi({["menu"] = "Select Region", ["callback"] = "lasso", ["accelerator"] = "s"})
  app.registerUi({["menu"] = "Eraser", ["callback"] = "eraser", ["accelerator"] = "d"})
  app.registerUi({["menu"] = "Zoom Fit", ["callback"] = "zoom_fit", ["accelerator"] = "r"})
  app.registerUi({["menu"] = "Cycle Black/Green", ["callback"] = "cycle_color", ["accelerator"] = "f"})
  app.registerUi({["menu"] = "New Page after", ["callback"] = "new_page_after", ["accelerator"] = "n"})
  app.registerUi({["menu"] = "Paste", ["callback"] = "paste", ["accelerator"] = "v"})
end

function open_file()
  app.uiAction({["action"] = "ACTION_OPEN"})
end

function pen()
  app.uiAction({["action"] = "ACTION_TOOL_PEN"})
end

function lasso()
  app.uiAction({["action"] = "ACTION_TOOL_SELECT_REGION"})
end

function eraser()
  app.uiAction({["action"] = "ACTION_TOOL_ERASER"})
end

function zoom_fit()
  app.uiAction({["action"] = "ACTION_ZOOM_FIT"})
end

function cycle_color()
  app.uiAction({["action"] = "ACTION_TOOL_PEN"})
  if isBlack then
    app.changeToolColor({["color"] = 0x00A000, ["tool"] = "pen"})
    isBlack = false
  else
    app.changeToolColor({["color"] = 0x000000, ["tool"] = "pen"})
    isBlack = true
  end
end

function new_page_after()
  app.uiAction({["action"] = "ACTION_NEW_PAGE_AFTER"})
  app.uiAction({["action"] = "ACTION_TOOL_PEN"}) -- optional: ensures pen is active
  app.changeCurrentPageBackground("ruled")
end

function paste()
  app.uiAction({["action"] = "ACTION_PASTE"})
end
