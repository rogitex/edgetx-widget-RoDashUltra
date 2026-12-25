
local BUTTON = {}

BUTTON.lastState = 0
BUTTON.action = nil

---
--- Initialize button
---
function BUTTON.init()

    BUTTON.lastState = 0
    BUTTON.action = nil

end

---
--- Store action function
--- Required actionFunction Arguments:
---     - widget (Object)
---
function BUTTON.setAction(actionFunction)

    BUTTON.action = actionFunction

end

---
--- Handles button state
--- Trigger function is called on rising edge (0 -> 1)
---
function BUTTON.update(widget, buttonState)

    if buttonState > 0 and BUTTON.lastState <= 0 then

        if BUTTON.action then
            BUTTON.action(widget)
        end

    end

    BUTTON.lastState = buttonState

end

return BUTTON
