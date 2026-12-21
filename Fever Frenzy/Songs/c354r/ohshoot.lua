function opponentNoteHit()
 if difficulty == 2 then
    health = getProperty('health')
    if getProperty('health') > 0.15 then
        setProperty('health', health- 0.035);
    end
 end
end

function onStepHit()
 if difficulty == 2 then
    if curStep == 256  then
        setProperty('health', 1.0);
    end
	if curStep == 1280 or curStep == 1792 or curStep == 1856 then
        setProperty('health', 1.5);
    end
 end
end

function onBeatHit()
if difficulty == 2 then
    if curBeat > 304 and curBeat < 320 then
        setProperty('health', 0.65);
    end
	if curBeat > 384 and curBeat < 386 or curBeat > 388 and curBeat < 390 or curBeat > 392 and curBeat < 394 or curBeat > 396 and curBeat < 398 or curBeat > 400 and curBeat < 402 or curBeat > 404 and curBeat < 406 or curBeat > 408 and curBeat < 410 or curBeat > 412 and curBeat < 414 or curBeat > 416 and curBeat < 418 or curBeat > 420 and curBeat < 422 or curBeat > 424 and curBeat < 426 or curBeat > 428 and curBeat < 430 or curBeat > 432 and curBeat < 434 or curBeat > 436 and curBeat < 438 or curBeat > 440 and curBeat < 442 or curBeat > 444 and curBeat < 446 then
        setProperty('health', 0.80);
    end
	if curBeat > 386 and curBeat < 388 or curBeat > 390 and curBeat < 392 or curBeat > 384 and curBeat < 396 or curBeat > 398 and curBeat < 400 or curBeat > 402 and curBeat < 404 or curBeat > 406 and curBeat < 408 or curBeat > 410 and curBeat < 412 or curBeat > 414 and curBeat < 416 or curBeat > 418 and curBeat < 420 or curBeat > 422 and curBeat < 424 or curBeat > 426 and curBeat < 428 or curBeat > 430 and curBeat < 432 or curBeat > 434 and curBeat < 436 or curBeat > 438 and curBeat < 440 or curBeat > 442 and curBeat < 444 or curBeat > 446 and curBeat < 448 then
        setProperty('health', 1.60);
    end
end
end