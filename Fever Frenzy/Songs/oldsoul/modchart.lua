local showOnlyStrums = false
local strumLine1Visible = true
local strumLine2Visible = true

function setActorX(val, i)
	setPropertyFromGroup("strumLineNotes", i, "x", val)
end
function setActorY(val, i)
	setPropertyFromGroup("strumLineNotes", i, "y", val)
end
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
	if curStep >= 0.1 then
local currentBeat = (getSongPosition() / 1000) * (bpm / 65)
		for i=0,7 do
			setActorX(_G['defaultStrum'..i..'X'] + 12.5 * math.sin((currentBeat + i*50) * math.pi), i)
			setActorY(_G['defaultStrum'..i..'Y'] + 8 * math.cos((currentBeat + i*0.25) * math.pi), i)
		end
		end
		end