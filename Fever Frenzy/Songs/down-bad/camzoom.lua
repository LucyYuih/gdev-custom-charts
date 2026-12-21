function onUpdate()
if curStep >= 0 and curStep < 64 then
			doTweenZoom('camTween', 'camGame', 1.2, 0.001, 'circOut')
			doTweenZoom('camHUD', 'camHUD', 1, 0.001, 'circOut')
end
	if curStep >= 128 and curStep < 192 then
			doTweenZoom('camTween', 'camGame', 1.1, 0.001, 'circOut')
end
if curStep == 192 or curStep >= 1792 then
			doTweenZoom('camTween', 'camGame', 1, 0.001, 'circOut')
end
end

function onBeatHit()
if curStep >= 256 and curStep < 512 or curStep >= 768 and curStep < 1024 or curStep >= 1280 and curStep < 1792 then
			doTweenZoom('camTween', 'camGame', 0.95, 0.001, 'circOut')
end
end