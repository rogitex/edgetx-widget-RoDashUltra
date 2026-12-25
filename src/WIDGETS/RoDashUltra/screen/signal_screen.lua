local SIGNAL_SCREEN = {}

--- LIBRARY'S
local lib_raster = loadScript("/WIDGETS/RoDashUltra/lib/lib_simple_raster.lua")()
local lib_textview = loadScript("/WIDGETS/RoDashUltra/lib/lib_textview_component.lua")()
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

end

---
--- Draw header
---
local function drawHeader(widget)

    -- Title
    lib_textview.textBoldView({
        raster = lib_raster.getPosition(1, 1),
        row_merge = 0.55,
        column_merge = 2,
        value = "RADIO SIGNAL ANALYZER",
        text_color = colors.light,
        background_color = colors.mild
    })

end

---
--- Draw body
---
local function drawBody(widget)

    -- Active RQLY signal
    lib_textview.labelValueView({
        raster = lib_raster.getPosition(2, 1),
        label = "ACTIVE RQLY",
        value = string.format("%d %%", widget.tlmRqly),
        row_merge = 1,
        column_merge = 1,
        text_color = colors.light,
        background_color = lib_util.getRqlyColor({
                rqly = widget.tlmRqly,
                colors = colors
            })
    })

    -- Active RSNR signal
    lib_textview.labelValueView({
        raster = lib_raster.getPosition(2, 2),
        label = "ACTIVE RSNR",
        value = string.format("%d db", widget.tlmRsnr),
        row_merge = 1,
        column_merge = 1,
        text_color = colors.light,
        background_color = lib_util.getRsnrColor({
            rsnr = widget.tlmRsnr,
            colors = colors
        })
    })

    -- Active 1RSS signal
    lib_textview.labelValueView({
        raster = lib_raster.getPosition(3, 1),
        label = "ACTIVE 1RSS",
        value = string.format("%d dBm", widget.tlm1Rss),
        row_merge = 1,
        column_merge = 1,
        text_color = colors.light,
        background_color = lib_util.getRssColor({
            rss = widget.tlm1Rss,
            colors = colors
        })
    })

    -- Active 2RSS signal
    lib_textview.labelValueView({
        raster = lib_raster.getPosition(3, 2),
        label = "ACTIVE 2RSS",
        value = string.format("%d dBm", widget.tlm2Rss),
        row_merge = 1,
        column_merge = 1,
        text_color = colors.light,
        background_color = lib_util.getRssColor({
            rss = widget.tlm2Rss,
            colors = colors
        })
    })

end

---
---
---
function SIGNAL_SCREEN.draw(widget)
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
function SIGNAL_SCREEN.reset()
    -- nothing needed
end

---
---
---
function SIGNAL_SCREEN.refresh(widget)
    -- nothing needed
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
function SIGNAL_SCREEN.create(par)

    colors = par.colors

    lib_raster.createRaster({
        screen_width = par.screen_width,
        screen_height = par.screen_height,
        columns = par.column_count,
        rows = par.row_count
    })

end

return SIGNAL_SCREEN