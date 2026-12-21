function onBeatHit()
if curStep >= 384 and curStep < 1406 or curStep >= 1422 and curStep < 1548 or curStep >= 1554 and curStep < 1804 or curStep >= 1810 and curStep < 1932 or curStep >= 2078 and curStep < 2590 or curStep >= 2878 and curStep < 3004 or curStep >= 3010 and curStep < 3260 or curStep >= 3266 and curStep < 3394 then
			doTweenZoom('camTween', 'camHUD', 1.02, 0.001, 'BounceOut')
			doTweenZoom('camTween', 'camGame', 0.62, 0.001, 'circOut')
end
end