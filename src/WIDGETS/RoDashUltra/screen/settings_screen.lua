local SETTINGS_SCREEN = {}

local NAME = "SETTINGS"

--- LIBRARY'S
local constants = loadScript("/WIDGETS/RoDashUltra/constants.lua")()
local lib_raster = loadScript("/WIDGETS/RoDashUltra/lib/lib_simple_raster.lua")()
local lib_view = loadScript("/WIDGETS/RoDashUltra/lib/lib_view_component.lua")()

-- Settings interaction modes
local MODE_NORMAL = 1
local MODE_SELECT = 2
local MODE_EDIT = 3

local ITEM_COUNT = 4
local mode = MODE_NORMAL
local selectedItem = 1

local theme = {}

---
--- Draw background
---
local function drawBackground(widget)
    local colors = theme.colors

    -- Fills the entire background
    lcd.drawFilledRectangle(
            0, 0,
            widget.zone.w, widget.zone.h,
            colors.dark
    )
end

---
--- Draw header
---
local function drawHeader(widget)

    -- Title
    lib_view.headerView({
        header_text = NAME,
        raster = lib_raster.getPosition(1, 1),
        merge = { row = 0.7, column = 5 },
        theme = theme
    })

end

---
--- Expected parameters:
--- {
---     itemNumber,
---     colors  {
---                 dark,
---                 mild,
---                 medium
---             }
--- }
---
local function getColorSelectableItem(par)
    local colors = par.colors
    return (mode ~= MODE_NORMAL and selectedItem == par.itemNumber) and (mode == MODE_EDIT and colors.medium or colors.mild) or colors.dark
end

---
--- Draw body
---
local function drawBody(widget)
    local colors = theme.colors
    local controller = widget.settingsController

    -- Battery pack selector
    lib_view.parameterView({
        raster = lib_raster.getPosition(2, 2),
        label_text = "Battery pack",
        parameter_text = widget.tlmBatteryPack or "-",
        merge = { row = 0.9, column = 3 },
        set_background_color = getColorSelectableItem({ itemNumber = 1, colors = colors }),
        theme = theme
    })

    -- Alarm percentage selector
    lib_view.parameterView({
        raster = lib_raster.getPosition(3, 2),
        label_text = "Battery alarm threshold",
        parameter_text = widget.tlmAlarmPercentage or "-",
        merge = { row = 0.9, column = 3 },
        set_background_color = getColorSelectableItem({ itemNumber = 2, colors = colors }),
        theme = theme
    })

    -- Color schema selector
    lib_view.parameterView({
        raster = lib_raster.getPosition(4, 2),
        label_text = "Color theme",
        parameter_text = constants.COLOR_NAMES[controller.get(widget, "dashboard_colors")],
        merge = { row = 0.9, column = 3 },
        set_background_color = getColorSelectableItem({ itemNumber = 3, colors = colors }),
        theme = theme
    })

    -- Border style selector
    lib_view.parameterView({
        raster = lib_raster.getPosition(5, 2),
        label_text = "Border thickness",
        parameter_text = constants.BORDER_STYLE_NAMES[controller.get(widget, "border_style")],
        merge = { row = 0.9, column = 3 },
        set_background_color = getColorSelectableItem({ itemNumber = 4, colors = colors }),
        theme = theme
    })

end

---
---
---
function SETTINGS_SCREEN.draw(widget)
    -- Draw background
    drawBackground(widget)

    -- Draw header components
    drawHeader(widget)

    -- Draw body components
    drawBody(widget)

end

function SETTINGS_SCREEN.reset(widget)
    SETTINGS_SCREEN.stopSelection()
end

---
---
---
function SETTINGS_SCREEN.refresh(widget)
    -- nothing needed
end

