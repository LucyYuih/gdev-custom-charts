function onBeatHit()
if curStep >= 638 and curStep < 752 or curStep >= 766 and curStep < 882 or curStep >= 894 and curStep < 1118 or curStep >= 1150 and curStep < 1262 then
			doTweenZoom('camTween', 'camHUD', 1.03, 0.001, 'BounceOut')
end
end