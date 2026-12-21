function onUpdate(elapsed)    
songPos = getSongPosition()

local currentBeat = (songPos/5000)*(curBpm/60)
	doTweenX('gfmoveX', 'gf', - -875 - 15*math.sin((currentBeat+8)*math.pi), 0.6)
	doTweenY('gfmoveY', 'gf', - -345 - 55*math.sin((currentBeat+8)*math.pi), 0.45)
	
	

end
