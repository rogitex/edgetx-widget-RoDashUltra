local MAX_VALUE_SCREEN = {}

local NAME = "MAX VALUES"

--- LIBRARY'S
local constants = loadScript("/WIDGETS/RoDashUltra/constants.lua")()
local lib_raster = loadScript("/WIDGETS/RoDashUltra/lib/lib_simple_raster.lua")()
local lib_view = loadScript("/WIDGETS/RoDashUltra/lib/lib_view_component.lua")()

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
        merge = { row = 0.7, column = 3 },
        theme = theme
    })

end

---
---
---
local function drawBody(widget)

    -- MAX HEADSPEED
    lib_view.parameterView({
        raster = lib_raster.getPosition(2, 1),
        label_text = "MAX HEADSPEED",
        parameter_text = string.format("%d RPM",widget.maxHeadspeed),
        merge = { row = 1, column = 1 },
        theme = theme
    })

    -- USED CAPACITY
    lib_view.parameterView({
        raster = lib_raster.getPosition(2, 2),
        label_text = "USED CAPACITY",
        parameter_text = string.format("%d mAh", widget.tlmCapacity),
        merge = { row = 1, column = 1 },
        theme = theme
    })

    -- MAX POWER
    lib_view.parameterView({
        raster = lib_raster.getPosition(2, 3),
        label_text = "MAX POWER",
        parameter_text = string.format("%.0f W", widget.maxPower),
        merge = { row = 1, column = 1 },
        theme = theme
    })

    -- MAX ESC VOLTAGE
    lib_view.parameterView({
        raster = lib_raster.getPosition(3, 1),
        label_text = "MAX ESC VOLTAGE",
        parameter_text = string.format("%.2f V", widget.maxEscVoltage),
        merge = { row = 1, column = 1 },
        theme = theme
    })

    -- MAX ESC CURRENT
    lib_view.parameterView({
        raster = lib_raster.getPosition(3, 2),
        label_text = "MAX ESC CURRENT",
        parameter_text = string.format("%.0f A", widget.maxEscCurrent),
        merge = { row = 1, column = 1 },
        theme = theme
    })

    -- MAX ESC TEMP
    lib_view.parameterView({
        raster = lib_raster.getPosition(3, 3),
        label_text = "MAX ESC TEMP",
        parameter_text = string.format("%.0f °C", widget.maxEscTemp),
        merge = { row = 1, column = 1 },
        theme = theme
    })

    -- MAX BEC VOLTAGE
    lib_view.parameterView({
        raster = lib_raster.getPosition(4, 1),
        label_text = "MAX BEC VOLTAGE",
        parameter_text = string.format("%.2f V", widget.maxBecVoltage),
        merge = { row = 1, column = 1 },
        theme = theme
    })

    -- MAX BEC CURRENT
    lib_view.parameterView({
        raster = lib_raster.getPosition(4, 2),
        label_text = "MAX BEC CURRENT",
        parameter_text = string.format("%.1f A", widget.maxBecCurrent),
        merge = { row = 1, column = 1 },
        theme = theme
    })

    -- MAX BEC TEMP
    lib_view.parameterView({
        raster = lib_raster.getPosition(4, 3),
        label_text = "MAX BEC TEMP",
        parameter_text = string.format("%.0f °C", widget.maxBecTemp),
        merge = { row = 1, column = 1 },
        theme = theme
    })

    local colors = theme.colors

    -- APP VERSION
    lib_view.parameterView({
        raster = lib_raster.getPosition(5, 2),
        label_text = "WIDGET VERSION",
        center_label = true,
        parameter_text = constants.VERSION,
        merge = { row = 1, column = 1 },
        theme = theme,
        set_background_color = colors.dark,
        set_label_color = colors.deep,
        set_text_color = colors.deep,
        set_border_color = colors.deep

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
function MAX_VALUE_SCREEN.create(par)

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
function MAX_VALUE_SCREEN.getName()
    return NAME
end


return MAX_VALUE_SCREEN