function onUpdate(elapsed)
songPos = getSongPosition()
if curStep >= 768 and curStep < 784 then
		local currentBeat = (songPos / 1000)*(curBpm/5)
		for i=0,3 do
noteTweenY('defaultOpponentStrumY0', 0, defaultOpponentStrumY0 + 5*math.sin((currentBeat+i*0.25)*math.pi), 0.01)
    noteTweenY('defaultOpponentStrumY2', 2, defaultOpponentStrumY2 + 5*math.sin((currentBeat+i*0.25)*math.pi), 0.01)
noteTweenY('defaultOpponentStrumY1', 1, defaultOpponentStrumY0 + 5*math.sin((currentBeat+i*0.25)*math.pi), 0.01)
    noteTweenY('defaultOpponentStrumY3', 3, defaultOpponentStrumY2 + 5*math.sin((currentBeat+i*0.25)*math.pi), 0.01)
end

end
end