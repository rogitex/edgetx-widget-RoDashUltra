local VIEW_COMPONENTS = {}

--- LIBRARY'S
local lib_util = loadScript("/WIDGETS/RoDashUltra/lib/lib_util.lua")()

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
---     margin,         -- set 0 for no y-as margin
---     set_text_size   -- optional, to overrule the size of the text
--- }
---
local function drawTextValue(par)
    local text_size = par.set_text_size or
            calculateTextSize({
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
--- Draws a header component to the screen.
---
--- Expected parameters:
--- {
---   header_text,
---   raster,                               -- { x, y, column_width, row_height }
---   merge {
---             column,                     -- use <=1 for non-merging [ 0.1 .... n ]
---             row                         -- use <=1 for non-merging [ 0.1 .... n ]
---          }
---   theme   {
---         colors  {
---                     dark,
---                     deep,
---                     mild,
---                     medium,
---                     light,
---                     bright
---                 },
---         borders {
---                     header_field,
---                     label_value_field,
---                     selection_field
---                 }
---             },
---     set_background_color,   -- optional, to overrule the colors from theme.colors
---     set_text_color,         -- optional, to overrule the colors from theme.colors
---     set_border_color        -- optional, to overrule the colors from theme.colors
---     set_text_size           -- optional, to overrule the size of the text
---
function VIEW_COMPONENTS.headerView(par)
    local column_w = par.merge.column * par.raster.column_width
    local row_h = par.merge.row * par.raster.row_height
    local fill_collor = par.set_background_color or par.theme.colors.mild
    local text_color = par.set_text_color or par.theme.colors.bright
    local border_color = par.set_border_color or par.theme.colors.medium

    lib_util.drawRoundedBorder({
        x = par.raster.x + MARGIN,
        y = par.raster.y + MARGIN,
        w = column_w - MARGIN * 2,
        h = row_h - MARGIN * 2,
        radius = 15,
        thickness = par.theme.borders.header_field,
        borderColor = border_color,
        fillColor = fill_collor
    })

    -- value
    drawTextValue({
        value = par.header_text,
        raster = par.raster,
        row_merge = par.merge.row,
        column_merge = par.merge.column,
        text_color = text_color,
        margin = 0,
        set_text_size = par.set_text_size
    })

end

---
--- Draws a parameter component with label to the screen.
---
--- Expected parameters:
--- {
---   label_text,
---   center_label,     -- optional, true to center label horizontally
---   parameter_text,
---   raster,           -- { x, y, column_width, row_height }
---   merge {
---             column,                     -- use <=1 for non-merging [ 0.1 .... n ]
---             row                         -- use <=1 for non-merging [ 0.1 .... n ]
---          }
---   theme   {
---         colors  {
---                     dark,
---                     deep,
---                     mild,
---                     medium,
---                     light,
---                     bright
---                 },
---         borders {
---                     header_field,
---                     label_value_field,
---                     selection_field
---                 }
---             },
---     set_background_color,   -- optional, to overrule the colors from theme.colors
---     set_label_color,        -- optional, to overrule the colors from theme.colors
---     set_text_color,         -- optional, to overrule the colors from theme.colors
---     set_border_color        -- optional, to overrule the colors from theme.colors
---
function VIEW_COMPONENTS.parameterView(par)
    local column_w = par.merge.column * par.raster.column_width
    local row_h = par.merge.row * par.raster.row_height

    local label_color = par.set_label_color or (par.set_background_color and par.theme.colors.bright) or par.theme.colors.light
    local fill_color = par.set_background_color or par.theme.colors.dark
    local text_color = par.set_text_color or par.theme.colors.bright
    local border_color = par.set_border_color or par.theme.colors.medium

    lib_util.drawRoundedBorder({
        x = par.raster.x + MARGIN,
        y = par.raster.y + MARGIN,
        w = column_w - MARGIN * 2,
        h = row_h - MARGIN * 2,
        radius = 10,
        thickness = par.theme.borders.label_value_field,
        borderColor = border_color,
        fillColor = fill_color
    })

    -- label
    local label_flags = SMLSIZE + SHADOWED + label_color

    if par.center_label then
        local label_w = lcd.sizeText(par.label_text, label_flags)
        lcd.drawText(
                par.raster.x + (column_w - label_w) / 2,
                par.raster.y + 5,
                par.label_text,
                label_flags)
    else
        lcd.drawText(
                par.raster.x + 12,
                par.raster.y + 5,
                par.label_text,
                label_flags)
    end

    -- value
    drawTextValue({
        value = par.parameter_text,
        raster = par.raster,
        row_merge = par.merge.row,
        column_merge = par.merge.column,
        text_color = text_color,
        margin = (MARGIN * 2)
    })
end

---
--- Draws a signal strength indicator component.
---
--- Expected parameters:
--- {
---   value,                                  -- RQly (required)
---   raster,                                 -- { x, y, column_width, row_height }
---   merge {
---             column,
---             row
---         },
---   theme {
---         colors,
---         borders
---         }
--- }
---
function VIEW_COMPONENTS.signalView(par)
    local column_w = par.merge.column * par.raster.column_width
    local row_h = par.merge.row * par.raster.row_height
    local colors = par.theme.colors
    local value = par.value

    -- Determine signal color and number of bars
    local signal_color = colors.deep
    local bars = 5

    if type(value) == "number" then
        signal_color = colors.bright
        if value >= 95 then
            bars = 5
        elseif value >= 80 then
            bars = 4
        elseif value >= 60 then
            bars = 3
        elseif value >= 40 then
            bars = 2
        elseif value > 0 then
            bars = 1
        else
            signal_color = colors.deep
            bars = 5
        end
    end

    -- Header background and rounded border
    lib_util.drawRoundedBorder({
        x = par.raster.x + MARGIN,
        y = par.raster.y + MARGIN,
        w = column_w - MARGIN * 2,
        h = row_h - MARGIN * 2,
        radius = 15,
        thickness = par.theme.borders.header_field,
        borderColor = colors.medium,
        fillColor = colors.mild
    })

    -- Signal icon dimensions
    local icon_margin = 8
    local icon_w = (column_w - icon_margin * 2) * 0.8
    local icon_h = row_h - icon_margin * 2

    -- Keep icon proportional
    local bar_gap = 2
    local bar_width = math.floor((icon_w - bar_gap * 4) / 5)

    -- Center icon horizontally and vertically
    local total_width = bar_width * 5 + bar_gap * 4
    local start_x = par.raster.x + (column_w - total_width) / 2
    local start_y = par.raster.y + (row_h - icon_h) / 2

    for i = 1, 5 do
        local bar_height = math.floor(icon_h * i / 5)
        local bar_x = start_x + (i - 1) * (bar_width + bar_gap)
        local bar_y = start_y + icon_h - bar_height
        if i <= bars then
            lcd.drawFilledRectangle(
                    bar_x,
                    bar_y,
                    bar_width,
                    bar_height,
                    signal_color
            )
        end
    end
end

return VIEW_COMPONENTS