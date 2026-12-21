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


if curStep >= 256 and curStep < 272 then
local currentBeat = (getSongPosition() / 1000) * (bpm / 240)
		for i=0,7 do
			tweenPosXAngle(i, _G['defaultStrum'..i..'X'], 0, 0.6, 'setDefault')
			tweenPosYAngle(i, _G['defaultStrum'..i..'Y'], 0, 0.6, 'setDefault')
	end
	end

	
if curStep >= 640 and curStep < 704 then -- return
local currentBeat = (getSongPosition() / 1000) * (bpm / 1000)
		for i=0,7 do
			tweenPosXAngle(i, _G['defaultStrum'..i..'X'], 0, 0.6, 'setDefault')
			tweenPosYAngle(i, _G['defaultStrum'..i..'Y'], 0, 0.6, 'setDefault')
	end
	end
	end