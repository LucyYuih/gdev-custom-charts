---
--- @param eventName string
--- @param value1 string
--- @param value2 string
--- @param strumTime float
---
function onEvent(eventName, value1, value2, strumTime)
    if eventName == 'Set Cam Zoom' then
        if value2 == '' then
            setProperty("defaultCamZoom", value1)
        else
            doTweenZoom('SCZTw1', 'camGame', tonumber(value1), tonumber(value2), 'sineInOut')
        end
    end
end

---
--- @param tag string
--- @param ?vars ?
---
function onTweenCompleted(tag, vars)
    if tag == 'SCZTw1' then
        setProperty("defaultCamZoom",getProperty('camGame.zoom'))
    end
end