function onUpdate(elapsed)    
songPos = getSongPosition()

local currentBeat = (songPos/5000)*(curBpm/12.5)
	
	doTweenAngle('gfmoveSpinX', 'gf', -1.5 - 5*math.sin((currentBeat+2)*math.pi), 0.015)
	

end
