function onStepHit()
    if curStep == 1280 then
        setTextFont('NewScoreTxt', 'pixel.otf')
		setTextFont('usnametext', 'pixel.otf')
        setTextFont('timeTxt', 'pixel.otf')
        setTextFont('TIMER1', 'pixel.otf')
        setTextFont('TIMER2', 'pixel.otf')
        setTextFont('botplayTxt', 'pixel.otf')
        setTextFont('msTiming', 'pixel.otf')
		setTextSize('NewScoreTxt', 15)
    setTextSize('usnametext', 10)
	setTextSize('botplayTxt', 20)
        triggerEvent('Add Camera Zoom', '0', '0.01')
    end
    if curStep == 1344 then
        setTextFont('NewScoreTxt', 'vcr.ttf')
		setTextFont('usnametext', 'vcr.ttf')
        setTextFont('timeTxt', 'vcr.ttf')
        setTextFont('TIMER1', 'vcr.ttf')
        setTextFont('TIMER2', 'vcr.ttf')
        setTextFont('botplayTxt', 'vcr.ttf')
        setTextFont('msTiming', 'fevertown.ttf') 
		setTextSize('botplayTxt', 30)
        setTextSize('NewScoreTxt', 20)
		setTextSize('usnametext', 19)
        triggerEvent('Add Camera Zoom', '0', '-0.01')
    end
end