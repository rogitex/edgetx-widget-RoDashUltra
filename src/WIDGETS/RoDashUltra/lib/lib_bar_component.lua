local BAR_COMPONENTS = {}

local chunkUtil = loadScript("/WIDGETS/RoDashUltra/lib/lib_util.lua")
local lib_util = chunkUtil()

local MARGIN = 2
local SOUND_BATTERY_PERCENTAGE_FORMAT = "/WIDGETS/RoDashUltra/sounds/bat%d.wav"
local LOW_BATTERY_SOUND = "/SOUNDS/en/lowbat.wav"
local CAPACITY_PERCENTAGE_FORMAT = "%d%%"
local USED_CAPACITY_FORMAT = "%dmAh"
local BATTERY_PACK_FORMAT = "%dS%d"

local bar_settings = {
    nextPercentage = 90,
    lowBatteryCall = 5,
    intervalCall = 500, -- 10ms * 500 ==> 5 sec
    timerLast = -1,
    text_color = WHITE
}

local function getBarColor(percentage)
    if percentage < 15 then
        return lcd.RGB(235, 0, 0)
    elseif percentage < 30 then
        return lcd.RGB(232, 136, 0)
    elseif percentage < 45 then
        return lcd.RGB(224, 232, 0)
    else
        return lcd.RGB(0, 235, 0)
    end
end

local function sound(availablePercentage)
    if bar_settings.lowBatteryCall <= 0 then
        return
    end

    if availablePercentage < 0 then
        local now = getTime()
        if now - bar_settings.timerLast  >= bar_settings.intervalCall then
            bar_settings.timerLast = now
            bar_settings.lowBatteryCall = bar_settings.lowBatteryCall - 1
            playFile(LOW_BATTERY_SOUND)
        end
        return
    end

    if availablePercentage <= bar_settings.nextPercentage then
        local file = string.format(SOUND_BATTERY_PERCENTAGE_FORMAT, bar_settings.nextPercentage)
        playFile(file)
        bar_settings.nextPercentage = bar_settings.nextPercentage - 10
    end
end

-------


---
--- Resets the bar-settings to begin
---
function BAR_COMPONENTS.reset()
    bar_settings.nextPercentage = 90
    bar_settings.lowBatteryCall = 5
    bar_settings.timerLast = -1
end

---
--- Expected parameters in widget argument:
--- {
---  tlmCapacity            -- (required)
---  tlmBatteryPack         -- (required)
---  tlmAlarmPercentage     -- (required)
--- }
---
function BAR_COMPONENTS.calcAvailableCapacityPercentage(widget)
    if widget.tlmCapacity <= 0 then
        return 100
    end

    local calcUsedCapacity = (widget.tlmCapacity / widget.tlmBatteryPack) * 100
    local virtualUsedCapacity = (calcUsedCapacity / (100 - widget.tlmAlarmPercentage) * 100)
    return 100 - virtualUsedCapacity
end

