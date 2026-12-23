
function onTweenCompleted(tag)
	if tag == 'HUDTweens' or tag == 'HUDTween2' then
		doTweenAlpha('HUDTween1', 'camHUD', 0.5, 3, 'linear')
	end
	if tag == 'HUDTween1' then
		doTweenAlpha('HUDTween2', 'camHUD', 1, 3, 'linear')
	end
end
function onStepHit()
	if curStep == 896 then
		doTweenAlpha('HUDTweens', 'camHUD', 0.5, 3, 'linear')--'QuartIn' 'linear'
	end
end

--function onSongStart()
--function onCountdownStarted()
--function onStepHit()
	--if curStep == 0 then
	--end
--end