function onUpdate()
    if curStep == 384 or curStep == 572 or curStep == 512 or curStep == 640 or curStep == 896 or curStep == 1024 or curStep == 1152 or curStep == 1280 or curStep == 1344 or curStep == 1600 or curStep == 1728 or curStep == 1856 or curStep == 1984 or curStep == 2240 or curStep == 2368 then
        setProperty('health', 1.0);
    end
end

function opponentNoteHit()
    health = getProperty('health')
  if curStep >= 1600 and curStep < 1728 then
    if getProperty('health') > 0.15 then
        setProperty('health', health- 0.015);
    end
  end
end