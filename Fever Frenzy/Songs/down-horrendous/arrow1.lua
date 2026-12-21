function onUpdate(elapsed)
songPos = getSongPosition()
local currentBeat = (songPos / 1000)*(curBpm/30)
   if curStep >= 0.01 and curStep < 1792 then -- down bad wave!!!
   for i=0,0 do
    noteTweenY('defaultOpponentStrumY0', 0, defaultOpponentStrumY0  + 10*math.sin((currentBeat+i*0.25)*math.pi), 0.05)
	end
	for i=2,2 do
	noteTweenY('defaultOpponentStrumY2', 2, defaultOpponentStrumY2  + 10*math.sin((currentBeat+i*0.25)*math.pi), 0.05)
	end
	for i=1,1 do
	noteTweenY('defaultOpponentStrumY1', 1, defaultOpponentStrumY1  + 10*math.sin((currentBeat+i*0.25)*math.pi), 0.05)
	end
	for i=3,3 do
	noteTweenY('defaultOpponentStrumY3', 3, defaultOpponentStrumY3  + 10*math.sin((currentBeat+i*0.25)*math.pi), 0.05)
end
end
end