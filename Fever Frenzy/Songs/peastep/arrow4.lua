function onUpdate(elapsed)
songPos = getSongPosition()
if curStep >= 48 and curStep < 56 or curStep >= 112 and curStep < 120 or curStep >= 176 and curStep < 184 or curStep >= 240 and curStep < 248 or curStep >= 560 and curStep < 568 or curStep >= 944 and curStep < 952 or curStep >= 1008 and curStep < 1016 or curStep >= 1072 and curStep < 1080 or curStep >= 1136 and curStep < 1144 or curStep >= 1200 and curStep < 1208 or curStep >= 1264 then
	local currentBeat = (songPos / 1000)*(curBpm/60)
    for i=0,3 do
noteTweenX(defaultPlayerStrumX0, 4, defaultPlayerStrumX0 + 50*math.sin((currentBeat+i*50)*math.pi), 0.05)
noteTweenX(defaultPlayerStrumX1, 5, defaultPlayerStrumX1 + 50*math.sin((currentBeat+i*50)*math.pi), 0.05)
noteTweenX(defaultPlayerStrumX2, 6, defaultPlayerStrumX2 + 50*math.sin((currentBeat+i*50)*math.pi), 0.05)
noteTweenX(defaultPlayerStrumX3, 7, defaultPlayerStrumX3 + 50*math.sin((currentBeat+i*50)*math.pi), 0.05)

noteTweenX(defaultOpponentStrumX0, 0, defaultOpponentStrumX0 + 50*math.sin((currentBeat+i*50)*math.pi), 0.05)
noteTweenX(defaultOpponentStrumX1, 1, defaultOpponentStrumX1 + 50*math.sin((currentBeat+i*50)*math.pi), 0.05)
noteTweenX(defaultOpponentStrumX2, 2, defaultOpponentStrumX2 + 50*math.sin((currentBeat+i*50)*math.pi), 0.05)
noteTweenX(defaultOpponentStrumX3, 3, defaultOpponentStrumX3 + 50*math.sin((currentBeat+i*50)*math.pi), 0.05)

    for i=4,7 do
noteTweenY('defaultPlayerStrumY0', 4, defaultPlayerStrumY0 -  50*math.sin((currentBeat+i*50)*math.pi), 0.05)
noteTweenY('defaultPlayerStrumY1', 5, defaultPlayerStrumY1 -  50*math.sin((currentBeat+i*50)*math.pi), 0.05)
noteTweenY('defaultPlayerStrumY2', 6, defaultPlayerStrumY2 -  50*math.sin((currentBeat+i*50)*math.pi), 0.05)
noteTweenY('defaultPlayerStrumY3', 7, defaultPlayerStrumY3 -  50*math.sin((currentBeat+i*50)*math.pi), 0.05)

noteTweenY('defaultOpponentStrumY0', 0, defaultOpponentStrumY0 - 50*math.sin((currentBeat+i*50)*math.pi), 0.05)
noteTweenY('defaultOpponentStrumY1', 1, defaultOpponentStrumY1 - 50*math.sin((currentBeat+i*50)*math.pi), 0.05)
noteTweenY('defaultOpponentStrumY2', 2, defaultOpponentStrumY2 - 50*math.sin((currentBeat+i*50)*math.pi), 0.05)
noteTweenY('defaultOpponentStrumY3', 3, defaultOpponentStrumY3 - 50*math.sin((currentBeat+i*50)*math.pi), 0.05)


end

end
end
end