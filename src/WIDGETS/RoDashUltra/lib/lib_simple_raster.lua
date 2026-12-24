local RASTER = {}

local columns = 6
local rows = 5

local startX = {}
local startY = {}

---
--- Function createRaster() must be called one time in the WIDGET create function!
---
function RASTER.createRaster(screen_w, screen_h)
    for row = 1, rows do
        startX[row] = {}
        startY[row] = {}

        for col = 1, columns do
            startX[row][col] = (col - 1) * screen_w / columns
            startY[row][col] = (row - 1) * screen_h / rows
        end
    end
end

---
--- Results: { x, y }
---
function RASTER.getPosition(row, column)
    return {
        x = startX[row][column],
        y = startY[row][column]
    }
end

---
--- Results: max row count
---
function RASTER.getMaxRows()
    return rows
end

---
--- Results: max column count
---
function RASTER.getMaxColumns()
    return columns
end

return RASTER