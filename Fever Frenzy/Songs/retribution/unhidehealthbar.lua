function onUpdate(elapsed)
if curStep == 640 or curStep == 127 or curStep == 1410 then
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