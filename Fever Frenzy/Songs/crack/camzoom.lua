function onBeatHit()
if curBeat < 202 and curBeat %4 == 0 then
	doTweenZoom('HUDTween', 'camHUD', 1.025, 0.015, 'BounceOut')
	

end
end
function onUpdate(elapsed)
	doTweenZoom('HUDTween1', 'camHUD', 1.0, 0.15, 'BounceOut')
end