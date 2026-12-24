local RASTER = {}

--local columns = 6
--local rows = 5

local settings = {
    screen_width = 480,
    screen_height = 320,
    columns = 6,
    rows = 5,
    column_width = 0,
    row_height = 0
}

local startX = {}
local startY = {}

---
--- Function createRaster() must be called one time in the WIDGET create function!
---
--- Expected parameters:
--- {
---  screen_width,          -- example 480
---  screen_height,         -- example 320
---  columns,               -- min 1
---  rows                   -- min 1
--- }
---
function RASTER.createRaster(par)
    settings.screen_width = par.screen_width
    settings.screen_height = par.screen_height
    settings.columns = par.columns
    settings.rows = par.rows
    settings.column_width = par.screen_width / par.columns
    settings.column_height = par.screen_height / par.rows

    for row = 1, settings.rows do
        startX[row] = {}
        startY[row] = {}

        for col = 1, settings.columns do
            startX[row][col] = (col - 1) * settings.screen_width / settings.columns
            startY[row][col] = (row - 1) * settings.screen_height / settings.rows
        end
    end
end

---
--- Results:
--- {
---  x,             -- start position on x-as
---  y,             -- start position on y-as
---  column_width,
---  row_height
--- }
---
function RASTER.getPosition(row, column)
    return {
        x = startX[row][column],
        y = startY[row][column],
        column_width = settings.column_width,
        row_height = settings.row_height
    }
end

---
--- Results: max row count
---
function RASTER.getMaxRows()
    return settings.rows
end

---
--- Results: max column count
---
function RASTER.getMaxColumns()
    return settings.columns
end

return RASTER