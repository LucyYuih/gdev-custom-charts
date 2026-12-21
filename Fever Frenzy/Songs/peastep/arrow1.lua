function onUpdate(elapsed)
songPos = getSongPosition()
 if curStep >= 32 and curStep < 36 or curStep >= 96 and curStep < 100 or curStep >= 160 and curStep < 164 or curStep >= 224 and curStep < 228 or curStep >= 544 and curStep < 548 or curStep >= 608 and curStep < 612 or curStep >= 928 and curStep < 932 or curStep >= 992 and curStep < 996 or curStep >= 1056 and curStep < 1060 or curStep >= 1120 and curStep < 1124 or curStep >= 1184 and curStep < 1188 or curStep >= 1248 and curStep < 1252 then
	local currentBeat = (songPos / 1000)*(curBpm/30)
	for i=0,3 do
	noteTweenY('defaultPlayerStrumY0', 4, defaultPlayerStrumY0 + 5 + 50*math.sin((currentBeat+i*25)*math.pi), 0.05)
    noteTweenY('defaultPlayerStrumY2', 6, defaultPlayerStrumY2 + 5 + 50*math.sin((currentBeat+i*25)*math.pi), 0.05)
	
    noteTweenY('defaultOpponentStrumY0', 0, defaultOpponentStrumY0 + 5 + 50*math.sin((currentBeat+i*25)*math.pi), 0.05)
    noteTweenY('defaultOpponentStrumY2', 2, defaultOpponentStrumY2 + 5 + 50*math.sin((currentBeat+i*25)*math.pi), 0.05)

    for i=4,7 do
	noteTweenY('defaultPlayerStrumY1', 5, defaultPlayerStrumY0 - 5 -50*math.sin((currentBeat+i*25)*math.pi), 0.05)
    noteTweenY('defaultPlayerStrumY3', 7, defaultPlayerStrumY2 - 5 -50*math.sin((currentBeat+i*25)*math.pi), 0.05)
	
    noteTweenY('defaultOpponentStrumY1', 1, defaultOpponentStrumY0 - 5 -50*math.sin((currentBeat+i*25)*math.pi), 0.05)
    noteTweenY('defaultOpponentStrumY3', 3, defaultOpponentStrumY2 - 5 -50*math.sin((currentBeat+i*25)*math.pi), 0.05)
end
end
end
end