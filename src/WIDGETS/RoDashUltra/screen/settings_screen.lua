local SETTINGS_SCREEN = {}

local NAME = "SETTINGS"

--- LIBRARY'S
local constants = loadScript("/WIDGETS/RoDashUltra/constants.lua")()
local lib_raster = loadScript("/WIDGETS/RoDashUltra/lib/lib_simple_raster.lua")()
local lib_textview = loadScript("/WIDGETS/RoDashUltra/lib/lib_textview_component.lua")()


local colors = {}

---
--- Draw background
---
local function drawBackground(widget)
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
    lib_textview.textBoldView({
        raster = lib_raster.getPosition(1, 1),
        row_merge = 0.7,
        column_merge = 5,
        value = NAME,
        text_color = colors.light,
        background_color = colors.mild
    })

end

---
--- Draw body
---
local function drawBody(widget)

    -- Battery pack selector
    lib_textview.labelValueView({
        raster = lib_raster.getPosition(2, 2),
        label = "BATTERY CAPACITY",
        value = widget.tlmBatteryPack and string.format("%d mAh", widget.tlmBatteryPack) or "-",
        row_merge = 0.9,
        column_merge = 3,
        text_color = colors.light,
        background_color = colors.dark
    })

    -- Alarm percentage selector
    lib_textview.labelValueView({
        raster = lib_raster.getPosition(3, 2),
        label = "ALARM LEVEL",
        value = widget.tlmAlarmPercentage and string.format("%d %%", widget.tlmAlarmPercentage) or "-",
        row_merge = 0.9,
        column_merge = 3,
        text_color = colors.light,
        background_color = colors.dark
    })

    -- Color schema selector
    lib_textview.labelValueView({
        raster = lib_raster.getPosition(4, 2),
        label = "COLOR SCHEMA",
        value = constants.COLOR_NAMES[widget.options.DashboardColors],
        row_merge = 0.9,
        column_merge = 3,
        text_color = colors.light,
        background_color = colors.dark
    })

end

---
---
---
function SETTINGS_SCREEN.draw(widget)
    -- Draw backgroud
    drawBackground(widget)

    -- Draw header components
    drawHeader(widget)

    -- Draw body components
    drawBody(widget)

end

---
---
---
function SETTINGS_SCREEN.reset(widget)
    -- nothing needed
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
---     colors  {
---                 dark,           -- background
---                 mild,           -- background
---                 light,          -- border and text
---                 status_green,   -- status ok
---                 status_yellow,  -- status warning
---                 status_orange,  -- status warning
---                 status_red      -- status error
---             }
---
function SETTINGS_SCREEN.create(par)

    colors = par.colors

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

return SETTINGS_SCREEN