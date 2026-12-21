function onUpdate(elapsed)    
songPos = getSongPosition()

local currentBeat = (songPos/4000)*(curBpm/80)
	doTweenY('gfmoveY', 'gf', - -580 - 50*math.sin((currentBeat+8)*math.pi), 1.2)

end