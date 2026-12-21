function onUpdate()
if curStep >= 124 and curStep < 128 or curStep >= 1020 then
			doTweenZoom('camTween', 'camGame', 2, 0.001, 'circOut')
end
if curStep == 0 then
			doTweenZoom('camTween', 'camGame', 1, 0.001, 'circOut')
end
end