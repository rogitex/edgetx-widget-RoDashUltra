local BAR_COMPONENTS = {}

--- LIBRARY'S
local lib_util = loadScript("/WIDGETS/RoDashUltra/lib/lib_util.lua")()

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
    timerLast = -1
}

local colors = {}
local status_colors = {}

---
--- Calculate's the status color of the battery bar
---
local function getBarColor(percentage)
    if percentage < 15 then
        return status_colors.status_red
    elseif percentage < 30 then
        return status_colors.status_yellow
    elseif percentage < 45 then
        return status_colors.status_orange
    else
        return status_colors.status_green
    end
end

---
--- Plays a voice notification when the battery capacity reaches 90, 80, 70, 60, 50, 40, 30, 20, or 10 percent.
--- When the battery percentage drops below 0, the "Low battery" notification is played 5 times.
---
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
--- This function MUST be called in the refresh function of main
---
--- Expected parameters in widget argument:
--- {
---  tlmCapacity            -- (required)
---  tlmBatteryPack         -- (required)
---  tlmAlarmPercentage     -- (required)
--- }
---
function BAR_COMPONENTS.refresh(widget)
    -- Calculate available percentage
    local availablePercentage = BAR_COMPONENTS.calcAvailableCapacityPercentage(widget)

    -- If sound call is necessary
    sound(availablePercentage)

end

---
--- Draws a fancy capacity bar
---
--- Expected (required) parameters:
--- {
---   raster    {
---                 x,                      -- (required)
---                 y,                      -- (required)
---                 column_width,           -- (required)
---                 row_height              -- (required)
---             },
---   widget    {
---                 tlmCapacity,            -- (required)
---                 tlmBatteryPack,         -- (required)
---                 tlmAlarmPercentage,     -- (required)
---                 tlmRqly,                -- (required)
---                 cellCount               -- (required)
---             }.
---   merge     {
---                 column,                     -- use <=1 for non-merging [ 0.1 .... n ]
---                 row                         -- use <=1 for non-merging [ 0.1 .... n ]
---             },
---   theme     {
---                 colors  {
---                     dark,
---                     deep,
---                     mild,
---                     medium,
---                     light,
---                     bright
---                 }
---                 status_colors {
---                     status_green,       -- status ok
---                     status_yellow,      -- status warning
---                     status_orange,      -- status warning
---                     status_red          -- status error
---                 },
---                 borders {
---                     header_field,
---                     label_value_field,
---                     selection_field
---                 }
---             }
--- }
---
function BAR_COMPONENTS.drawBar(par)
    local column_w = par.merge.column * par.raster.column_width
    local row_h = par.merge.row * par.raster.row_height
    colors = par.theme.colors
    status_colors = par.theme.status_colors

    lib_util.drawRoundedBorder(
            {
                x = par.raster.x + MARGIN,
                y = par.raster.y + MARGIN,
                w = column_w - MARGIN * 2,
                h = row_h - MARGIN * 2,
                radius = 10,
                thickness = par.theme.borders.label_value_field,
                borderColor = colors.medium,
                fillColor = colors.dark
            })

    local barW = column_w - MARGIN * 10
    local barH = row_h - MARGIN * 10
    local barX = par.raster.x + MARGIN * 5
    local barY = par.raster.y + MARGIN * 5
    local widget = par.widget

    -- Calculate available percentage
    local availablePercentage = BAR_COMPONENTS.calcAvailableCapacityPercentage(widget)
    local barColor = widget.tlmRqly > 0 and getBarColor(availablePercentage) or colors.deep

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
                colors.dark)
    end

    -- PERCENTAGE TEXT
    lcd.drawText(
            barX + 5,
            barY + 1,
            string.format(CAPACITY_PERCENTAGE_FORMAT, availablePercentage),
            DBLSIZE + colors.bright)

    -- USED CAPACITY TEXT
    lcd.drawText(
            barX + 100,
            barY + 1,
            string.format(USED_CAPACITY_FORMAT, widget.tlmCapacity),
            DBLSIZE + colors.bright)

    -- BATTERY PACK TEXT
    local batteryPack = string.format(BATTERY_PACK_FORMAT, widget.cellCount, widget.tlmBatteryPack)
    local wText = lcd.sizeText(batteryPack, DBLSIZE + colors.bright)
    local xText = barX + barW - wText - 5
    lcd.drawText(
            xText,
            barY + 1,
            batteryPack,
            DBLSIZE + colors.bright)

end

return BAR_COMPONENTS