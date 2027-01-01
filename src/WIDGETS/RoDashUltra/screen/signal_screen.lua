local SIGNAL_SCREEN = {}

local NAME = "RADIO SIGNAL ANALYZER"

--- LIBRARY'S
local lib_raster = loadScript("/WIDGETS/RoDashUltra/lib/lib_simple_raster.lua")()
local lib_view = loadScript("/WIDGETS/RoDashUltra/lib/lib_view_component.lua")()
local lib_util = loadScript("/WIDGETS/RoDashUltra/lib/lib_util.lua")()

local theme = {}


---
--- Draw background
---
local function drawBackground(widget)
    local colors = theme.colors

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
    lib_view.headerView({
        header_text = NAME,
        raster = lib_raster.getPosition(1, 1),
        merge = { row = 0.7, column = 3 },
        theme = theme
    })

end

---
--- Draw body
---
local function drawBody(widget)
    local colors = theme.colors

    -- RQLY signal
    lib_view.parameterView({
        raster = lib_raster.getPosition(2, 1),
        label_text = "RQLY",
        parameter_text = widget.tlmRqly and string.format("%d %%", widget.tlmRqly) or "-",
        merge = { row = 1, column = 1 },
        set_background_color = widget.tlmRqly and lib_util.getRqlyColor({
            rqly = widget.tlmRqly,
            status_colors = theme.status_colors
        }) or colors.dark,
        theme = theme
    })

    -- RQLY+ signal
    lib_view.parameterView({
        raster = lib_raster.getPosition(2, 2),
        label_text = "RQLY MAX",
        parameter_text = widget.tlmRqlyMax and string.format("%d %%", widget.tlmRqlyMax) or "-",
        merge = { row = 1, column = 1 },
        set_background_color = widget.tlmRqlyMax and lib_util.getRqlyColor({
            rqly = widget.tlmRqlyMax,
            status_colors = theme.status_colors
        }) or colors.dark,
        theme = theme
    })


    -- RQLY- signal
    lib_view.parameterView({
        raster = lib_raster.getPosition(2, 3),
        label_text = "RQLY MIN",
        parameter_text = widget.tlmRqlyMin and string.format("%d %%", widget.tlmRqlyMin) or "-",
        merge = { row = 1, column = 1 },
        set_background_color = widget.tlmRqlyMin and lib_util.getRqlyColor({
            rqly = widget.tlmRqlyMin,
            status_colors = theme.status_colors
        }) or colors.dark,
        theme = theme
    })

    -- RSNR signal
    lib_view.parameterView({
        raster = lib_raster.getPosition(3, 1),
        label_text = "RSNR",
        parameter_text = widget.tlmRsnr and string.format("%d db", widget.tlmRsnr) or "-",
        merge = { row = 1, column = 1 },
        set_background_color = widget.tlmRsnr and lib_util.getRsnrColor({
            rsnr = widget.tlmRsnr,
            status_colors = theme.status_colors
        }) or colors.dark,
        theme = theme
    })

    -- RSNR+ signal
    lib_view.parameterView({
        raster = lib_raster.getPosition(3, 2),
        label_text = "RSNR MAX",
        parameter_text = widget.tlmRsnrMax and string.format("%d db", widget.tlmRsnrMax) or "-",
        merge = { row = 1, column = 1 },
        set_background_color = widget.tlmRsnrMax and lib_util.getRsnrColor({
            rsnr = widget.tlmRsnrMax,
            status_colors = theme.status_colors
        }) or colors.dark,
        theme = theme
    })

    -- RSNR- signal
    lib_view.parameterView({
        raster = lib_raster.getPosition(3, 3),
        label_text = "RSNR MIN",
        parameter_text = widget.tlmRsnrMin and string.format("%d db", widget.tlmRsnrMin) or "-",
        merge = { row = 1, column = 1 },
        set_background_color = widget.tlmRsnrMin and lib_util.getRsnrColor({
            rsnr = widget.tlmRsnrMin,
            status_colors = theme.status_colors
        }) or colors.dark,
        theme = theme
    })

    -- 1RSS signal
    lib_view.parameterView({
        raster = lib_raster.getPosition(4, 1),
        label_text = "1RSS",
        parameter_text = widget.tlm1Rss and string.format("%d dBm", widget.tlm1Rss) or "-",
        merge = { row = 1, column = 1 },
        set_background_color = widget.tlm1Rss and lib_util.getRssColor({
            rss = widget.tlm1Rss,
            status_colors = theme.status_colors
        }) or colors.dark,
        theme = theme
    })

    -- 1RSS+ signal
    lib_view.parameterView({
        raster = lib_raster.getPosition(4, 2),
        label_text = "1RSS MAX",
        parameter_text = widget.tlm1RssMax and string.format("%d dBm", widget.tlm1RssMax) or "-",
        merge = { row = 1, column = 1 },
        set_background_color = widget.tlm1RssMax and lib_util.getRssColor({
            rss = widget.tlm1RssMax,
            status_colors = theme.status_colors
        }) or colors.dark,
        theme = theme
    })

    -- 1RSS- signal
    lib_view.parameterView({
        raster = lib_raster.getPosition(4, 3),
        label_text = "1RSS MIN",
        parameter_text = widget.tlm1RssMin and string.format("%d dBm", widget.tlm1RssMin) or "-",
        merge = { row = 1, column = 1 },
        set_background_color = widget.tlm1RssMin and lib_util.getRssColor({
            rss = widget.tlm1RssMin,
            status_colors = theme.status_colors
        }) or colors.dark,
        theme = theme
    })

    -- 2RSS signal
    lib_view.parameterView({
        raster = lib_raster.getPosition(5, 1),
        label_text = "2RSS",
        parameter_text = widget.tlm2Rss and string.format("%d dBm", widget.tlm2Rss) or "-",
        merge = { row = 1, column = 1 },
        set_background_color = widget.tlm2Rss and lib_util.getRssColor({
            rss = widget.tlm2Rss,
            status_colors = theme.status_colors
        }) or colors.dark,
        theme = theme
    })

    -- 2RSS+ signal
    lib_view.parameterView({
        raster = lib_raster.getPosition(5, 2),
        label_text = "2RSS MAX",
        parameter_text = widget.tlm2RssMax and string.format("%d dBm", widget.tlm2RssMax) or "-",
        merge = { row = 1, column = 1 },
        set_background_color = widget.tlm2RssMax and lib_util.getRssColor({
            rss = widget.tlm2RssMax,
            status_colors = theme.status_colors
        }) or colors.dark,
        theme = theme
    })

    -- 2RSS- signal
    lib_view.parameterView({
        raster = lib_raster.getPosition(5, 3),
        label_text = "2RSS MIN",
        parameter_text = widget.tlm2RssMin and string.format("%d dBm", widget.tlm2RssMin) or "-",
        merge = { row = 1, column = 1 },
        set_background_color = widget.tlm2RssMin and lib_util.getRssColor({
            rss = widget.tlm2RssMin,
            status_colors = theme.status_colors
        }) or colors.dark,
        theme = theme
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
---     theme   {
---         colors          {
---                             dark,
---                             deep,
---                             mild,
---                             medium,
---                             light,
---                             bright
---                         },
---        status_colors    {
---                             status_green,
---                             status_yellow,
---                             status_orange,
---                             status_red
---                         },
---         borders         {
---                             header_field,
---                             label_value_field,
---                             selection_field
---                         }
---             }
---
function SIGNAL_SCREEN.create(par)

    theme = par.theme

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