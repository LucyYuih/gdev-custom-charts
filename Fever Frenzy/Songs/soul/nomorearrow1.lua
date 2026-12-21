function onUpdate(elapsed)
   if curStep >= 2624 and curStep < 2744 or curStep >= 3392 and curStep < 3648 then
	 noteTweenAlpha('notes0', 0, 0, 0.000114514, 'linear')
	 noteTweenAlpha('notes1', 1, 0, 0.000114514, 'linear')
	 noteTweenAlpha('notes2', 2, 0, 0.000114514, 'linear')
	 noteTweenAlpha('notes3', 3, 0, 0.000114514, 'linear')
   end
end
