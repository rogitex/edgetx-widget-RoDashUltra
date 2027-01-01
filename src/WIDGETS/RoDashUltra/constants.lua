local CONSTANTS = {}

--- GENERAL
CONSTANTS.VERSION = "2027.0"
CONSTANTS.WIDGET_NAME = "RoDashUltra"

--- MENU NAVIGATION BUTTONS
CONSTANTS.BUTTON_PREVIOUS = "SW5"
CONSTANTS.BUTTON_NEXT = "SW6"
CONSTANTS.BUTTON_ACTION_PREVIOUS = "PREVIOUS"
CONSTANTS.BUTTON_ACTION_NEXT = "NEXT"

--- STATUS COLORS
CONSTANTS.STATUS_GREEN = lcd.RGB(35, 135, 75)
CONSTANTS.STATUS_YELLOW = lcd.RGB(190, 173, 15)
CONSTANTS.STATUS_ORANGE = lcd.RGB(200, 105, 12)
CONSTANTS.STATUS_RED = lcd.RGB(170, 45, 45)

--- CAPACITY SELECTIONS
CONSTANTS.BATTERY_CAPACITIES = {
    650, 750, 770, 800, 1250, 1800, 2200, 2600, 3000, 3300, 3700, 4000, 4500, 5000, 5200, 5500, 5600, 6000
}

--- ALARM SELECTIONS
CONSTANTS.ALARM_CAP_PERCENTAGES = {
    25, 30, 35, 40, 45, 50, 55, 60
}

--- DEFAULT SETTINGS
CONSTANTS.DEFAULT_SETTINGS = {
    battery_capacity = 1,
    capacity_alarm_percentage = 1,
    dashboard_colors = 1,
    border_style = 5
}

--- COLOR SELECTOR
CONSTANTS.COLOR_NAMES = {}

