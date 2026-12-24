local COMPONENTS = {}

---
--- Draws a filled rectangle with rounded border. Created bij chatGPT
---
local function drawRoundedBorder(x, y, w, h, radius, thickness, borderColor, fillColor)

    local r = radius
    local t = thickness
    local ri = r - t

    lcd.drawFilledRectangle(x+r, y, w-2*r, h, borderColor)
    lcd.drawFilledRectangle(x, y+r, w, h-2*r, borderColor)

    lcd.drawFilledCircle(x+r, y+r, r, borderColor)
    lcd.drawFilledCircle(x+w-r-1, y+r, r, borderColor)
    lcd.drawFilledCircle(x+r, y+h-r-1, r, borderColor)
    lcd.drawFilledCircle(x+w-r-1, y+h-r-1, r, borderColor)

    -- Binnenste vorm uitsparen
    lcd.drawFilledRectangle(x+r, y+t, w-2*r, h-2*t, fillColor)
    lcd.drawFilledRectangle(x+t, y+r, w-2*t, h-2*r, fillColor)

    lcd.drawFilledCircle(x+r, y+r, ri, fillColor)
    lcd.drawFilledCircle(x+w-r-1, y+r, ri, fillColor)
    lcd.drawFilledCircle(x+r, y+h-r-1, ri, fillColor)
    lcd.drawFilledCircle(x+w-r-1, y+h-r-1, ri, fillColor)

end

---
--- Helper function for calculating the margin from top using a specific text size
---
local function marginStartValueY(text_size)
    if text_size == MIDSIZE then
        return 22
    elseif text_size == DBLSIZE then
        return 17
    elseif text_size == XXLSIZE then
        return 27
    else
        return 1
    end
end

---
--- Draws a filled rectangle with rounded border with label and value text.
---
--- Expected parameters:
--- {
---   raster,               -- { x, y, column_width, row_height }
---   label,
---   value,
---   row_merge,            -- use 1 for non-merging
---   column_merge,         -- use 1 for non-merging
---   text_color,           -- text and border color
---   background_color,
---   text_size
--- }
---
function COMPONENTS.valueView(par)
    local MARGIN = 2;
    local column_w = par.column_merge * par.raster.column_width
    local row_h = par.row_merge * par.raster.row_height

    drawRoundedBorder(
            par.raster.x + MARGIN,
            par.raster.y + MARGIN,
            column_w - MARGIN * 2,
            row_h - MARGIN * 2,
            10,
            2,
            par.text_color,
            par.background_color
    )

    -- label
    lcd.drawText(
            par.raster.x + 12,
            par.raster.y + 5,
            par.label, SMLSIZE + SHADOWED + par.text_color)


    -- value
    local center_value_x = column_w / 2;
    local margin_start_y = marginStartValueY(par.text_size)
    local value_center = lcd.sizeText(par.value, par.text_size + SHADOWED + par.text_color) / 2
    lcd.drawText(
            par.raster.x + center_value_x - value_center,
            par.raster.y + margin_start_y,
            par.value,
            par.text_size + SHADOWED + par.text_color)

end

---
--- Draws a filled rectangle with rounded border and value text. Style is in header format.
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
function COMPONENTS.headerView(par)
    local MARGIN = 2;
    local column_w = par.column_merge * par.raster.column_width
    local row_h = par.raster.row_height * 0.7

    drawRoundedBorder(
            par.raster.x + MARGIN,
            par.raster.y + MARGIN,
            column_w - MARGIN * 2,
            row_h - MARGIN * 2,
            15,
            3,
            par.text_color,
            par.background_color
    )

    -- value
    local center_value_x = column_w / 2
    local margin_start_y = MARGIN * 3
    local value_center = lcd.sizeText(par.value, MIDSIZE + SHADOWED + par.text_color) / 2
    lcd.drawText(
            par.raster.x + center_value_x - value_center,
            par.raster.y + margin_start_y,
            par.value,
            MIDSIZE + SHADOWED + par.text_color)

end

return COMPONENTS