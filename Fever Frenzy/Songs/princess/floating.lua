function onUpdate(elapsed)    
songPos = getSongPosition()

local currentBeat = (songPos/5000)*(curBpm/60)

doTweenY('princessCrystals', 'princessCrystals', -430 - 15*math.sin((currentBeat+4)*math.pi), 0.6)

end