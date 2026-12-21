function onUpdate(elapsed)
songPos = getSongPosition()
if curStep >= 384 and curStep < 1936 or curStep >= 2080 and curStep < 2592 or curStep >= 2880 and curStep < 3392 then
		local currentBeat = (songPos / 1000)*(curBpm/60)
    for i=4,4 do
noteTweenX(defaultPlayerStrumX0, 4, defaultPlayerStrumX0 + 12.5*math.sin((currentBeat+i*50)*math.pi), 0.1)
noteTweenY('defaultPlayerStrumY0', 4, defaultPlayerStrumY0 + 8*math.sin((currentBeat+i*0.15)*math.pi), 0.1)
end
for i=6,6 do
noteTweenX(defaultPlayerStrumX2, 6, defaultPlayerStrumX2 + 12.5*math.sin((currentBeat+i*50)*math.pi), 0.1)
noteTweenY('defaultPlayerStrumY2', 6, defaultPlayerStrumY2 + 8*math.sin((currentBeat+i*0.15)*math.pi), 0.1)
end
for i=0,0 do
noteTweenY('defaultOpponentStrumY0', 0, defaultOpponentStrumY0 + 8*math.sin((currentBeat+i*0.15)*math.pi), 0.1)
noteTweenX(defaultOpponentStrumX0, 0, defaultOpponentStrumX0 + 12.5*math.sin((currentBeat+i*50)*math.pi), 0.1)
end
for i=2,2 do
noteTweenY('defaultOpponentStrumY2', 2, defaultOpponentStrumY2 + 8*math.sin((currentBeat+i*0.15)*math.pi), 0.1)
noteTweenX(defaultOpponentStrumX2, 2, defaultOpponentStrumX2 + 12.5*math.sin((currentBeat+i*50)*math.pi), 0.1)
end
for i=5,5 do
noteTweenX(defaultPlayerStrumX1, 5, defaultPlayerStrumX1 + 12.5*math.sin((currentBeat+i*50)*math.pi), 0.1)
noteTweenY('defaultPlayerStrumY1', 5, defaultPlayerStrumY1 + 8*math.sin((currentBeat+i*0.15)*math.pi), 0.1)
end
for i=1,1 do
noteTweenX(defaultOpponentStrumX1, 1, defaultOpponentStrumX1 + 12.5*math.sin((currentBeat+i*50)*math.pi), 0.1)
noteTweenY('defaultOpponentStrumY1', 1, defaultOpponentStrumY1 + 8*math.sin((currentBeat+i*0.15)*math.pi), 0.1)
end
for i=7,7 do
noteTweenX(defaultPlayerStrumX3, 7, defaultPlayerStrumX3 + 12.5*math.sin((currentBeat+i*50)*math.pi), 0.1)
noteTweenY('defaultPlayerStrumY3', 7, defaultPlayerStrumY3 + 8*math.sin((currentBeat+i*0.15)*math.pi), 0.1)
end
for i=3,3 do
noteTweenX(defaultOpponentStrumX3, 3, defaultOpponentStrumX3 + 12.5*math.sin((currentBeat+i*50)*math.pi), 0.1)
noteTweenY('defaultOpponentStrumY3', 3, defaultOpponentStrumY3 + 8*math.sin((currentBeat+i*0.15)*math.pi), 0.1)
end
end
end