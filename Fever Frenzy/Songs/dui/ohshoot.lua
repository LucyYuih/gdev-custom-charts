function onUpdate()
    if curStep == 256 or curStep == 512 or curStep == 768 or curStep == 1023 or curStep == 1279 or curStep == 1535 or curStep == 1791 or curStep == 2048 or curStep == 2304 then
        setProperty('health', 1.0);
    end
end

function opponentNoteHit()
    health = getProperty('health')
  if curStep >= 512 and curStep < 768 then
    if getProperty('health') > 0.15 then
        setProperty('health', health- 0.015);
    end
  end
  if curStep >= 1023 and curStep < 1279 then
    if getProperty('health') > 0.15 then
        setProperty('health', health- 0.008);
    end
  end
  if curStep >= 1791 and curStep < 2048 then
    if getProperty('health') > 0.15 then
        setProperty('health', health- 0.0135);
    end
  end
  if curStep == 0 then
   triggerEvent('Change Character', '1', 'rolldog-peakek')
  end
  if curStep == 256 then
  triggerEvent('Change Character', '1', 'rolldog-wee')
  end
  if curStep == 512 then
  triggerEvent('Change Character', '1', 'rolldog-taki')
  end
  if curStep == 768 then
  triggerEvent('Change Character', '1', 'rolldog-mako')
  end
  if curStep == 1023 then
  triggerEvent('Change Character', '1', 'rolldog-hunni')
  end
  if curStep == 1279 then
  triggerEvent('Change Character', '1', 'rolldog-pepper')
  end
  if curStep == 1535 then
  triggerEvent('Change Character', '1', 'rolldog-mega')
  end
  if curStep == 1791 then
  triggerEvent('Change Character', '1', 'rolldog-fllipy')
  end
  if curStep == 2048 then
  triggerEvent('Change Character', '1', 'rolldog-food')
  end
  if curStep == 2304 then
  triggerEvent('Change Character', '1', 'rolldog-blluu')
  end
end