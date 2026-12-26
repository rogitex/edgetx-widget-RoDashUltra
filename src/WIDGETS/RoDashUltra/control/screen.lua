
local SCREEN = {}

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
