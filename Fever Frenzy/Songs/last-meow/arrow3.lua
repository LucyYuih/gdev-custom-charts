function onUpdate(elapsed)
songPos = getSongPosition()
if curStep >= 0.01 then
		local currentBeat = (songPos / 1000)*(curBpm/15)
for i=1,3 do
noteTweenX(defaultOpponentStrumX1, 1, defaultOpponentStrumX1 + 5*math.sin((currentBeat+i*10)*math.pi), 0.01)
noteTweenX(defaultOpponentStrumX3, 3, defaultOpponentStrumX3 + 5*math.sin((currentBeat+i*10)*math.pi), 0.01)
end

end
end