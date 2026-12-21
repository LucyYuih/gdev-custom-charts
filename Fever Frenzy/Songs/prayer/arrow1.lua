function onUpdate(elapsed)
songPos = getSongPosition()
if curStep >= 0.1 and curStep < 240 then
		local currentBeat = (songPos / 1000)*(curBpm/120)
for i=1,3 do
noteTweenX(defaultOpponentStrumX1, 1, defaultOpponentStrumX1 + 55*math.sin((currentBeat+i*15)*math.pi), 0.15)
noteTweenX(defaultOpponentStrumX3, 3, defaultOpponentStrumX3 + 55*math.sin((currentBeat+i*15)*math.pi), 0.15)
noteTweenX(defaultPlayerStrumX1, 5, defaultPlayerStrumX1 + 55*math.sin((currentBeat+i*15)*math.pi), 0.15)
noteTweenX(defaultPlayerStrumX3, 7, defaultPlayerStrumX3 + 55*math.sin((currentBeat+i*15)*math.pi), 0.15)
end

end
end