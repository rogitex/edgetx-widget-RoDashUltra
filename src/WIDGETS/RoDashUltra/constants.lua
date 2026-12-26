local CONSTANTS = {}

--- GENERAL
CONSTANTS.VERSION = "0.6.0"
CONSTANTS.WIDGET_NAME = "RoDashUltra"

--- CAPACITY SELECTIONS
CONSTANTS.BATTERY_CAPACITIES = {
    5000, 3300, 750
}

--- ALARM SELECTIONS
CONSTANTS.ALARM_CAP_PERCENTAGES = {
    25, 30, 35, 40, 45, 50, 55, 60
}

--- COLOR SELECTOR
CONSTANTS.COLOR_NAMES = {}

--- DASHBOARD COLORS SELECTIONS
CONSTANTS.DASHBOARD_COLORS = {
    {
        name = "Soft Black",
        dark  = lcd.RGB(50, 50, 50),
        mild  = lcd.RGB(69, 69, 69),
        light = lcd.RGB(218, 218, 218),
    },
    {
        name = "Soft Blue",
        dark  = lcd.RGB(60, 103, 138),
        mild  = lcd.RGB(82, 127, 165),
        light = lcd.RGB(226, 242, 255),
    },
    {
        name = "Soft Brown",
        dark  = lcd.RGB(118, 87, 58),
        mild  = lcd.RGB(150, 112, 75),
        light = lcd.RGB(240, 223, 197),
    },
    {
        name = "Soft Gold",
        dark  = lcd.RGB(130, 110, 62),
        mild  = lcd.RGB(163, 139, 80),
        light = lcd.RGB(244, 233, 201),
    },
    {
        name = "Soft Green",
        dark  = lcd.RGB(68, 110, 82),
        mild  = lcd.RGB(85, 128, 96),
        light = lcd.RGB(226, 239, 224),
    },
    {
        name = "Soft Grey",
        dark  = lcd.RGB(94, 100, 100),
        mild  = lcd.RGB(116, 125, 124),
        light = lcd.RGB(226, 233, 231),
    },
    {
        name = "Soft Magenta",
        dark  = lcd.RGB(129, 79, 112),
        mild  = lcd.RGB(155, 99, 135),
        light = lcd.RGB(251, 228, 242),
    },
    {
        name = "Soft Navy Blue",
        dark  = lcd.RGB(57, 80, 124),
        mild  = lcd.RGB(75, 101, 148),
        light = lcd.RGB(229, 235, 255),
    },
    {
        name = "Soft Orange",
        dark  = lcd.RGB(140, 87, 48),
        mild  = lcd.RGB(168, 106, 61),
        light = lcd.RGB(255, 232, 210),
    },
    {
        name = "Soft Purple",
        dark  = lcd.RGB(111, 92, 146),
        mild  = lcd.RGB(137, 115, 173),
        light = lcd.RGB(234, 226, 250),
    },
    {
        name = "Soft Red",
        dark  = lcd.RGB(136, 75, 78),
        mild  = lcd.RGB(164, 93, 96),
        light = lcd.RGB(255, 229, 229),
    },
    {
        name = "Soft Rose",
        dark  = lcd.RGB(133, 95, 100),
        mild  = lcd.RGB(164, 120, 126),
        light = lcd.RGB(243, 226, 228),
    },
    {
        name = "Soft Teal",
        dark  = lcd.RGB(74, 110, 105),
        mild  = lcd.RGB(96, 133, 128),
        light = lcd.RGB(223, 239, 236),
    },
    {
        name = "Soft Yellow",
        dark  = lcd.RGB(128, 113, 49),
        mild  = lcd.RGB(154, 135, 61),
        light = lcd.RGB(255, 244, 199),
    }
}

for i, dashboard_colors in ipairs(CONSTANTS.DASHBOARD_COLORS) do
    CONSTANTS.COLOR_NAMES[i] = dashboard_colors.name
end

return CONSTANTS