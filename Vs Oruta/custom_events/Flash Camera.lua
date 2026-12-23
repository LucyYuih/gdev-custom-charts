function onCreate()
    makeLuaSprite("whiteFlash", nil, 0, 0)
    setScrollFactor("whiteFlash", 0.0, 0.0)
    setProperty("whiteFlash.alpha", 0)
    setObjectCamera("whiteFlash", 'hud')
    if flashingLights then
        addLuaSprite("whiteFlash")
    end
end

---
--- @param eventName string
--- @param value1 string
--- @param value2 string
--- @param strumTime float
---
function onEvent(eventName, value1, value2, strumTime)
    if eventName == 'Flash Camera' then
        makeGraphic("whiteFlash", screenWidth, screenHeight, value2)

        setProperty("whiteFlash.alpha", 1)
        doTweenAlpha("whatdahell", "whiteFlash", 0, value1, "linear")
    end
end