---
--- Draws a fancy capacity bar
---
--- Expected (required) parameters:
--- {
---   raster,         {
---                       x,                      -- (required)
---                       y,                      -- (required)
---                       column_width,           -- (required)
---                       row_height              -- (required)
---                   }
---   widget,         {
---                       tlmCapacity,            -- (required)
---                       tlmBatteryPack,         -- (required)
---                       tlmAlarmPercentage,     -- (required)
---                       tlmRqly,                -- (required)
---                       cellCount               -- (required)
---                   }
---   row_merge,                                  -- use 1 for non-merging (required)
---   column_merge,                               -- use 1 for non-merging (required)
---   border_color,                               -- border color (required)
---   background_color                            -- (required)
--- }
---
function BAR_COMPONENTS.drawBar(par)
    local column_w = par.column_merge * par.raster.column_width
    local row_h = par.row_merge * par.raster.row_height

    lib_util.drawRoundedBorder(
            {
                x = par.raster.x + MARGIN,
                y = par.raster.y + MARGIN,
                w = column_w - MARGIN * 2,
                h = row_h - MARGIN * 2,
                radius = 10,
                thickness = 2,
                borderColor = par.border_color,
                fillColor = par.background_color
            })

    local barW = column_w - MARGIN * 2
    local barH = row_h - MARGIN * 2
    local barX = par.raster.x + MARGIN
    local barY = par.raster.y + MARGIN
    local widget = par.widget

    -- Calculate available percentage
    local availablePercentage = BAR_COMPONENTS.calcAvailableCapacityPercentage(widget)

    -- todo refactor sound outside the drawBar function!!
    -- If sound call is necessary
    -- sound(availablePercentage)
    -- todo end

    local barBackgroundColor = lcd.RGB(80, 80, 80)
    local barColor = widget.tlmRqly > 0 and getBarColor(availablePercentage) or barBackgroundColor

    -- INDICATOR
    local wBarAvailable = ((barW / 100) * availablePercentage)
    if availablePercentage > 0 then
        lcd.drawFilledRectangle(
                barX,
                barY,
                wBarAvailable < barW and wBarAvailable or barW,
                barH,
                barColor)
    end

    -- BACKGROUND
    if availablePercentage < 100 then
        local wBackgroundBar = barW - wBarAvailable
        local xBackgroundBar = barX + barW - wBackgroundBar
        lcd.drawFilledRectangle(
                xBackgroundBar < barX and barX or xBackgroundBar,
                barY,
                wBackgroundBar < barW and wBackgroundBar or barW,
                barH,
                barBackgroundColor)
    end

    local threshold = widget.tlmBatteryPack - ((widget.tlmAlarmPercentage / 100) * widget.tlmBatteryPack)
    local textColor = (threshold > widget.tlmCapacity and bar_settings.text_color or RED)

    -- PERCENTAGE TEXT
    lcd.drawText(
            barX + 5,
            barY + 1,
            string.format(CAPACITY_PERCENTAGE_FORMAT, availablePercentage),
            DBLSIZE + textColor)

    -- USED CAPACITY TEXT
    lcd.drawText(
            barX + 100,
            barY + 1,
            string.format(USED_CAPACITY_FORMAT, widget.tlmCapacity),
            DBLSIZE + textColor)

    -- BATTERY PACK TEXT
    local batteryPack = string.format(BATTERY_PACK_FORMAT, widget.cellCount, widget.tlmBatteryPack)
    local wText = lcd.sizeText(batteryPack, DBLSIZE + bar_settings.text_color)
    local xText = barX + barW - wText - 5
    lcd.drawText(
            xText,
            barY + 1,
            batteryPack,
            DBLSIZE + (widget.cellCount ~= 0 and bar_settings.text_color or RED))



end

---
--- Draws a filled rectangle with rounded border and text. Style is small and bold.
---
--- Expected parameters:
--- {
---   raster,               -- { x, y, column_width, row_height }
---   value,
---   column_merge,         -- use 1 for non-merging
---   text_color,           -- text and border color
---   background_color
--- }
---
function BAR_COMPONENTS.smallBoldTextView(par)
    local column_w = par.column_merge * par.raster.column_width
    local row_h = par.raster.row_height * 0.7

    lib_util.drawRoundedBorder(
            {
                x = par.raster.x + MARGIN,
                y = par.raster.y + MARGIN,
                w = column_w - MARGIN * 2,
                h = row_h - MARGIN * 2,
                radius = 15,
                thickness = 3,
                borderColor = par.text_color,
                fillColor = par.background_color
            })

    -- value
    local flags = MIDSIZE + SHADOWED + par.text_color
    local center_value_x = column_w / 2
    local row_center_y = row_h / 2
    local text_size_w, text_size_h = lcd.sizeText(par.value, flags)
    lcd.drawText(
            par.raster.x + center_value_x - (text_size_w / 2),
            par.raster.y + row_center_y - (text_size_h / 2),
            par.value,
            flags)
end

return BAR_COMPONENTS