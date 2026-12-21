function onUpdate()
    if curStep == 255 then
        setProperty('health', 1.0);
    end
end

function onStepHit()
if curStep > 800 and curStep < 832 then
function opponentNoteHit()
    health = getProperty('health')
    if getProperty('health') > 0.75 then
        setProperty('health', health- 0.0225);
    end
end
end
end