--- DASHBOARD COLORS SELECTIONS
CONSTANTS.DASHBOARD_COLORS = {
    { name = "Midnight Amethyst", dark = lcd.RGB(58, 42, 78), deep = lcd.RGB(78, 55, 105), mild = lcd.RGB(100, 68, 135), medium = lcd.RGB(125, 82, 165), light = lcd.RGB(175, 140, 205), bright = lcd.RGB(235, 220, 245) },
    { name = "Midnight Amethyst Navy", dark = lcd.RGB(48, 42, 68), deep = lcd.RGB(65, 52, 88), mild = lcd.RGB(82, 62, 108), medium = lcd.RGB(100, 72, 130), light = lcd.RGB(155, 125, 180), bright = lcd.RGB(225, 215, 240) },
    { name = "Midnight Blue", dark = lcd.RGB(29, 53, 77), deep = lcd.RGB(35, 75, 115), mild = lcd.RGB(40, 95, 150), medium = lcd.RGB(45, 115, 185), light = lcd.RGB(110, 170, 220), bright = lcd.RGB(220, 240, 255) },
    { name = "Midnight Blue Navy", dark = lcd.RGB(32, 47, 77), deep = lcd.RGB(40, 62, 100), mild = lcd.RGB(45, 77, 125), medium = lcd.RGB(50, 92, 150), light = lcd.RGB(125, 155, 205), bright = lcd.RGB(220, 235, 255) },
    { name = "Midnight Cyan", dark = lcd.RGB(28, 57, 75), deep = lcd.RGB(30, 78, 105), mild = lcd.RGB(32, 102, 140), medium = lcd.RGB(35, 128, 175), light = lcd.RGB(115, 180, 215), bright = lcd.RGB(215, 240, 250) },
    { name = "Midnight Cyan Navy", dark = lcd.RGB(30, 48, 65), deep = lcd.RGB(35, 65, 85), mild = lcd.RGB(40, 82, 108), medium = lcd.RGB(45, 100, 130), light = lcd.RGB(120, 155, 185), bright = lcd.RGB(215, 230, 245) },
    { name = "Midnight Graphite", dark = lcd.RGB(42, 45, 52), deep = lcd.RGB(58, 62, 72), mild = lcd.RGB(75, 80, 92), medium = lcd.RGB(95, 100, 112), light = lcd.RGB(155, 160, 170), bright = lcd.RGB(230, 230, 235) },
    { name = "Midnight Graphite Navy", dark = lcd.RGB(35, 42, 55), deep = lcd.RGB(48, 55, 70), mild = lcd.RGB(62, 70, 88), medium = lcd.RGB(78, 88, 108), light = lcd.RGB(135, 150, 175), bright = lcd.RGB(220, 230, 245) },
    { name = "Midnight Green", dark = lcd.RGB(32, 63, 48), deep = lcd.RGB(38, 85, 60), mild = lcd.RGB(43, 110, 72), medium = lcd.RGB(48, 135, 84), light = lcd.RGB(125, 185, 140), bright = lcd.RGB(220, 250, 230) },
    { name = "Midnight Green Navy", dark = lcd.RGB(32, 52, 48), deep = lcd.RGB(38, 72, 65), mild = lcd.RGB(43, 92, 82), medium = lcd.RGB(48, 112, 100), light = lcd.RGB(125, 165, 155), bright = lcd.RGB(220, 240, 235) },
    { name = "Midnight Indigo", dark = lcd.RGB(43, 42, 78), deep = lcd.RGB(55, 55, 105), mild = lcd.RGB(68, 68, 135), medium = lcd.RGB(82, 82, 165), light = lcd.RGB(145, 145, 205), bright = lcd.RGB(225, 225, 250) },
    { name = "Midnight Indigo Navy", dark = lcd.RGB(38, 42, 68), deep = lcd.RGB(48, 52, 88), mild = lcd.RGB(58, 63, 108), medium = lcd.RGB(70, 75, 130), light = lcd.RGB(130, 140, 180), bright = lcd.RGB(215, 220, 245) },
    { name = "Midnight Magenta", dark = lcd.RGB(77, 39, 78), deep = lcd.RGB(105, 55, 105), mild = lcd.RGB(135, 70, 135), medium = lcd.RGB(165, 85, 165), light = lcd.RGB(205, 150, 205), bright = lcd.RGB(245, 220, 245) },
    { name = "Midnight Magenta Navy", dark = lcd.RGB(57, 39, 68), deep = lcd.RGB(78, 50, 90), mild = lcd.RGB(100, 60, 115), medium = lcd.RGB(125, 72, 140), light = lcd.RGB(175, 130, 185), bright = lcd.RGB(235, 220, 240) },
    { name = "Midnight Orange", dark = lcd.RGB(117, 77, 28), deep = lcd.RGB(140, 100, 30), mild = lcd.RGB(165, 115, 30), medium = lcd.RGB(190, 130, 30), light = lcd.RGB(225, 180, 100), bright = lcd.RGB(250, 235, 210) },
    { name = "Midnight Orange Navy", dark = lcd.RGB(77, 57, 35), deep = lcd.RGB(100, 72, 40), mild = lcd.RGB(125, 87, 45), medium = lcd.RGB(150, 102, 50), light = lcd.RGB(195, 155, 105), bright = lcd.RGB(240, 225, 205) },
    { name = "Midnight Red", dark = lcd.RGB(84, 33, 39), deep = lcd.RGB(110, 42, 50), mild = lcd.RGB(135, 48, 58), medium = lcd.RGB(160, 55, 65), light = lcd.RGB(215, 135, 145), bright = lcd.RGB(245, 215, 220) },
    { name = "Midnight Red Navy", dark = lcd.RGB(65, 38, 48), deep = lcd.RGB(85, 45, 58), mild = lcd.RGB(105, 52, 68), medium = lcd.RGB(125, 60, 78), light = lcd.RGB(180, 125, 140), bright = lcd.RGB(240, 220, 225) },
    { name = "Midnight Rose", dark = lcd.RGB(75, 48, 62), deep = lcd.RGB(100, 60, 80), mild = lcd.RGB(125, 72, 98), medium = lcd.RGB(150, 85, 115), light = lcd.RGB(195, 145, 165), bright = lcd.RGB(245, 220, 230) },
    { name = "Midnight Rose Navy", dark = lcd.RGB(58, 45, 58), deep = lcd.RGB(78, 55, 72), mild = lcd.RGB(98, 65, 88), medium = lcd.RGB(118, 75, 105), light = lcd.RGB(165, 125, 150), bright = lcd.RGB(235, 220, 230) },
    { name = "Midnight Sapphire", dark = lcd.RGB(32, 48, 85), deep = lcd.RGB(38, 62, 115), mild = lcd.RGB(45, 78, 145), medium = lcd.RGB(52, 95, 175), light = lcd.RGB(125, 160, 215), bright = lcd.RGB(220, 235, 255) },
    { name = "Midnight Sapphire Navy", dark = lcd.RGB(30, 42, 68), deep = lcd.RGB(38, 52, 90), mild = lcd.RGB(45, 63, 112), medium = lcd.RGB(52, 75, 135), light = lcd.RGB(120, 145, 185), bright = lcd.RGB(215, 225, 245) },
    { name = "Midnight Steel", dark = lcd.RGB(45, 55, 68), deep = lcd.RGB(58, 72, 88), mild = lcd.RGB(72, 90, 108), medium = lcd.RGB(88, 108, 128), light = lcd.RGB(155, 175, 195), bright = lcd.RGB(230, 240, 250) },
    { name = "Midnight Steel Navy", dark = lcd.RGB(38, 48, 62), deep = lcd.RGB(48, 62, 78), mild = lcd.RGB(60, 76, 95), medium = lcd.RGB(72, 90, 112), light = lcd.RGB(135, 155, 180), bright = lcd.RGB(220, 230, 245) },
    { name = "Midnight Teal", dark = lcd.RGB(29, 61, 67), deep = lcd.RGB(25, 80, 90), mild = lcd.RGB(22, 100, 115), medium = lcd.RGB(20, 120, 140), light = lcd.RGB(110, 175, 190), bright = lcd.RGB(205, 240, 245) },
    { name = "Midnight Teal Navy", dark = lcd.RGB(29, 52, 67), deep = lcd.RGB(25, 68, 85), mild = lcd.RGB(22, 85, 105), medium = lcd.RGB(20, 105, 125), light = lcd.RGB(105, 155, 175), bright = lcd.RGB(205, 230, 240) },
    { name = "Midnight Violet", dark = lcd.RGB(65, 42, 85), deep = lcd.RGB(85, 52, 112), mild = lcd.RGB(108, 65, 140), medium = lcd.RGB(132, 78, 168), light = lcd.RGB(180, 135, 205), bright = lcd.RGB(240, 220, 250) },
    { name = "Midnight Violet Navy", dark = lcd.RGB(50, 42, 68), deep = lcd.RGB(68, 52, 88), mild = lcd.RGB(85, 62, 110), medium = lcd.RGB(105, 75, 132), light = lcd.RGB(155, 125, 185), bright = lcd.RGB(230, 215, 245) },
    { name = "Midnight Yellow", dark = lcd.RGB(98, 81, 22), deep = lcd.RGB(125, 105, 28), mild = lcd.RGB(150, 125, 33), medium = lcd.RGB(175, 145, 38), light = lcd.RGB(225, 200, 110), bright = lcd.RGB(250, 240, 200) },
    { name = "Midnight Yellow Navy", dark = lcd.RGB(78, 70, 35), deep = lcd.RGB(100, 88, 42), mild = lcd.RGB(120, 105, 48), medium = lcd.RGB(145, 122, 55), light = lcd.RGB(190, 165, 105), bright = lcd.RGB(240, 230, 205) },
    { name = "Neon Aqua", dark = lcd.RGB(20, 20, 20), deep = lcd.RGB(10, 65, 75), mild = lcd.RGB(15, 125, 145), medium = lcd.RGB(20, 190, 210), light = lcd.RGB(110, 230, 240), bright = lcd.RGB(220, 255, 255) },
    { name = "Neon Blue", dark = lcd.RGB(20, 20, 20), deep = lcd.RGB(30, 45, 70), mild = lcd.RGB(40, 70, 120), medium = lcd.RGB(50, 100, 160), light = lcd.RGB(120, 175, 215), bright = lcd.RGB(220, 240, 255) },
    { name = "Neon Cerulean", dark = lcd.RGB(20, 20, 20), deep = lcd.RGB(15, 55, 75), mild = lcd.RGB(20, 105, 145), medium = lcd.RGB(30, 165, 215), light = lcd.RGB(110, 210, 245), bright = lcd.RGB(220, 250, 255) },
    { name = "Neon Coral", dark = lcd.RGB(20, 20, 20), deep = lcd.RGB(85, 35, 40), mild = lcd.RGB(155, 55, 65), medium = lcd.RGB(225, 85, 100), light = lcd.RGB(255, 150, 155), bright = lcd.RGB(255, 225, 220) },
    { name = "Neon Cyan", dark = lcd.RGB(20, 20, 20), deep = lcd.RGB(10, 55, 85), mild = lcd.RGB(15, 110, 165), medium = lcd.RGB(20, 180, 235), light = lcd.RGB(110, 220, 255), bright = lcd.RGB(220, 250, 255) },
    { name = "Neon Green", dark = lcd.RGB(20, 20, 20), deep = lcd.RGB(35, 70, 35), mild = lcd.RGB(50, 120, 45), medium = lcd.RGB(65, 165, 60), light = lcd.RGB(140, 210, 130), bright = lcd.RGB(225, 255, 220) },
    { name = "Neon Grey", dark = lcd.RGB(20, 20, 20), deep = lcd.RGB(65, 65, 70), mild = lcd.RGB(110, 110, 120), medium = lcd.RGB(165, 165, 175), light = lcd.RGB(220, 220, 225), bright = lcd.RGB(255, 255, 255) },
    { name = "Neon Gold", dark = lcd.RGB(20, 20, 20), deep = lcd.RGB(85, 60, 10), mild = lcd.RGB(150, 105, 15), medium = lcd.RGB(215, 155, 20), light = lcd.RGB(250, 205, 90), bright = lcd.RGB(255, 245, 200) },
    { name = "Neon Lavender", dark = lcd.RGB(20, 20, 20), deep = lcd.RGB(60, 40, 85), mild = lcd.RGB(105, 75, 145), medium = lcd.RGB(160, 120, 205), light = lcd.RGB(205, 175, 240), bright = lcd.RGB(245, 230, 255) },
    { name = "Neon Lime", dark = lcd.RGB(20, 20, 20), deep = lcd.RGB(55, 75, 10), mild = lcd.RGB(100, 145, 15), medium = lcd.RGB(165, 215, 20), light = lcd.RGB(215, 245, 100), bright = lcd.RGB(245, 255, 205) },
    { name = "Neon Magenta", dark = lcd.RGB(20, 20, 20), deep = lcd.RGB(75, 15, 75), mild = lcd.RGB(135, 20, 135), medium = lcd.RGB(200, 25, 200), light = lcd.RGB(240, 110, 240), bright = lcd.RGB(255, 220, 255) },
    { name = "Neon Orange", dark = lcd.RGB(20, 20, 20), deep = lcd.RGB(90, 40, 10), mild = lcd.RGB(160, 65, 10), medium = lcd.RGB(225, 95, 10), light = lcd.RGB(255, 155, 65), bright = lcd.RGB(255, 225, 190) },
    { name = "Neon Pink", dark = lcd.RGB(20, 20, 20), deep = lcd.RGB(85, 20, 55), mild = lcd.RGB(155, 30, 100), medium = lcd.RGB(220, 40, 145), light = lcd.RGB(255, 120, 195), bright = lcd.RGB(255, 220, 240) },
    { name = "Neon Purple", dark = lcd.RGB(20, 20, 20), deep = lcd.RGB(65, 35, 75), mild = lcd.RGB(110, 55, 130), medium = lcd.RGB(155, 75, 180), light = lcd.RGB(195, 145, 215), bright = lcd.RGB(250, 225, 255) },
    { name = "Neon Red", dark = lcd.RGB(20, 20, 20), deep = lcd.RGB(75, 35, 35), mild = lcd.RGB(140, 50, 50), medium = lcd.RGB(190, 65, 65), light = lcd.RGB(230, 150, 150), bright = lcd.RGB(255, 225, 225) },
    { name = "Neon Teal", dark = lcd.RGB(20, 20, 20), deep = lcd.RGB(10, 65, 65), mild = lcd.RGB(15, 120, 115), medium = lcd.RGB(20, 185, 175), light = lcd.RGB(105, 230, 215), bright = lcd.RGB(215, 255, 250) },
    { name = "Neon Yellow", dark = lcd.RGB(20, 20, 20), deep = lcd.RGB(85, 75, 15), mild = lcd.RGB(150, 135, 20), medium = lcd.RGB(210, 195, 25), light = lcd.RGB(245, 235, 100), bright = lcd.RGB(255, 255, 190) },
}

for i, dashboard_colors in ipairs(CONSTANTS.DASHBOARD_COLORS) do
    CONSTANTS.COLOR_NAMES[i] = dashboard_colors.name
end

--- BORDER STYLE SELECTIONS
CONSTANTS.BORDER_STYLES = {
    { name = "Feather",  labelValue = 1, textBold = 1 },
    { name = "Fine",     labelValue = 1, textBold = 2 },
    { name = "Light",    labelValue = 1, textBold = 3 },
    { name = "Balanced", labelValue = 2, textBold = 2 },
    { name = "Classic",  labelValue = 2, textBold = 3 },
    { name = "Bold",     labelValue = 2, textBold = 4 },
    { name = "Strong",   labelValue = 3, textBold = 3 },
    { name = "Heavy",    labelValue = 3, textBold = 4 },
    { name = "Maximum",  labelValue = 3, textBold = 5 }
}

--- BORDER STYLE NAMES
CONSTANTS.BORDER_STYLE_NAMES = {}

for i, style in ipairs(CONSTANTS.BORDER_STYLES) do
    CONSTANTS.BORDER_STYLE_NAMES[i] = style.name
end

return CONSTANTS