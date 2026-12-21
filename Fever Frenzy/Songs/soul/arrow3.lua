function onUpdate(elapsed)
songPos = getSongPosition()
if curStep >= 112 and curStep < 128 then
		local currentBeat = (songPos / 1000)*(curBpm/120)
    for i=0,6 do
noteTweenX(defaultPlayerStrumX0, 4, defaultPlayerStrumX0 + 180*math.sin((currentBeat+i*15)*math.pi), 0.2)
noteTweenY('defaultPlayerStrumY0', 4, defaultPlayerStrumY0 +  12*math.sin((currentBeat+i*0.25)*math.pi), 0.05)
noteTweenX(defaultPlayerStrumX2, 6, defaultPlayerStrumX2 + 180*math.sin((currentBeat+i*15)*math.pi), 0.2)
noteTweenY('defaultPlayerStrumY2', 6, defaultPlayerStrumY2 +  12*math.sin((currentBeat+i*0.25)*math.pi), 0.05)
noteTweenY('defaultOpponentStrumY0', 0, defaultOpponentStrumY0 +  12*math.sin((currentBeat+i*0.25)*math.pi), 0.05)
noteTweenX(defaultOpponentStrumX0, 0, defaultOpponentStrumX0 + 180*math.sin((currentBeat+i*15)*math.pi), 0.2)
noteTweenY('defaultOpponentStrumY2', 2, defaultOpponentStrumY2 +  12*math.sin((currentBeat+i*0.25)*math.pi), 0.05)
noteTweenX(defaultOpponentStrumX2, 2, defaultOpponentStrumX2 + 180*math.sin((currentBeat+i*15)*math.pi), 0.2)
end
for i=1,7 do
noteTweenX(defaultPlayerStrumX1, 5, defaultPlayerStrumX1 + 180*math.sin((currentBeat+i*15)*math.pi), 0.2)
noteTweenX(defaultOpponentStrumX1, 1, defaultOpponentStrumX1 + 180*math.sin((currentBeat+i*15)*math.pi), 0.2)
noteTweenX(defaultPlayerStrumX3, 7, defaultPlayerStrumX3 + 180*math.sin((currentBeat+i*15)*math.pi), 0.2)
noteTweenX(defaultOpponentStrumX3, 3, defaultOpponentStrumX3 + 180*math.sin((currentBeat+i*15)*math.pi), 0.2)
noteTweenY('defaultPlayerStrumY1', 5, defaultPlayerStrumY1 +  12*math.sin((currentBeat+i*0.25)*math.pi), 0.05)
noteTweenY('defaultPlayerStrumY3', 7, defaultPlayerStrumY3 +  12*math.sin((currentBeat+i*0.25)*math.pi), 0.05)
noteTweenY('defaultOpponentStrumY1', 1, defaultOpponentStrumY1 +  12*math.sin((currentBeat+i*0.25)*math.pi), 0.05)
noteTweenY('defaultOpponentStrumY3', 3, defaultOpponentStrumY3 +  12*math.sin((currentBeat+i*0.25)*math.pi), 0.05)
end
end
end