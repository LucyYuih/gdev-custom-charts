function onUpdate(elapsed)
songPos = getSongPosition()
if curStep >= 0.01 then
		local currentBeat = (songPos / 1000)*(curBpm/15)
for i=0,3 do
noteTweenY('defaultOpponentStrumY0', 0, defaultOpponentStrumY0 + 5*math.sin((currentBeat+i*15)*math.pi), 0.1)
noteTweenY('defaultOpponentStrumY1', 1, defaultOpponentStrumY1 + 5*math.sin((currentBeat+i*15)*math.pi), 0.1)
noteTweenY('defaultOpponentStrumY2', 2, defaultOpponentStrumY2 + 5*math.sin((currentBeat+i*15)*math.pi), 0.1)
noteTweenY('defaultOpponentStrumY3', 3, defaultOpponentStrumY3 + 5*math.sin((currentBeat+i*15)*math.pi), 0.1)


end

end
end