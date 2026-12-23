function onCreate()
    makeLuaSprite("blackout", nil, 0, 0)
    makeGraphic("blackout", screenWidth, screenHeight, '000000')
    setScrollFactor("blackout", 0.0, 0.0)
    setProperty("blackout.alpha", 0)
    setObjectCamera("blackout", 'hud')
    addLuaSprite("blackout")
end

---
--- @param eventName string
--- @param value1 string
--- @param value2 string
--- @param strumTime float
---
function onEvent(eventName, value1, value2, strumTime)
    if eventName == 'Blackout' then
        if value1 == '0' then
            doTweenAlpha("0", "blackout", 1, value2, "linear")
        elseif value1 == '1' then
            doTweenAlpha("1", "blackout", 0, value2, "linear")
        end
    end
end