function onUpdate(elapsed)    
songPos = getSongPosition()

local currentBeat = (songPos/2000)*(curBpm/50)
	
	doTweenX('oppentmoveX', 'dad', - -400 - 75*math.sin((currentBeat+8)*math.pi), 0.6)
	doTweenY('oppentmoveY', 'dad', - -300 - 15*math.sin((currentBeat+8)*math.pi), 0.2)

end