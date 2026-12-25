
local SCREEN = {}

SCREEN.current = 1
SCREEN.total = 1

---
--- Initialize screen manager
---
function SCREEN.init(totalScreens)

    SCREEN.current = 1
    SCREEN.total = math.max(1, totalScreens or 1)

end

---
--- Go to next screen
---
function SCREEN.next()

    SCREEN.current = SCREEN.current + 1

    if SCREEN.current > SCREEN.total then
        SCREEN.current = 1
    end

end

---
--- Go to previous screen
---
function SCREEN.previous()

    SCREEN.current = SCREEN.current - 1

    if SCREEN.current < 1 then
        SCREEN.current = SCREEN.total
    end

end

---
--- Select specific screen
---
function SCREEN.set(screenNumber)

    SCREEN.current = math.max(1, math.min(screenNumber, SCREEN.total))

end

---
--- Set total number of screens
---
function SCREEN.setTotal(total)

    SCREEN.total = math.max(1, total)

    if SCREEN.current > SCREEN.total then
        SCREEN.current = 1
    end

end

---
--- Get current screen
---
function SCREEN.getCurrent()
    return SCREEN.current
end

---
--- Get total screens
---
function SCREEN.getTotal()
    return SCREEN.total
end

return SCREEN
