
function onStepHit()
if curStep >= 1728 then
	  doTweenAlpha('healthBartween', 'healthBar',0,0.8114514191980, 'linear');
	  setProperty('iconP1F.visible', false)
	  setProperty('iconP2F.visible', false)
end
end