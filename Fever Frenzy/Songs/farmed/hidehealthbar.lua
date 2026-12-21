function onUpdate(elapsed)
if curStep < 64 or curStep >= 898 and curStep < 928 then
	  doTweenAlpha('healthBarBGtween', 'healthBarBG',0,0.000114514, 'linear');
      doTweenAlpha('black', 'black',0,0.000114514, 'linear');
	  doTweenAlpha('gray', 'gray',0,0.000114514, 'linear');
	  doTweenAlpha('yellow', 'yellow',0,0.000114514, 'linear');
	  doTweenAlpha('usnametext', 'usnametext',0,0.000114514, 'linear');
	  doTweenAlpha('healthBartween', 'healthBar',0,0.000114514, 'linear');
      doTweenAlpha('iconP2tween', 'iconP2',0,0.000114514, 'linear');
	  doTweenAlpha('winningIcon', 'winningIcon',0,0.000114514, 'linear');
      doTweenAlpha('iconP1tween', 'iconP1',0,0.000114514, 'linear');
	  doTweenAlpha('winningIconDad', 'winningIconDad',0,0.000114514, 'linear');
      doTweenAlpha('fScoretween', 'fakeScore',0,0.000114514, 'linear');
      doTweenAlpha('Scoretween', 'NewScoreTxt',0,0.000114514, 'linear');
	  setProperty('iconP1F.visible',false)
	  setProperty('iconP2F.visible',false)
	  	 noteTweenAlpha('notes0', 0, 0, 0.000114514, 'linear')
	 noteTweenAlpha('notes1', 1, 0, 0.000114514, 'linear')
	 noteTweenAlpha('notes2', 2, 0, 0.000114514, 'linear')
	 noteTweenAlpha('notes3', 3, 0, 0.000114514, 'linear')
	 noteTweenAlpha('notes4', 4, 0, 0.000114514, 'linear')
	 noteTweenAlpha('notes5', 5, 0, 0.000114514, 'linear')
	 noteTweenAlpha('notes6', 6, 0, 0.000114514, 'linear')
	 noteTweenAlpha('notes7', 7, 0, 0.000114514, 'linear')
end
if curStep == 64 or curStep == 960 then
noteTweenAlpha('notes4', 4, 1, 0.000114514, 'linear')
	 noteTweenAlpha('notes5', 5, 1, 0.000114514, 'linear')
	 noteTweenAlpha('notes6', 6, 1, 0.000114514, 'linear')
	 noteTweenAlpha('notes7', 7, 1, 0.000114514, 'linear')
	 end
if curStep == 96 or curStep == 928 then
noteTweenAlpha('notes0', 0, 1, 0.000114514, 'linear')
	 noteTweenAlpha('notes1', 1, 1, 0.000114514, 'linear')
	 noteTweenAlpha('notes2', 2, 1, 0.000114514, 'linear')
	 noteTweenAlpha('notes3', 3, 1, 0.000114514, 'linear')
	 end
if curStep == 128 then
	  doTweenAlpha('healthBarBGtween', 'healthBarBG',1,0.000114514, 'linear');
      doTweenAlpha('black', 'black',1,0.000114514, 'linear');
	  doTweenAlpha('gray', 'gray',1,0.000114514, 'linear');
	  doTweenAlpha('yellow', 'yellow',1,0.000114514, 'linear');
	  doTweenAlpha('usnametext', 'usnametext',1,0.000114514, 'linear');
	  doTweenAlpha('healthBartween', 'healthBar',1,0.000114514, 'linear');
	  doTweenAlpha('winningIcon', 'winningIcon',1,0.000114514, 'linear');
	  doTweenAlpha('winningIconDad', 'winningIconDad',1,0.000114514, 'linear');
      doTweenAlpha('fScoretween', 'fakeScore',1,0.000114514, 'linear');
      doTweenAlpha('Scoretween', 'NewScoreTxt',1,0.000114514, 'linear');
	  setProperty('iconP1F.visible',true)
	  setProperty('iconP2F.visible',true)
end
end