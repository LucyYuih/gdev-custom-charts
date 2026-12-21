function onUpdate(elapsed)
songPos = getSongPosition()
if curStep >= 256 and curStep < 376 or curStep >= 1424 and curStep < 1544 then
		local currentBeat = (songPos / 1000)*(curBpm/60)
for i=1,3 do
noteTweenX(defaultOpponentStrumX1, 1, defaultOpponentStrumX1 + 5*math.sin((currentBeat+i*35)*math.pi), 0.15)
noteTweenX(defaultOpponentStrumX3, 3, defaultOpponentStrumX3 + 5*math.sin((currentBeat+i*35)*math.pi), 0.15)
noteTweenX(defaultPlayerStrumX1, 5, defaultPlayerStrumX1 + 5*math.sin((currentBeat+i*35)*math.pi), 0.15)
noteTweenX(defaultPlayerStrumX3, 7, defaultPlayerStrumX3 + 5*math.sin((currentBeat+i*35)*math.pi), 0.15)
end

end
end