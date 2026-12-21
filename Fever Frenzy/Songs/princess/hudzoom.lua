function onBeatHit()
if curStep >= 0 and curStep < 116 or curStep >= 254 and curStep < 318 or curStep >= 382 and curStep < 414 or curStep >= 446 and curStep < 478 or curStep >= 766 and curStep < 830 or curStep >= 894 and curStep < 1022 or curStep >= 1278 and curStep < 1310 or curStep >= 1342 and curStep < 1374 or curStep >= 1406 and curStep < 1464 or curStep >= 1470 and curStep < 1518 then
	doTweenZoom('camTween', 'camHUD', 1.01, 0.001, 'BounceOut')
			doTweenZoom('camTween', 'camGame', 0.7025, 0.001, 'circOut')
end
if curStep >= 126 and curStep < 254 or curStep >= 318 and curStep < 382 or curStep >= 414 and curStep < 446 or curStep >= 478 and curStep < 510 or curStep >= 638 and curStep < 766 or curStep >= 830 and curStep < 894 or curStep >= 1022 and curStep < 1214 or curStep >= 1218 and curStep < 1278 or curStep >= 1310 and curStep < 1342 or curStep >= 1374 and curStep < 1400 then
	doTweenZoom('camTween', 'camHUD', 1.01, 0.001, 'BounceOut')
			doTweenZoom('camTween', 'camGame', 0.71, 0.001, 'circOut')
end
end