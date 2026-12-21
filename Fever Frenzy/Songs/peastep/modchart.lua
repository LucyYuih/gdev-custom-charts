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


if curStep == 128 or curStep == 134 or curStep == 136 or curStep == 138 or curStep == 141 or curStep == 143 or curStep == 145 or curStep == 147 or curStep == 149 or curStep == 151 or curStep == 155 or curStep == 161 or curStep == 163 or curStep == 169 or curStep == 171 or curStep == 173 or curStep == 175 or curStep == 177 or curStep == 179 or curStep == 183 or curStep == 187 or curStep == 191 or curStep == 624 then
local currentBeat = (getSongPosition() / 1000) * (bpm / 2)
		for i=0,7 do
		tweenPosXAngle(i, _G['defaultStrum'..i..'X'], 0, 0.1, 'setDefault')
		tweenPosYAngle(i, _G['defaultStrum'..i..'Y'], 0, 0.1, 'setDefault')
		strumLine1Visible = true
	end
	end
	end