function onUpdate(elapsed)
if curStep >= 0 and curStep < 257 or curStep >= 1152 and curStep < 1404 or curStep >= 1920 and curStep < 2048 or curStep >= 2072 then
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
end
end