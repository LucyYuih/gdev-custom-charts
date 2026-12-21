function onUpdate(elapsed)
songPos = getSongPosition()
if curStep >= 14 and curStep < 16 or curStep >= 28 and curStep < 30 or curStep >= 46 and curStep < 48 or curStep >= 60 and curStep < 62 or curStep >= 78 and curStep < 80 or curStep >= 92 and curStep < 94 or curStep >= 110 and curStep < 112 or curStep >= 2190 and curStep < 2192 or curStep >= 2204 and curStep < 2206 or curStep >= 2222 and curStep < 2224 or curStep >= 2236 and curStep < 2238 or curStep >= 2254 and curStep < 2256 or curStep >= 2268 and curStep < 2270 or curStep >= 2286 and curStep < 2288 or curStep >= 2300 and curStep < 2302 then
local currentBeat = (songPos / 1000)*(curBpm/60)
		for i=0,7 do
    noteTweenY('defaultPlayerStrumY0', 4, defaultPlayerStrumY0 +120*math.sin((currentBeat+i*10)*math.pi), 0.01)
    noteTweenY('defaultPlayerStrumY2', 6, defaultPlayerStrumY2 +120*math.sin((currentBeat+i*10)*math.pi), 0.01)	
    noteTweenY('defaultOpponentStrumY0', 0, defaultOpponentStrumY0 +120*math.sin((currentBeat+i*10)*math.pi), 0.01)
    noteTweenY('defaultOpponentStrumY2', 2, defaultOpponentStrumY2 +120*math.sin((currentBeat+i*10)*math.pi), 0.01)

	noteTweenY('defaultPlayerStrumY1', 5, defaultPlayerStrumY0 +120*math.sin((currentBeat+i*10)*math.pi), 0.01)
    noteTweenY('defaultPlayerStrumY3', 7, defaultPlayerStrumY2 +120*math.sin((currentBeat+i*10)*math.pi), 0.01)
    noteTweenY('defaultOpponentStrumY1', 1, defaultOpponentStrumY0 +120*math.sin((currentBeat+i*10)*math.pi), 0.01)
    noteTweenY('defaultOpponentStrumY3', 3, defaultOpponentStrumY2 +120*math.sin((currentBeat+i*10)*math.pi), 0.01)
end
end
end