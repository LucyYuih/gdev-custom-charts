function onUpdate(elapsed)    
songPos = getSongPosition()

local currentBeat = (songPos/5000)*(curBpm/60)

doTweenY('opponentmove', 'dad', - -280 - 25*math.sin((currentBeat+4)*math.pi), 0.05)

if curStep >= 384 then
doTweenY('bfmove', 'boyfriend', - -780 - 25*math.sin((currentBeat+4)*math.pi), 0.6)
	doTweenY('gfmove', 'gf', - -280 - 25*math.sin((currentBeat+4)*math.pi), 0.6)
	end

end