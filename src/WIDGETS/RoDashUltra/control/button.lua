local BUTTON = {}

--[[
BUTTON CONTROLLER

Purpose: Central manager for physical button handling.
Responsibilities:

- Register button actions.
- Detect button presses and releases.
- Distinguish between short and long presses.
- Execute the corresponding registered callback.
- Keep button states independent per button.

Button behaviour: Short press: Executed when the button is released, provided no long press was triggered.

Long press:
    Executed once when the long-press threshold is reached.
    Default threshold: 600 ms.

Available functions: init() Clear all registered buttons and their states.

setAction(name, actionFunction)
    Register the short-press action for a button.

setLongAction(name, actionFunction)
    Register the long-press action for a button.

update(widget, name, buttonState)
    Update the button state and process its actions.

Important:
- Buttons must be registered before update() can process them.
- A button is considered pressed when buttonState > 0.
- Actions receive the widget as their argument.
- A long press suppresses the short-press action.
- Buttons without registered actions do not need to be handled.

Design principle: Button handling belongs in this controller, not inside individual screens.
Screens only implement special functionality when needed.
Ordinary screens require no button-specific code.

=============================================================================== ]]

BUTTON.buttons = {}

local LONG_PRESS_TIME = 60 -- 600 ms (getTime ticks)

---
--- Initialize button controller
---

function BUTTON.init()
    BUTTON.buttons = {}
end

---
--- Get or create button
---
local function getButton(name)
    if not BUTTON.buttons[name] then
        BUTTON.buttons[name] = {
            lastState = 0,
            pressedAt = nil,
            longTriggered = false,
            action = nil,
            longAction = nil
        }
    end

    return BUTTON.buttons[name]
end

---
--- Set short press action
---
function BUTTON.setAction(name, actionFunction)
    getButton(name).action = actionFunction
end

---
--- Set long press action
---
function BUTTON.setLongAction(name, actionFunction)
    getButton(name).longAction = actionFunction
end

---
--- Update button state
---
function BUTTON.update(widget, name, buttonState)
    local button = BUTTON.buttons[name]
    if not button then
        return
    end

    local pressed = buttonState > 0
    -- Button pressed
    if pressed and button.lastState <= 0 then
        button.pressedAt = getTime()
        button.longTriggered = false
    end

    -- Long press detection
    if pressed and button.pressedAt then
        local elapsed = getTime() - button.pressedAt
        if elapsed >= LONG_PRESS_TIME and not button.longTriggered then
            button.longTriggered = true
            if button.longAction then
                button.longAction(widget)
            end
        end
    end

    -- Button released
    if not pressed and button.lastState > 0 then
        if not button.longTriggered and button.action then
            button.action(widget)
        end
        button.pressedAt = nil
        button.longTriggered = false
    end
    button.lastState = buttonState
end

return BUTTON
