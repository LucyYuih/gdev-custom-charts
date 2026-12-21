function onUpdate(elapsed)
songPos = getSongPosition()
if curStep >= 0.03 and curStep < 8 or curStep >= 16 and curStep < 20 or curStep >= 64 and curStep < 72 or curStep >= 80 and curStep < 84 or curStep >= 128 and curStep < 136 or curStep >= 144 and curStep < 148 or curStep >= 192 and curStep < 200 or curStep >= 208 and curStep < 212 or curStep >= 512 and curStep < 520 or curStep >= 528 and curStep < 532 or curStep >= 896 and curStep < 904 or curStep >= 912 and curStep < 916 or curStep >= 960 and curStep < 968 or curStep >= 976 and curStep < 980 or curStep >= 1152 and curStep < 1160 or curStep >= 1168 and curStep < 1172 or curStep >= 1216 and curStep < 1222 or curStep >= 1232 and curStep < 1236 or curStep >= 1024 and curStep < 1032 or curStep >= 1040 and curStep < 1044 or curStep >= 1088 and curStep < 1096 or curStep >= 1104 and curStep < 1108 or curStep >= 512 and curStep < 520 or curStep >= 528 and curStep < 532 or curStep >= 576 and curStep < 584 or curStep >= 592 and curStep < 596 then
	local currentBeat = (songPos / 1000)*(curBpm/5)
    for i=0,2 do
noteTweenX(defaultPlayerStrumX0, 4, defaultPlayerStrumX0 + 10*math.sin((currentBeat+i*50)*math.pi), 0.03)
noteTweenX(defaultPlayerStrumX2, 6, defaultPlayerStrumX2 + 10*math.sin((currentBeat+i*50)*math.pi), 0.03)
noteTweenX(defaultOpponentStrumX0, 0, defaultOpponentStrumX0 + 10*math.sin((currentBeat+i*50)*math.pi), 0.03)
noteTweenX(defaultOpponentStrumX2, 2, defaultOpponentStrumX2 + 10*math.sin((currentBeat+i*50)*math.pi), 0.03)
end

for i=1,3 do
noteTweenX(defaultPlayerStrumX1, 5, defaultPlayerStrumX1 + 10*math.sin((currentBeat+i*50)*math.pi), 0.03)
noteTweenX(defaultOpponentStrumX1, 1, defaultOpponentStrumX1 + 10*math.sin((currentBeat+i*50)*math.pi), 0.03)
noteTweenX(defaultPlayerStrumX3, 7, defaultPlayerStrumX3 + 10*math.sin((currentBeat+i*50)*math.pi), 0.03)
noteTweenX(defaultOpponentStrumX3, 3, defaultOpponentStrumX3 + 10*math.sin((currentBeat+i*50)*math.pi), 0.03)


end
end
end