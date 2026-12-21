function onUpdate(elapsed)    
songPos = getSongPosition()

local currentBeat = (songPos/5000)*(curBpm/60)
	doTweenX('gfmoveX', 'gf', - -720 - 75*math.sin((currentBeat+8)*math.pi), 0.6)

end