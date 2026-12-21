function onStepHit()
if curStep >= 1215 and curStep < 1231 or curStep >= 1279 and curStep < 1291 or curStep >= 1295 and curStep < 1407 then
			doTweenZoom('camTween', 'camHUD', 1.01, 0.001, 'BounceOut')
			doTweenZoom('camTween', 'camGame', 0.52, 0.001, 'circOut')
end
end