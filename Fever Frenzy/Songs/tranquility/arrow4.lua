function onUpdate(elapsed)
   if curStep >= 384 then
	 noteTweenAlpha('notes0', 0, 1, 0.86, 'linear')
	 noteTweenAlpha('notes1', 1, 1, 0.86, 'linear')
	 noteTweenAlpha('notes2', 2, 1, 0.86, 'linear')
	 noteTweenAlpha('notes3', 3, 1, 0.86, 'linear')
	 doTweenAlpha('healthBartween', 'healthBar',1,0.4, 'linear');
	  doTweenAlpha('winningIcon', 'winningIcon',1,0.4, 'linear');
	  doTweenAlpha('winningIconDad', 'winningIconDad',1,0.4, 'linear');
	  setProperty('iconP1F.visible',true)
	  setProperty('iconP2F.visible',true)
   end
end
