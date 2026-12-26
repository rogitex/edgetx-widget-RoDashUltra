local MAX_VALUE_SCREEN = {}

local NAME = "MAX. TELEMETRY VALUES"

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
        column_merge = 3,
        value = NAME,
        text_color = colors.light,
        background_color = colors.mild
    })

end

---
---
---
local function drawBody(widget)

    -- MAX HEADSPEED
    lib_textview.labelValueView({
        raster = lib_raster.getPosition(2, 1),
        label = "MAX HEADSPEED",
        value = string.format("%d RPM",widget.maxHeadspeed),
        row_merge = 1,
        column_merge = 1,
        text_color = colors.light,
        background_color = colors.dark
    })

    -- USED CAPACITY
    lib_textview.labelValueView({
        raster = lib_raster.getPosition(2, 2),
        label = "USED CAPACITY",
        value = string.format("%d mAh", widget.tlmCapacity),
        row_merge = 1,
        column_merge = 1,
        text_color = colors.light,
        background_color = colors.dark
    })

    -- MAX POWER
    lib_textview.labelValueView({
        raster = lib_raster.getPosition(2, 3),
        label = "MAX POWER",
        value = string.format("%.0f W", widget.maxPower),
        row_merge = 1,
        column_merge = 1,
        text_color = colors.light,
        background_color = colors.dark
    })

    -- MAX ESC VOLTAGE
    lib_textview.labelValueView({
        raster = lib_raster.getPosition(3, 1),
        label = "MAX ESC VOLTAGE",
        value = string.format("%.2f V", widget.maxEscVoltage),
        row_merge = 1,
        column_merge = 1,
        text_color = colors.light,
        background_color = colors.dark
    })

    -- MAX ESC CURRENT
    lib_textview.labelValueView({
        raster = lib_raster.getPosition(3, 2),
        label = "MAX ESC CURRENT",
        value = string.format("%.0f A", widget.maxEscCurrent),
        row_merge = 1,
        column_merge = 1,
        text_color = colors.light,
        background_color = colors.dark
    })

    -- MAX ESC TEMP
    lib_textview.labelValueView({
        raster = lib_raster.getPosition(3, 3),
        label = "MAX ESC TEMP",
        value = string.format("%.0f °C", widget.maxEscTemp),
        row_merge = 1,
        column_merge = 1,
        text_color = colors.light,
        background_color = colors.dark
    })

    -- MAX BEC VOLTAGE
    lib_textview.labelValueView({
        raster = lib_raster.getPosition(4, 1),
        label = "MAX BEC VOLTAGE",
        value = string.format("%.2f V", widget.maxBecVoltage),
        row_merge = 1,
        column_merge = 1,
        text_color = colors.light,
        background_color = colors.dark
    })

    -- MAX BEC CURRENT
    lib_textview.labelValueView({
        raster = lib_raster.getPosition(4, 2),
        label = "MAX BEC CURRENT",
        value = string.format("%.1f A", widget.maxBecCurrent),
        row_merge = 1,
        column_merge = 1,
        text_color = colors.light,
        background_color = colors.dark
    })

    -- MAX BEC TEMP
    lib_textview.labelValueView({
        raster = lib_raster.getPosition(4, 3),
        label = "MAX BEC TEMP",
        value = string.format("%.0f °C", widget.maxBecTemp),
        row_merge = 1,
        column_merge = 1,
        text_color = colors.light,
        background_color = colors.dark
    })

    -- MAX BEC TEMP
    lib_textview.labelValueView({
        raster = lib_raster.getPosition(5, 1),
        label = "WIDGET VERSION",
        value = constants.VERSION,
        row_merge = 1,
        column_merge = 1,
        text_color = colors.mild,
        background_color = colors.dark
    })

end

---
---
---
function MAX_VALUE_SCREEN.draw(widget)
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
function MAX_VALUE_SCREEN.reset(widget)
    -- nothing needed
end

---
---
---
function MAX_VALUE_SCREEN.refresh(widget)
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
function MAX_VALUE_SCREEN.create(par)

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
function MAX_VALUE_SCREEN.getName()
    return NAME
end


return MAX_VALUE_SCREEN