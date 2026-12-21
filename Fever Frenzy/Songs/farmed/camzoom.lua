function onUpdate()
if curStep >= 96 and curStep < 128 then
			doTweenZoom('camTween', 'camGame', 1.35, 0.001, 'circOut')
end
if curStep == 0 then
			doTweenZoom('hudTween', 'camHUD', 2, 0.001, 'circOut')
end
if curStep == 1 then
			doTweenZoom('hudTween', 'camHUD', 1, 0.001, 'circOut')
			doTweenZoom('camTween', 'camGame', 1, 0.001, 'circOut')
end
end

function onBeatHit()
if curStep >= 128 and curStep < 255 or curStep >= 384 and curStep < 511 or curStep >= 644 and curStep < 894 then
doTweenZoom('camTween', 'camGame', 1.1, 0.001, 'circOut')
doTweenZoom('hudTween', 'camHUD', 1.05, 0.001, 'circOut')
end
end