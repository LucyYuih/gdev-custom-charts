function onUpdate(elapsed)
songPos = getSongPosition()
if curStep >= 12 and curStep < 14 or curStep >= 30 and curStep < 32 or curStep >= 44 and curStep < 46 or curStep >= 62 and curStep < 64 or curStep >= 76 and curStep < 78 or curStep >= 94 and curStep < 96 or curStep >= 108 and curStep < 110 or curStep >= 124 and curStep < 126 or curStep >= 2188 and curStep < 2190 or curStep >= 2206 and curStep < 2208 or curStep >= 2220 and curStep < 2222 or curStep >= 2238 and curStep < 2240 or curStep >= 2252 and curStep < 2254 or curStep >= 2270 and curStep < 2272 or curStep >= 2284 and curStep < 2286 then
local currentBeat = (songPos / 1000)*(curBpm/60)
		for i=0,7 do
    noteTweenY('defaultPlayerStrumY0', 4, defaultPlayerStrumY0 -120*math.sin((currentBeat+i*10)*math.pi), 0.01)
    noteTweenY('defaultPlayerStrumY2', 6, defaultPlayerStrumY2 -120*math.sin((currentBeat+i*10)*math.pi), 0.01)	
    noteTweenY('defaultOpponentStrumY0', 0, defaultOpponentStrumY0 -120*math.sin((currentBeat+i*10)*math.pi), 0.01)
    noteTweenY('defaultOpponentStrumY2', 2, defaultOpponentStrumY2 -120*math.sin((currentBeat+i*10)*math.pi), 0.01)

	noteTweenY('defaultPlayerStrumY1', 5, defaultPlayerStrumY0 -120*math.sin((currentBeat+i*10)*math.pi), 0.01)
    noteTweenY('defaultPlayerStrumY3', 7, defaultPlayerStrumY2 -120*math.sin((currentBeat+i*10)*math.pi), 0.01)
    noteTweenY('defaultOpponentStrumY1', 1, defaultOpponentStrumY0 -120*math.sin((currentBeat+i*10)*math.pi), 0.01)
    noteTweenY('defaultOpponentStrumY3', 3, defaultOpponentStrumY2 -120*math.sin((currentBeat+i*10)*math.pi), 0.01)
end
end
end