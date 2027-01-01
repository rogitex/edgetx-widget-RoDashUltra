local SCREEN = {}

--[[
SCREEN CONTROLLER

Purpose: Central manager for all dashboard screens.

Responsibilities:

- Register and manage the available screens.
- Track the currently active screen.
- Navigate to the next or previous screen.
- Select a screen by index.
- Forward lifecycle calls to all registered screens.
- Draw only the currently active screen.

Screen interface: Every screen should implement:

    draw(widget)
        Draw the screen contents.

Optional functions:

    reset(widget)
        Reset screen-specific state.

    refresh(widget)
        Refresh screen-specific data.

    getName()
        Return the screen name.

Screens do not need to implement navigation or button handling.
Available functions: init(screens) Register screens and reset navigation. getActive() Return the active screen. getCurrentName() Return the active screen name. getCurrent() Return the active screen index. getTotal() Return the total number of screens. next() Navigate to the next screen. previous() Navigate to the previous screen. set(screenNumber) Select a screen by index. reset(widget) Reset all screens that support reset(). refresh(widget) Refresh all screens that support refresh(). draw(widget) Draw the active screen.
Design principle: Keep screens independent from navigation logic. Optional functionality must never be required by every screen.

=============================================================================== ]]

SCREEN.list = {}
SCREEN.current = 1

---
--- Initialize screen manager
--- screens: Table containing screen references
---

function SCREEN.init(screens)

    SCREEN.list = screens or {}
    SCREEN.current = 1

end

---
--- Get active screen reference
---

function SCREEN.getActive()

    return SCREEN.list[SCREEN.current]

end

---
--- Get active screen name
---

function SCREEN.getCurrentName()

    local activeScreen = SCREEN.getActive()

    if activeScreen and activeScreen.getName then
        return activeScreen.getName()
    end

    return nil

end

---
--- Reset all registered screens
---
function SCREEN.reset(widget)

    for _, screen in ipairs(SCREEN.list) do

        if screen.reset then
            screen.reset(widget)
        end

    end

end

---
--- Refresh all screens
---

function SCREEN.refresh(widget)

    for _, screen in ipairs(SCREEN.list) do

        if screen.refresh then
            screen.refresh(widget)
        end

    end

end

---
--- Draw active screen
---

function SCREEN.draw(widget)

    local activeScreen = SCREEN.getActive()

    if activeScreen and activeScreen.draw then
        activeScreen.draw(widget)
    end

end

---
--- Go to next screen
---

function SCREEN.next()

    local total = #SCREEN.list

    if total == 0 then return end

    SCREEN.current = SCREEN.current % total + 1

end

---
--- Go to previous screen
---

function SCREEN.previous()

    local total = #SCREEN.list

    if total == 0 then return end

    SCREEN.current = SCREEN.current - 1

    if SCREEN.current < 1 then
        SCREEN.current = total
    end

end

---
--- Select specific screen
---

function SCREEN.set(screenNumber)

    local total = #SCREEN.list

    if total == 0 then return end

    SCREEN.current = math.max(
            1,
            math.min(screenNumber, total)
    )

end

---
--- Get current screen index
---

function SCREEN.getCurrent()

    return SCREEN.current

end

---
--- Get total number of screens
---

function SCREEN.getTotal()

    return #SCREEN.list

end

return SCREEN
