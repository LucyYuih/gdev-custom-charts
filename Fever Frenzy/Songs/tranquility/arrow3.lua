function onUpdate(elapsed)
   if curStep >= 191 and curStep < 384 then
	 noteTweenAlpha('notes0', 0, 0, 0.7, 'linear')
	 noteTweenAlpha('notes1', 1, 0, 0.7, 'linear')
	 noteTweenAlpha('notes2', 2, 0, 0.7, 'linear')
	 noteTweenAlpha('notes3', 3, 0, 0.7, 'linear')
	 doTweenAlpha('healthBartween', 'healthBar',0,0.4, 'linear');
      doTweenAlpha('iconP2tween', 'iconP2',0,0.4, 'linear');
	  doTweenAlpha('winningIcon', 'winningIcon',0,0.4, 'linear');
      doTweenAlpha('iconP1tween', 'iconP1',0,0.4, 'linear');
	  doTweenAlpha('winningIconDad', 'winningIconDad',0,0.4, 'linear');
	  setProperty('iconP1F.visible',false)
	  setProperty('iconP2F.visible',false)
   end
end
