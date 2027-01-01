local SETTINGS = {}

--[[
SETTINGS CONTROLLER

Purpose: Central manager for persistent application settings.

Responsibilities:
- Initialize settings using internal defaults.
- Load saved settings from the SD card.
- Save setting changes.
- Validate setting values.
- Maintain separate settings profiles per EdgeTX model.

Storage: Settings are stored in:
    /WIDGETS/RoDashUltra/_app_config/

Each model gets its own settings file based on its model filename.

Current settings: battery_capacity Selected battery capacity.

capacity_alarm_percentage
    Selected battery alarm percentage.

dashboard_colors
    Selected dashboard color theme.

Available functions: init(widget) Initialize defaults and load saved settings.

save(widget)
    Save the current settings to the SD card.

set(widget, name, value)
    Validate, update and save a setting.

Behaviour:
- Default values are loaded before attempting to read a profile.
- Invalid or missing saved values do not overwrite defaults.
- Setting values are validated against the corresponding
  options defined in constants.lua.
- Changes are reverted if saving fails.
- Settings are stored as option indexes, not descriptive text.

Design principle: Settings storage and validation belong in this controller. Screens should use the settings interface instead of implementing their own file handling or validation.

Adding a new persistent setting requires updating the
defaults, validation, loading and saving logic.

=============================================================================== ]]

--- LIBRARY'S
local constants = loadScript("/WIDGETS/RoDashUltra/constants.lua")()

--- Constants
local ROOT_PATH = "/WIDGETS/RoDashUltra/"
local SETTINGS_PATH = ROOT_PATH .. "_app_config/"

---
--- Get a setting value
---
function SETTINGS.get(widget, name)
    if not widget.settings then
        return nil
    end

    return widget.settings[name]
end

---
--- Get resolved runtime settings
---
function SETTINGS.getValues(widget)

    local settings = widget.settings or constants.DEFAULT_SETTINGS

    local battIndex = settings.battery_capacity or constants.DEFAULT_SETTINGS.battery_capacity
    local alarmIndex = settings.capacity_alarm_percentage or constants.DEFAULT_SETTINGS.capacity_alarm_percentage
    local colorIndex = settings.dashboard_colors or constants.DEFAULT_SETTINGS.dashboard_colors
    local borderIndex = settings.border_style or constants.DEFAULT_SETTINGS.border_style

    return {
        battery_capacity = constants.BATTERY_CAPACITIES[battIndex],
        capacity_alarm_percentage = constants.ALARM_CAP_PERCENTAGES[alarmIndex],
        dashboard_colors = constants.DASHBOARD_COLORS[colorIndex],
        border_style = constants.BORDER_STYLES[borderIndex]
    }

end

---
--- Get profile filename based on EdgeTX model filename
---
local function getProfilePath()
    local info = model.getInfo()
    if not info then
        return nil
    end

    local filename = info.filename or info.name
    if not filename or filename == "" then
        return nil
    end
    filename = string.gsub(filename, "[^%w_-]", "_")
    return SETTINGS_PATH .. "settings_" .. filename .. ".cfg"
end

---
--- Creates directory for setting files
---
local function ensureSettingsDirectory()
    -- Check whether directory already exists
    if fstat(SETTINGS_PATH) then
        return true
    end

    -- Create directory
    local result = mkdir(SETTINGS_PATH)
    -- Verify directory creation
    return fstat(SETTINGS_PATH) ~= nil
end

---
--- Validate setting index
---
local function validIndex(value, list)
    return value
            and value >= 1
            and value <= #list
            and value == math.floor(value)
end

---
--- Save settings to SD card
---
function SETTINGS.save(widget)

    if not widget.settingsFile then
        return false
    end

    local file = io.open(widget.settingsFile, "w")
    if not file then
        return false
    end

    local data = string.format(
            "%d,%d,%d,%d\n",
            widget.settings.battery_capacity,
            widget.settings.capacity_alarm_percentage,
            widget.settings.dashboard_colors,
            widget.settings.border_style
    )

    local result = io.write(file, data)
    io.close(file)
    return result ~= nil
end

---
--- Load settings from SD card
---
function SETTINGS.init(widget)

    -- Initialize settings with internal defaults
    widget.settings = {
        battery_capacity = constants.DEFAULT_SETTINGS.battery_capacity,
        capacity_alarm_percentage = constants.DEFAULT_SETTINGS.capacity_alarm_percentage,
        dashboard_colors = constants.DEFAULT_SETTINGS.dashboard_colors,
        border_style = constants.DEFAULT_SETTINGS.border_style
    }

    if not ensureSettingsDirectory() then
        return false
    end

    widget.settingsFile = getProfilePath()
    if not widget.settingsFile then
        return false
    end

    local file = io.open(widget.settingsFile, "r")
    if not file then
        -- No saved profile yet: use defaults
        return false
    end

    local data = io.read(file, 64)
    io.close(file)
    if not data then
        return false
    end
    local batt, alarm, color, border = string.match(
            data,
            "^%s*(%d+),(%d+),(%d+),(%d+)"
    )

    batt = tonumber(batt)
    alarm = tonumber(alarm)
    color = tonumber(color)
    border = tonumber(border)

    if validIndex(batt, constants.BATTERY_CAPACITIES) then
        widget.settings.battery_capacity = batt
    end

    if validIndex(alarm, constants.ALARM_CAP_PERCENTAGES) then
        widget.settings.capacity_alarm_percentage = alarm
    end

    if validIndex(color, constants.DASHBOARD_COLORS) then
        widget.settings.dashboard_colors = color
    end

    if validIndex(border, constants.BORDER_STYLES) then
        widget.settings.border_style = border
    end

    return true
end

---
--- Change setting and save
---
function SETTINGS.set(widget, name, value)
    if not widget.settings then
        return false
    end

    local lists = {
        battery_capacity = constants.BATTERY_CAPACITIES,
        capacity_alarm_percentage = constants.ALARM_CAP_PERCENTAGES,
        dashboard_colors = constants.DASHBOARD_COLORS,
        border_style = constants.BORDER_STYLES
    }

    local list = lists[name]
    if not list or not validIndex(value, list) then
        return false
    end

    local previousValue = widget.settings[name]
    widget.settings[name] = value
    if not SETTINGS.save(widget) then
        widget.settings[name] = previousValue
        return false
    end

    return true
end

return SETTINGS
