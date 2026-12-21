function onBeatHit()
if difficulty == 2 then
if curBeat > 16 and curBeat < 80 and curBeat % 5 == 0 and getRandomBool(8) then
 triggerEvent('DodgeEvent', '5', '');
end
if curBeat > 80 and curBeat < 208 and curBeat % 5 == 0 and getRandomBool(16) then
 triggerEvent('DodgeEvent', '5', '');
end
if curBeat > 272 and curBeat < 412 and curBeat % 5 == 0 and getRandomBool(38) then
 triggerEvent('DodgeEvent', '5', '');
end
end
end