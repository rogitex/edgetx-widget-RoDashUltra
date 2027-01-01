local UTILS = {}

---
--- Draws a filled rectangle with rounded border. Created bij chatGPT
---
--- Expected parameters:
--- {
---     x,
---     y,
---     w,
---     h,
---     radius,
---     thickness,
---     borderColor,
---     fillColor
--- }
---
function UTILS.drawRoundedBorder(par)
    local radius = par.radius
    local thickness = par.thickness
    local ri = radius - thickness

    lcd.drawFilledRectangle(par.x + radius, par.y, par.w - 2 * radius, par.h, par.borderColor)
    lcd.drawFilledRectangle(par.x, par.y + radius, par.w, par.h - 2 * radius, par.borderColor)

    lcd.drawFilledCircle(par.x + radius, par.y + radius, radius, par.borderColor)
    lcd.drawFilledCircle(par.x + par.w - radius - 1, par.y + radius, radius, par.borderColor)
    lcd.drawFilledCircle(par.x + radius, par.y + par.h - radius - 1, radius, par.borderColor)
    lcd.drawFilledCircle(par.x + par.w - radius - 1, par.y + par.h - radius - 1, radius, par.borderColor)

    -- Binnenste vorm uitsparen
    lcd.drawFilledRectangle(par.x + radius, par.y + thickness, par.w - 2 * radius, par.h - 2 * thickness, par.fillColor)
    lcd.drawFilledRectangle(par.x + thickness, par.y + radius, par.w - 2 * thickness, par.h - 2 * radius, par.fillColor)

    lcd.drawFilledCircle(par.x + radius, par.y + radius, ri, par.fillColor)
    lcd.drawFilledCircle(par.x + par.w - radius - 1, par.y + radius, ri, par.fillColor)
    lcd.drawFilledCircle(par.x + radius, par.y + par.h - radius - 1, ri, par.fillColor)
    lcd.drawFilledCircle(par.x + par.w - radius - 1, par.y + par.h - radius - 1, ri, par.fillColor)

end

---
--- Draws a horizontal line with thickness option
---
--- Expected parameters:
--- {
---     x,
---     y,
---     width,
---     thickness,
---     color
--- }
---
function UTILS.drawHorizontalLine(x, y, width, thickness, color)
    for i = 0, thickness - 1 do
        lcd.drawLine(x, y + i, x + width, y + i, SOLID, color)
    end
end

---
--- Expected parameters:
---     timer
---
function UTILS.getTimeInMinAndSec(timer)
    local minutes = math.floor(timer / 60)
    local seconds = timer % 60
    return string.format("%02d:%02d", minutes, seconds)
end

---
--- Support of the TX battery voltage status
--- Pattern [ Voltage | >= 7.82  green | >= 7.48 yellow | >= 7.18 orange | red ]
---
--- Expected parameters:
--- {
---     current_voltage,
---     status_colors  {
---                         status_green,
---                         status_yellow,
---                         status_orange,
---                         status_red
---                     }
--- }
---
function UTILS.getTxBatteryColor(par)
    if par.current_voltage >= 7.65 then
        return par.status_colors.status_green
    elseif par.current_voltage >= 7.40 then
        return par.status_colors.status_yellow
    elseif par.current_voltage >= 7.25 then
        return par.status_colors.status_orange
    else
        return par.status_colors.status_red
    end
end

---
--- Expected parameters:
--- {
---     rqly,
---     status_colors  {
---                         status_green,
---                         status_yellow,
---                         status_orange,
---                         status_red
---                     }
--- }
---
function UTILS.getRqlyColor(par)
    if par.rqly == nil then
        return par.status_colors.status_red
    elseif par.rqly >= 80 then
        return par.status_colors.status_green
    elseif par.rqly >= 60 then
        return par.status_colors.status_yellow
    elseif par.rqly >= 40 then
        return par.status_colors.status_orange
    else
        return par.status_colors.status_red
    end
end

---
--- Expected parameters:
--- {
---     rss,
---     status_colors  {
---                         status_green,
---                         status_yellow,
---                         status_orange,
---                         status_red
---                     }
--- }
---
function UTILS.getRssColor(par)
    if par.rss == nil or par.rss == 0 then
        return par.status_colors.status_red
    elseif par.rss >= -98 then
        return par.status_colors.status_green
    elseif par.rss >= -103 then
        return par.status_colors.status_yellow
    elseif par.rss >= -108 then
        return par.status_colors.status_orange
    else
        return par.status_colors.status_red
    end
end

---
--- Expected parameters:
--- {
---     rsnr,
---     status_colors  {
---                         status_green,
---                         status_yellow,
---                         status_orange,
---                         status_red
---                     }
--- }
---
function UTILS.getRsnrColor(par)
    if par.rsnr == nil then
        return par.status_colors.status_red
    elseif par.rsnr >= 6 then
        return par.status_colors.status_green
    elseif par.rsnr >= 2 then
        return par.status_colors.status_yellow
    elseif par.rsnr >= 1 then
        return par.status_colors.status_orange
    else
        return par.status_colors.status_red
    end
end

---
---
---
function UTILS.getFieldId(source)
    local info = getFieldInfo(source)
    return info and info.id
end

---
---
---
function UTILS.getCellCount(inputVoltage)
    for cells = 1, 14 do
        local minVoltage = cells * 3.899
        local maxVoltage = cells * 4.201

        if inputVoltage >= minVoltage and inputVoltage <= maxVoltage then
            return cells
        end
    end

    return 0 -- ongeldige spanning
end

---
---
---
function UTILS.getMaxValue(maxValue, currentValue)
    if maxValue == nil or currentValue == nil then
        return 0
    end
    return currentValue > maxValue and currentValue or maxValue
end

---
--- Checks whether the given arm status indicates that the model is armed.
--- Even values indicate an armed state; odd values indicate a disarmed state.
--- Returns false if the arm status is nil.
---
--- @param arm_status number The current arm status of the model.
--- @return boolean True if armed, false if disarmed or nil.
---
function UTILS.isArmed(arm_status)
    if arm_status == nil then
        return false
    end

    return arm_status % 2 == 0
end


return UTILS