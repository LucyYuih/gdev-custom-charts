function tweenPosXAngle(id, x, angle, time)
	noteTweenX("strumX"..id, id, x, time)
	noteTweenAngle("strumAngle"..id, id, angle, time)
end
function tweenPosYAngle(id, x, angle, time)
	noteTweenY("strumY"..id, id, x, time)
	noteTweenAngle("strumAngle"..id, id, angle, time)
end

function set(id, val)
	return setProperty(id, val)
end
function get(id)
	return getProperty(id)
end

function onCreate()
    for i = 0, 7 do
		_G['defaultStrum'..i..'X'] = 0
		_G['defaultStrum'..i..'Y'] = 0
	end
end

function onCountdownStarted()
    for i = 0, 3 do
		local ri = i
		_G['defaultStrum'..i..'X'] = _G["defaultOpponentStrumX"..ri]
		_G['defaultStrum'..i..'Y'] = _G["defaultOpponentStrumY"..ri]
	end
	for i = 4, 7 do
		local ri = i-4
		_G['defaultStrum'..i..'X'] = _G["defaultPlayerStrumX"..ri]
		_G['defaultStrum'..i..'Y'] = _G["defaultPlayerStrumY"..ri]
	end
end
function onUpdatePost(elapsed)
		if curStep >= 384 and curStep < 448 then
			strumLine2Visible = false
		 local currentBeat = (getSongPosition() / 1000) * (bpm / 120)
			for i=0,3 do
				tweenPosXAngle(i, _G['defaultStrum'..i..'X'], 0, 0.6)
				tweenPosYAngle(i, _G['defaultStrum'..i..'Y'], 0, 0.6)
			end
			end
	
	
		if curStep >= 504 and curStep < 512 then
		 local currentBeat = (getSongPosition() / 1000) * (bpm / 120)
			for i=0,7 do
				tweenPosXAngle(i, _G['defaultStrum'..i..'X'], 0, 0.6)
				tweenPosYAngle(i, _G['defaultStrum'..i..'Y'], 0, 0.6)
			end
			end
	
		if curStep >= 1088 and curStep < 1120 then
		 local currentBeat = (getSongPosition() / 1000) * (bpm / 60)
			for i=0,7 do
			tweenPosXAngle(i, _G['defaultStrum'..i..'X'], 0, 0.6)
			tweenPosYAngle(i, _G['defaultStrum'..i..'Y'], 0, 0.6)
	
			end
			end
	
end