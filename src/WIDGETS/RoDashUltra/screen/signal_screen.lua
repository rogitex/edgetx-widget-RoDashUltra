local SIGNAL_SCREEN = {}

local NAME = "RADIO SIGNAL ANALYZER"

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
        row_merge = 0.7,
        column_merge = 3,
        value = NAME,
        text_color = colors.light,
        background_color = colors.mild
    })

end

---
--- Draw body
---
local function drawBody(widget)

    -- RQLY signal
    lib_textview.labelValueView({
        raster = lib_raster.getPosition(2, 1),
        label = "ACTUAL RQLY",
        value = widget.tlmRqly and string.format("%d %%", widget.tlmRqly) or "-",
        row_merge = 1,
        column_merge = 1,
        text_color = colors.light,
        background_color = widget.tlmRqly and lib_util.getRqlyColor({
                rqly = widget.tlmRqly,
                colors = colors
            }) or colors.dark
    })

    -- RQLY+ signal
    lib_textview.labelValueView({
        raster = lib_raster.getPosition(2, 2),
        label = "RQLY MAX",
        value = widget.tlmRqlyMax and string.format("%d %%", widget.tlmRqlyMax) or "-",
        row_merge = 1,
        column_merge = 1,
        text_color = colors.light,
        background_color = widget.tlmRqlyMax and lib_util.getRqlyColor({
            rqly = widget.tlmRqlyMax,
            colors = colors
        }) or colors.dark
    })

    -- RQLY- signal
    lib_textview.labelValueView({
        raster = lib_raster.getPosition(2, 3),
        label = "RQLY MIN",
        value = widget.tlmRqlyMin and string.format("%d %%", widget.tlmRqlyMin) or "-",
        row_merge = 1,
        column_merge = 1,
        text_color = colors.light,
        background_color = widget.tlmRqlyMin and lib_util.getRqlyColor({
            rqly = widget.tlmRqlyMin,
            colors = colors
        }) or colors.dark
    })

    -- RSNR signal
    lib_textview.labelValueView({
        raster = lib_raster.getPosition(3, 1),
        label = "ACTUAL RSNR",
        value = widget.tlmRsnr and string.format("%d db", widget.tlmRsnr) or "-",
        row_merge = 1,
        column_merge = 1,
        text_color = colors.light,
        background_color = widget.tlmRsnr and lib_util.getRsnrColor({
            rsnr = widget.tlmRsnr,
            colors = colors
        }) or colors.dark
    })

    -- RSNR+ signal
    lib_textview.labelValueView({
        raster = lib_raster.getPosition(3, 2),
        label = "RSNR MAX",
        value = widget.tlmRsnrMax and string.format("%d db", widget.tlmRsnrMax) or "-",
        row_merge = 1,
        column_merge = 1,
        text_color = colors.light,
        background_color = widget.tlmRsnrMax and lib_util.getRsnrColor({
            rsnr = widget.tlmRsnrMax,
            colors = colors
        }) or colors.dark
    })

    -- RSNR- signal
    lib_textview.labelValueView({
        raster = lib_raster.getPosition(3, 3),
        label = "RSNR MIN",
        value = widget.tlmRsnrMin and string.format("%d db", widget.tlmRsnrMin) or "-",
        row_merge = 1,
        column_merge = 1,
        text_color = colors.light,
        background_color = widget.tlmRsnrMin and lib_util.getRsnrColor({
            rsnr = widget.tlmRsnrMin,
            colors = colors
        }) or colors.dark
    })

    -- 1RSS signal
    lib_textview.labelValueView({
        raster = lib_raster.getPosition(4, 1),
        label = "ACTUAL 1RSS",
        value = widget.tlm1Rss and string.format("%d dBm", widget.tlm1Rss) or "-",
        row_merge = 1,
        column_merge = 1,
        text_color = colors.light,
        background_color = widget.tlm1Rss and lib_util.getRssColor({
            rss = widget.tlm1Rss,
            colors = colors
        }) or colors.dark
    })

    -- 1RSS+ signal
    lib_textview.labelValueView({
        raster = lib_raster.getPosition(4, 2),
        label = "1RSS MAX",
        value = widget.tlm1RssMax and string.format("%d dBm", widget.tlm1RssMax) or "-",
        row_merge = 1,
        column_merge = 1,
        text_color = colors.light,
        background_color = widget.tlm1RssMax and lib_util.getRssColor({
            rss = widget.tlm1RssMax,
            colors = colors
        }) or colors.dark
    })

    -- 1RSS- signal
    lib_textview.labelValueView({
        raster = lib_raster.getPosition(4, 3),
        label = "1RSS MIN",
        value = widget.tlm1RssMin and string.format("%d dBm", widget.tlm1RssMin) or "-",
        row_merge = 1,
        column_merge = 1,
        text_color = colors.light,
        background_color = widget.tlm1RssMin and lib_util.getRssColor({
            rss = widget.tlm1RssMin,
            colors = colors
        }) or colors.dark
    })

    -- 2RSS signal
    lib_textview.labelValueView({
        raster = lib_raster.getPosition(5, 1),
        label = "ACTUAL 2RSS",
        value = widget.tlm2Rss and string.format("%d dBm", widget.tlm2Rss) or "-",
        row_merge = 1,
        column_merge = 1,
        text_color = colors.light,
        background_color = widget.tlm2Rss and lib_util.getRssColor({
            rss = widget.tlm2Rss,
            colors = colors
        }) or colors.dark
    })

    -- 2RSS+ signal
    lib_textview.labelValueView({
        raster = lib_raster.getPosition(5, 2),
        label = "2RSS MAX",
        value = widget.tlm2RssMax and string.format("%d dBm", widget.tlm2RssMax) or "-",
        row_merge = 1,
        column_merge = 1,
        text_color = colors.light,
        background_color = widget.tlm2RssMax and lib_util.getRssColor({
            rss = widget.tlm2RssMax,
            colors = colors
        }) or colors.dark
    })

    -- 2RSS- signal
    lib_textview.labelValueView({
        raster = lib_raster.getPosition(5, 3),
        label = "2RSS MIN",
        value = widget.tlm1RssMin and string.format("%d dBm", widget.tlm2RssMin) or "-",
        row_merge = 1,
        column_merge = 1,
        text_color = colors.light,
        background_color = widget.tlm2RssMin and lib_util.getRssColor({
            rss = widget.tlm2RssMin,
            colors = colors
        }) or colors.dark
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
function SIGNAL_SCREEN.reset(widget)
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

---
--- Returned the name of the screen
---
function SIGNAL_SCREEN.getName()
    return NAME
end

return SIGNAL_SCREEN