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
 if curStep == 126 or curStep == 0.1 or curStep == 1154 or curStep == 624 or curStep == 1648 or curStep == 896 or curStep == 2160 or curStep == 2176 or curStep == 2161 or curStep == 2162 or curStep == 2163 or curStep == 2164 or curStep == 2165 or curStep == 2166 or curStep == 2167 or curStep == 2168 or curStep == 2169 or curStep == 2170 or curStep == 2171 or curStep == 2172 or curStep == 2173 or curStep == 2174 or curStep == 2175 or curStep == 2176.1 then
local currentBeat = (getSongPosition() / 1000) * (bpm / 120)
		for i=0,7 do
		tweenPosXAngle(i, _G['defaultStrum'..i..'X'], 0, 0.6)
		tweenPosYAngle(i, _G['defaultStrum'..i..'Y'], 0, 0.6)
end
end
end