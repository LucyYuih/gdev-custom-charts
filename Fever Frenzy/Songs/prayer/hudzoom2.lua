function onBeatHit()
if curStep >= 256 and curStep < 478 or curStep >= 510 and curStep < 654 or curStep >= 670 and curStep < 686 or curStep >= 702 and curStep < 718 or curStep >= 734 and curStep < 750 or curStep >= 782 and curStep < 1038 or curStep >= 1422 and curStep < 1566 or curStep >= 1582 and curStep < 1598 or curStep >= 1614 and curStep < 1630 or curStep >= 1646 and curStep < 1662 then
			doTweenZoom('camTween', 'camHUD', 1.02, 0.001, 'BounceOut')
			doTweenZoom('camTween', 'camGame', 0.54, 0.001, 'circOut')
end
end