function onUpdate(elapsed)
   if curStep == 624 or curStep == 752 or curStep == 880 or curStep == 1104 or curStep == 1260 then
	 noteTweenAlpha('notes0', 0, 0, 0.000114514, 'linear')
	 noteTweenAlpha('notes1', 1, 0, 0.000114514, 'linear')
	 noteTweenAlpha('notes2', 2, 0, 0.000114514, 'linear')
	 noteTweenAlpha('notes3', 3, 0, 0.000114514, 'linear')
   end
end
