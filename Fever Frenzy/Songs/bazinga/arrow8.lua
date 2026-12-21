function onUpdate(elapsed)
songPos = getSongPosition()
if curStep >= 456 and curStep < 504 then
    local currentBeat = (songPos / 1000)*(curBpm/120)
			for i=4,4 do
noteTweenY('defaultPlayerStrumY0', 4, defaultPlayerStrumY0 + 25*math.sin((currentBeat+i*0.25)*math.pi), 0.1)
end
for i=5,5 do
noteTweenY('defaultPlayerStrumY1', 5, defaultPlayerStrumY1 + 25*math.sin((currentBeat+i*0.25)*math.pi), 0.1)
end
for i=6,6 do
noteTweenY('defaultPlayerStrumY2', 6, defaultPlayerStrumY2 + 25*math.sin((currentBeat+i*0.25)*math.pi), 0.1)
end
for i=7,7 do
noteTweenY('defaultPlayerStrumY3', 7, defaultPlayerStrumY3 + 25*math.sin((currentBeat+i*0.25)*math.pi), 0.1)
end
end
end