---
--- This function MUST be called one time in the create function of main!
---
--- Expected parameters:
--- {
---     screen_width,
---     screen_height,
---     column_count,
---     row_count,
---     theme   {
---         colors          {
---                             dark,
---                             deep,
---                             mild,
---                             medium,
---                             light,
---                             bright
---                         },
---        status_colors    {
---                             status_green,
---                             status_yellow,
---                             status_orange,
---                             status_red
---                         },
---         borders         {
---                             header_field,
---                             label_value_field,
---                             selection_field
---                         }
---             }
---
function SETTINGS_SCREEN.create(par)

    theme = par.theme

    lib_raster.createRaster({
        screen_width = par.screen_width,
        screen_height = par.screen_height,
        columns = par.column_count,
        rows = par.row_count
    })

end

---
--- Returned the name of the screen
---
function SETTINGS_SCREEN.getName()
    return NAME
end


---
--- Select next setting
---
function SETTINGS_SCREEN.selectNext()
    if mode ~= MODE_SELECT then
        return
    end

    selectedItem = selectedItem % ITEM_COUNT + 1
end

---
--- Select previous setting
---
function SETTINGS_SCREEN.selectPrevious()
    if mode ~= MODE_SELECT then
        return
    end

    selectedItem = (selectedItem - 2) % ITEM_COUNT + 1
end

---
--- Adjust selected setting forward
---
function SETTINGS_SCREEN.adjust(widget)
    if mode ~= MODE_EDIT then
        return
    end

    local controller = widget.settingsController

    if selectedItem == 1 then
        local total = #constants.BATTERY_CAPACITIES
        local currentValue = controller.get(widget, "battery_capacity")
        controller.set(widget, "battery_capacity",
                currentValue % total + 1)

    elseif selectedItem == 2 then
        local total = #constants.ALARM_CAP_PERCENTAGES
        local currentValue = controller.get(widget, "capacity_alarm_percentage")
        controller.set(widget, "capacity_alarm_percentage",
                currentValue % total + 1)

    elseif selectedItem == 3 then
        local total = #constants.DASHBOARD_COLORS
        local currentValue = controller.get(widget, "dashboard_colors")
        controller.set(widget, "dashboard_colors",
                currentValue % total + 1)

    elseif selectedItem == 4 then
        local total = #constants.BORDER_STYLES
        local currentValue = controller.get(widget, "border_style")
        controller.set(widget, "border_style",
                currentValue % total + 1)
    end
end

---
--- Adjust selected setting backwards
---
function SETTINGS_SCREEN.adjustPrevious(widget)
    if mode ~= MODE_EDIT then
        return
    end

    local controller = widget.settingsController

    if selectedItem == 1 then
        local total = #constants.BATTERY_CAPACITIES
        local currentValue = controller.get(widget, "battery_capacity")
        controller.set(widget, "battery_capacity",
                (currentValue - 2) % total + 1)

    elseif selectedItem == 2 then
        local total = #constants.ALARM_CAP_PERCENTAGES
        local currentValue = controller.get(widget, "capacity_alarm_percentage")
        controller.set(widget, "capacity_alarm_percentage",
                (currentValue - 2) % total + 1)

    elseif selectedItem == 3 then
        local total = #constants.DASHBOARD_COLORS
        local currentValue = controller.get(widget, "dashboard_colors")
        controller.set(widget, "dashboard_colors",
                (currentValue - 2) % total + 1)

    elseif selectedItem == 4 then
        local total = #constants.BORDER_STYLES
        local currentValue = controller.get(widget, "border_style")
        controller.set(widget, "border_style",
                (currentValue - 2) % total + 1)
    end
end

---
--- Get selected item
---
function SETTINGS_SCREEN.getSelected()
    return selectedItem
end

---
--- Screen focus
---
function SETTINGS_SCREEN.onFocus()
    selectedItem = 1
    mode = MODE_NORMAL
end

---
--- Enter selection mode
---
function SETTINGS_SCREEN.startSelection()
    selectedItem = 1
    mode = MODE_SELECT
end

---
--- Exit selection mode
---
function SETTINGS_SCREEN.stopSelection()
    selectedItem = 1
    mode = MODE_NORMAL
end

---
--- Enter edit mode
---
function SETTINGS_SCREEN.startEditing()
    if mode == MODE_SELECT then
        mode = MODE_EDIT
    end
end

---
--- Exit edit mode
---
function SETTINGS_SCREEN.stopEditing()
    if mode == MODE_EDIT then
        mode = MODE_SELECT
    end
end

---
--- State checks
---
function SETTINGS_SCREEN.isSelecting()
    return mode == MODE_SELECT
end

---
--- Edit mode check
---
function SETTINGS_SCREEN.isEditing()
    return mode == MODE_EDIT
end

---
--- Normal mode check
---
function SETTINGS_SCREEN.isNormal()
    return mode == MODE_NORMAL
end

return SETTINGS_SCREEN
