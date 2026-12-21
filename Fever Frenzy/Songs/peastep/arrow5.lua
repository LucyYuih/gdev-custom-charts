function onUpdate(elapsed)
songPos = getSongPosition()
if curStep >= 176 and curStep < 180 or curStep >= 184 and curStep < 188 or curStep >= 240 and curStep < 244 or curStep >= 248 and curStep < 252 or curStep >= 560 and curStep < 564 or curStep >= 568 and curStep < 572 or curStep >= 1072 and curStep < 1076 or curStep >= 1080 and curStep < 1084 or curStep >= 1136 and curStep < 1140 or curStep >= 1144 and curStep < 1148 then
	local currentBeat = (songPos / 1000)*(curBpm/30)
    for i=0,7 do
noteTweenX(defaultPlayerStrumX0, 4, defaultPlayerStrumX0 - 50*math.sin((currentBeat+i*50)*math.pi), 0.05)
noteTweenX(defaultPlayerStrumX1, 5, defaultPlayerStrumX1 - 50*math.sin((currentBeat+i*50)*math.pi), 0.05)
noteTweenX(defaultPlayerStrumX2, 6, defaultPlayerStrumX2 - 50*math.sin((currentBeat+i*50)*math.pi), 0.05)
noteTweenX(defaultPlayerStrumX3, 7, defaultPlayerStrumX3 - 50*math.sin((currentBeat+i*50)*math.pi), 0.05)

noteTweenX(defaultOpponentStrumX0, 0, defaultOpponentStrumX0 - 50*math.sin((currentBeat+i*50)*math.pi), 0.05)
noteTweenX(defaultOpponentStrumX1, 1, defaultOpponentStrumX1 - 50*math.sin((currentBeat+i*50)*math.pi), 0.05)
noteTweenX(defaultOpponentStrumX2, 2, defaultOpponentStrumX2 - 50*math.sin((currentBeat+i*50)*math.pi), 0.05)
noteTweenX(defaultOpponentStrumX3, 3, defaultOpponentStrumX3 - 50*math.sin((currentBeat+i*50)*math.pi), 0.05)


end
end
end