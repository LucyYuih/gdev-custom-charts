function onUpdate(elapsed)
songPos = getSongPosition()
if curStep >= 632 and curStep < 640 then -- sonicsonic
	local currentBeat = (songPos / 1000)*(curBpm/240)
		for i=0,7 do
noteTweenX(defaultPlayerStrumX1, 5, defaultPlayerStrumX1 + 300*math.sin((currentBeat+i*25)*math.pi), 0.1)
noteTweenX(defaultPlayerStrumX3, 7, defaultPlayerStrumX3 + 300*math.sin((currentBeat+i*25)*math.pi), 0.1)
noteTweenX(defaultPlayerStrumX0, 4, defaultPlayerStrumX0 + 300*math.sin((currentBeat+i*25)*math.pi), 0.1)
noteTweenX(defaultPlayerStrumX2, 6, defaultPlayerStrumX2 + 300*math.sin((currentBeat+i*25)*math.pi), 0.1)

noteTweenX(defaultOpponentStrumX1, 1, defaultOpponentStrumX1 + 300*math.sin((currentBeat+i*25)*math.pi), 0.1)
noteTweenX(defaultOpponentStrumX3, 3, defaultOpponentStrumX3 + 300*math.sin((currentBeat+i*25)*math.pi), 0.1)
noteTweenX(defaultOpponentStrumX2, 2, defaultOpponentStrumX2 + 300*math.sin((currentBeat+i*25)*math.pi), 0.1)
noteTweenX(defaultOpponentStrumX4, 4, defaultOpponentStrumX4 + 300*math.sin((currentBeat+i*25)*math.pi), 0.1)



end
end
end