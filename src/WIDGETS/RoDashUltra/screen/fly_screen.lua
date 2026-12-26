local FLY_SCREEN = {}

local NAME = "FLY"

--- LIBRARY'S
local lib_raster = loadScript("/WIDGETS/RoDashUltra/lib/lib_simple_raster.lua")()
local lib_textview = loadScript("/WIDGETS/RoDashUltra/lib/lib_textview_component.lua")()
local lib_bar = loadScript("/WIDGETS/RoDashUltra/lib/lib_bar_component.lua")()
local lib_util = loadScript("/WIDGETS/RoDashUltra/lib/lib_util.lua")()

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
    lib_textview.textBoldView({
        raster = lib_raster.getPosition(1, 1),
        row_merge = 0.7,
        column_merge = 1,
        value = lib_util.getTimeInMinAndSec(widget.tlmTimer),
        text_color = colors.light,
        background_color = colors.mild
    })

    -- Model name
    lib_textview.textBoldView({
        raster = lib_raster.getPosition(1, 2),
        row_merge = 0.7,
        column_merge = 4,
        value = model.getInfo().name,
        text_color = colors.light,
        background_color = colors.mild
    })

    local tx_battery_status_color = lib_util.getTxBatteryColor({
        current_voltage = widget.tlmTxVoltage,
        colors = colors
    })

    -- The battery status of the radio
    lib_textview.textBoldView({
        raster = lib_raster.getPosition(1, 6),
        row_merge = 0.7,
        column_merge = 1,
        value = string.format("%.1fV", widget.tlmTxVoltage),
        text_color = colors.light,
        background_color = tx_battery_status_color
    })

end

---
---
---
local function drawBody(widget)

    -- HEADSPEED
    lib_textview.labelValueView({
        raster = lib_raster.getPosition(2, 1),
        label = "HEADSPEED RPM",
        value = lib_util.isArmed(widget.tlmArmed) and "ARMED" or widget.tlmHeadSpeed,
        row_merge = 2,
        column_merge = 3,
        text_color = colors.light,
        background_color = colors.dark
    })

    -- ESC TEMP
    lib_textview.labelValueView({
        raster = lib_raster.getPosition(2, 4),
        label = "ESC TEMP",
        value = string.format("%.0f°C", widget.tlmEscTemp),
        row_merge = 1,
        column_merge = 1,
        text_color = colors.light,
        background_color = colors.dark
    })

    -- ESC VOLTAGE
    lib_textview.labelValueView({
        raster = lib_raster.getPosition(2, 5),
        label = "ESC VOLTAGE",
        value = string.format("%.2f V", widget.tlmEscVoltage),
        row_merge = 1,
        column_merge = 2,
        text_color = colors.light,
        background_color = (widget.cellCount == 0) and colors.status_red or colors.dark
    })

    -- BEC TEMP
    if widget.tlmBecTemp ~= nil then
        lib_textview.labelValueView({
            raster = lib_raster.getPosition(3, 4),
            label = "BEC TEMP",
            value = string.format("%.0f°C", widget.tlmBecTemp),
            row_merge = 1,
            column_merge = 1,
            text_color = colors.light,
            background_color = colors.dark
        })
    end

    -- BEC VOLTAGE
    if widget.tlmBecVoltage ~= nil then
        lib_textview.labelValueView({
            raster = lib_raster.getPosition(3, 5),
            label = "BEC VOLTAGE",
            value = string.format("%.2f V", widget.tlmBecVoltage),
            row_merge = 1,
            column_merge = 2,
            text_color = colors.light,
            background_color = colors.dark
        })
    end

    -- ESC CURRENT
    lib_textview.labelValueView({
        raster = lib_raster.getPosition(4, 1),
        label = "ESC CURRENT",
        value = string.format("%.1f A", widget.tlmEscCurrent),
        row_merge = 1,
        column_merge = 2,
        text_color = colors.light,
        background_color = colors.dark
    })

    -- BEC CURRENT
    if widget.tlmBecCurrent ~= nil then
        lib_textview.labelValueView({
            raster = lib_raster.getPosition(4, 3),
            label = "BEC CURRENT",
            value = string.format("%.2f A", widget.tlmBecCurrent),
            row_merge = 1,
            column_merge = 2,
            text_color = colors.light,
            background_color = colors.dark
        })
    end

    if widget.tlmPid ~= nil then
        lib_textview.labelValueView({
            raster = lib_raster.getPosition(4, 5),
            label = "PID",
            value = widget.tlmPid > 0 and string.format("%d", widget.tlmPid) or "-",
            row_merge = 1,
            column_merge = 1,
            text_color = colors.light,
            background_color = colors.dark
        })
    end

    if widget.tlmRte ~= nil then
        lib_textview.labelValueView({
            raster = lib_raster.getPosition(4, 6),
            label = "RTE",
            value = widget.tlmRte > 0 and string.format("%d", widget.tlmRte) or "-",
            row_merge = 1,
            column_merge = 1,
            text_color = colors.light,
            background_color = colors.dark
        })
    end

    -- BATTERY BAR
    lib_bar.drawBar({
        raster = lib_raster.getPosition(5, 1),
        widget = widget,
        row_merge = 1,
        column_merge = 6,
        border_color = colors.light,
        background_color = colors.dark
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
function FLY_SCREEN.create(par)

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
function FLY_SCREEN.getName()
    return NAME
end

return FLY_SCREEN