function onUpdate(elapsed)
songPos = getSongPosition()
if curStep >= 384 and curStep < 480 then
		local currentBeat = (songPos / 1000)*(curBpm/120)
for i=1,3 do
noteTweenX(defaultOpponentStrumX1, 1, defaultOpponentStrumX1 + 15*math.sin((currentBeat+i*15)*math.pi), 0.15)
noteTweenX(defaultOpponentStrumX3, 3, defaultOpponentStrumX3 + 15*math.sin((currentBeat+i*15)*math.pi), 0.15)
noteTweenX(defaultPlayerStrumX1, 5, defaultPlayerStrumX1 + 15*math.sin((currentBeat+i*15)*math.pi), 0.15)
noteTweenX(defaultPlayerStrumX3, 7, defaultPlayerStrumX3 + 15*math.sin((currentBeat+i*15)*math.pi), 0.15)
end

end
end