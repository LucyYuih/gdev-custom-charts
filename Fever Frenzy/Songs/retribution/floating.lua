function onUpdate(elapsed)    
songPos = getSongPosition()

local currentBeat = (songPos/5000)*(curBpm/60)
	doTweenY('gfmoveY', 'dad', - -445 - 15*math.sin((currentBeat+8)*math.pi), 0.45)
	
	

end
