local TEXT_VIEW_COMPONENTS = {}

local chunkUtil = loadScript("/WIDGETS/RoDashUltra/lib/lib_util.lua")
local lib_util = chunkUtil()

local MARGIN = 2

---
--- Expected parameters:
--- {
---   raster,               -- { x, y, column_width, row_height }
---   row_merge,            -- use <=1 for non-merging [ 0.1 .... n ]
---   column_merge          -- use <=1 for non-merging [ 0.1 .... n ]
--- }
---
local function calculateTextSize(par)
    local column_w = par.raster.column_width * par.column_merge
    local row_h = par.raster.row_height * par.row_merge

    if par.column_merge <= 1 or  par.row_merge < 1 or column_w <= 74 or row_h <= 60 then
        return MIDSIZE
    elseif par.row_merge <= 1 then
        return DBLSIZE
    else
        return XXLSIZE
    end
end

---
--- Expected parameters:
--- {
---     value,
---     raster,         -- { x, y, column_width, row_height }
---     row_merge,      -- use <=1 for non-merging [ 0.1 .... n ]
---     column_merge,   -- use <=1 for non-merging [ 0.1 .... n ]
---     text_color,
---     margin          -- set 0 for no y-as margin
--- }
---
local function drawTextValue(par)
    local text_size = calculateTextSize({
        raster = par.raster,
        row_merge = par.row_merge,
        column_merge = par.column_merge
    })

    local column_w = par.column_merge * par.raster.column_width
    local row_h = par.row_merge * par.raster.row_height
    local flags = text_size + SHADOWED + par.text_color
    local column_center_x = column_w / 2
    local row_center_y = row_h / 2
    local text_size_w, text_size_h = lcd.sizeText(par.value, flags)
    lcd.drawText(
            par.raster.x + column_center_x - (text_size_w / 2),
            par.raster.y + row_center_y - (text_size_h / 2) + par.margin,
            par.value,
            flags)

end

---
--- Draws a filled rectangle with rounded border with label and value text.
---
--- Expected parameters:
--- {
---   raster,               -- { x, y, column_width, row_height }
---   label,
---   value,
---   row_merge,            -- use <=1 for non-merging [ 0.1 .... n ]
---   column_merge,         -- use <=1 for non-merging [ 0.1 .... n ]
---   text_color,           -- text and border color
---   background_color,
--- }
---
function TEXT_VIEW_COMPONENTS.labelValueView(par)
    local column_w = par.column_merge * par.raster.column_width
    local row_h = par.row_merge * par.raster.row_height

    lib_util.drawRoundedBorder({
                x = par.raster.x + MARGIN,
                y = par.raster.y + MARGIN,
                w = column_w - MARGIN * 2,
                h = row_h - MARGIN * 2,
                radius = 10,
                thickness = 2,
                borderColor = par.text_color,
                fillColor = par.background_color
            })

    -- label
    lcd.drawText(
            par.raster.x + 12,
            par.raster.y + 5,
            par.label, SMLSIZE + SHADOWED + par.text_color)

    -- value
    drawTextValue({
                value = par.value,
                raster = par.raster,
                row_merge = par.row_merge,
                column_merge = par.column_merge,
                text_color = par.text_color,
                margin = (MARGIN * 2)
            })

end

---
--- Draws a filled rectangle with rounded border and text. Style is small and bold.
---
--- Expected parameters:
--- {
---   raster,               -- { x, y, column_width, row_height }
---   value,
---   column_merge,         -- use <=1 for non-merging [ 0.1 .... n ]
---   row_merge,            -- use <=1 for non-merging [ 0.1 .... n ]
---   text_color,           -- text and border color
---   background_color
--- }
---
function TEXT_VIEW_COMPONENTS.textBoldView(par)
    local column_w = par.column_merge * par.raster.column_width
    local row_h = par.row_merge * par.raster.row_height

    lib_util.drawRoundedBorder({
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
    drawTextValue({
        value = par.value,
        raster = par.raster,
        row_merge = par.row_merge,
        column_merge = par.column_merge,
        text_color = par.text_color,
        margin = 0
    })

end

return TEXT_VIEW_COMPONENTS