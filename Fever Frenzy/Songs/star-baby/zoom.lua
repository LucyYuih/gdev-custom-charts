function onUpdate(elapsed)
if curStep >= 513 and curStep < 768 then
			doTweenZoom('camTween', 'camGame', 1, 1.5, 'circOut')
end
if curStep >= 512 and curStep < 513 then
                                                doTweenZoom('camTween', 'camGame', 0.9, 1, 'circOut')
end
end