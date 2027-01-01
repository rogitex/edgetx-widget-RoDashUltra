local FLY_SCREEN = {}

local NAME = "FLY"

--- LIBRARY'S
local lib_raster = loadScript("/WIDGETS/RoDashUltra/lib/lib_simple_raster.lua")()
local lib_view = loadScript("/WIDGETS/RoDashUltra/lib/lib_view_component.lua")()
local lib_bar = loadScript("/WIDGETS/RoDashUltra/lib/lib_bar_component.lua")()
local lib_util = loadScript("/WIDGETS/RoDashUltra/lib/lib_util.lua")()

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

    -- Draws a header line
    lib_util.drawHorizontalLine(
            0,47,
            widget.zone.w, 8,
            colors.mild
    )
end

---
--- Draw header
---
local function drawHeader(widget)

    -- Show timer
    lib_view.headerView({
        header_text = lib_util.getTimeInMinAndSec(widget.tlmTimer),
        raster = lib_raster.getPosition(1, 1),
        merge = { row = 0.7, column = 1 },
        theme = theme
    })

    -- Model name
    lib_view.headerView({
        header_text = model.getInfo().name,
        raster = lib_raster.getPosition(1, 2),
        merge = { row = 0.7, column = 3 },
        theme = theme
    })

    -- Signal icon
    lib_view.signalView({
        value = widget.tlmRqly,
        raster = lib_raster.getPosition(1, 5),
        merge = {
            row = 0.7,
            column = 1
        },
        theme = theme
    })

    -- The battery status of the radio
    local tx_battery_status_color = lib_util.getTxBatteryColor({
        current_voltage = widget.tlmTxVoltage,
        status_colors = theme.status_colors
    })

    lib_view.headerView({
        header_text = string.format("%.1fV", widget.tlmTxVoltage),
        raster = lib_raster.getPosition(1, 6),
        merge = { row = 0.7, column = 1 },
        theme = theme,
        set_background_color = tx_battery_status_color
    })

end

---
---
---
local function drawBody(widget)
    local colors = theme.colors

    -- HEADSPEED
    lib_view.parameterView({
        raster = lib_raster.getPosition(2, 1),
        label_text = "HEADSPEED RPM",
        parameter_text = widget.tlmHeadSpeed,
        merge = { row = 2, column = 3 },
        theme = theme
    })

    -- PID / RTE
    local pid = widget.tlmPid > 0 and string.format("%d", widget.tlmPid) or "-"
    local rte = widget.tlmRte > 0 and string.format("%d", widget.tlmRte) or "-"
    lib_view.parameterView({
        raster = lib_raster.getPosition(2, 4),
        label_text = "PID / RTE",
        center_label = true,
        parameter_text = string.format("%s / %s", pid ,rte),
        merge = { row = 1, column = 1 },
        theme = theme
    })

    -- ARMING
    lib_view.parameterView({
        raster = lib_raster.getPosition(3, 4),
        label_text = "ARMED",
        center_label = true,
        parameter_text = lib_util.isArmed(widget.tlmArmed) and "ON" or "OFF",
        merge = { row = 1, column = 1 },
        theme = theme
    })

    -- ESC VOLTAGE
    if widget.tlmEscVoltage ~= nil then
        lib_view.parameterView({
            raster = lib_raster.getPosition(2, 5),
            label_text = "ESC VOLTAGE",
            parameter_text = string.format("%.2f V", widget.tlmEscVoltage),
            merge = { row = 1, column = 2 },
            theme = theme,
            set_background_color = (widget.cellCount == 0) and theme.status_colors.status_red or colors.dark
        })
    end

    -- BEC VOLTAGE
    if widget.tlmBecVoltage ~= nil then
        lib_view.parameterView({
            raster = lib_raster.getPosition(3, 5),
            label_text = "BEC VOLTAGE",
            parameter_text = string.format("%.2f V", widget.tlmBecVoltage),
            merge = { row = 1, column = 2 },
            theme = theme
        })
    end

    -- ESC CURRENT
    if widget.tlmEscCurrent ~= nil then
        lib_view.parameterView({
            raster = lib_raster.getPosition(4, 1),
            label_text = "ESC CURRENT",
            parameter_text = string.format("%.1f A", widget.tlmEscCurrent),
            merge = { row = 1, column = 2 },
            theme = theme
        })
    end

    -- BEC CURRENT
    if widget.tlmBecCurrent ~= nil then
        lib_view.parameterView({
            raster = lib_raster.getPosition(4, 3),
            label_text = "BEC CURRENT",
            parameter_text = string.format("%.2f A", widget.tlmBecCurrent),
            merge = { row = 1, column = 2 },
            theme = theme
        })
    end

    -- BEC TEMP
    if widget.tlmBecTemp ~= nil then
        lib_view.parameterView({
            raster = lib_raster.getPosition(4, 5),
            label_text = "BEC TEMP",
            center_label = true,
            parameter_text = string.format("%.0f°C", widget.tlmBecTemp),
            merge = { row = 1, column = 1 },
            theme = theme
        })
    end

    -- ESC TEMP
    if widget.tlmEscTemp ~= nil then
        lib_view.parameterView({
            raster = lib_raster.getPosition(4, 6),
            label_text = "ESC TEMP",
            center_label = true,
            parameter_text = string.format("%.0f°C", widget.tlmEscTemp),
            merge = { row = 1, column = 1 },
            theme = theme
        })
    end

    -- BATTERY BAR
    lib_bar.drawBar({
        raster = lib_raster.getPosition(5, 1),
        merge = { row = 1, column = 6 },
        widget = widget,
        theme = theme
    })

end

---
---
---
function FLY_SCREEN.draw(widget)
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
function FLY_SCREEN.reset(widget)
    lib_bar.reset()
end

---
---
---
function FLY_SCREEN.refresh(widget)
    lib_bar.refresh(widget)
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
function FLY_SCREEN.create(par)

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
function FLY_SCREEN.getName()
    return NAME
end

return FLY_SCREEN