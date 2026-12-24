local COMPONENTS = {}

local MARGIN = 2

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
---Expected parameters:
--- {
---   raster,               -- { x, y, column_width, row_height }
---   row_merge,            -- use 1 for non-merging
---   column_merge          -- use 1 for non-merging
--- }
---
local function calculateTextSize(par)
    if par.column_merge <= 1 or par.raster.column_width <= 74 or par.raster.row_height <= 60 then
        return MIDSIZE
    elseif par.row_merge <= 1 then
        return DBLSIZE
    else
        return XXLSIZE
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
function COMPONENTS.labelValueView(par)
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
    local text_size = calculateTextSize({
        raster = par.raster,
        row_merge = par.row_merge,
        column_merge = par.column_merge
    })

    local flags = text_size + SHADOWED + par.text_color
    local column_center_x = column_w / 2
    local row_center_y = row_h / 2
    local text_size_w, text_size_h = lcd.sizeText(par.value, flags)
    lcd.drawText(
            par.raster.x + column_center_x - (text_size_w / 2),
            par.raster.y + row_center_y - (text_size_h / 2) + (MARGIN * 2),
            par.value,
            flags)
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
function COMPONENTS.smallBoldTextView(par)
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

return COMPONENTS