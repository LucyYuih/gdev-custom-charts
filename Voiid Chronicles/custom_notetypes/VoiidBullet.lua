local bleedTime = 0
local bleedDamage = 0.2
function onCreate()
	local xOffsets = {60, 50, 50, 15}
	local yOffsets = {25, 30, 65, 0}
    for i = 0,getProperty('unspawnNotes.length')-1 do
		if getPropertyFromGroup('unspawnNotes',i,'noteType') == 'VoiidBullet' then
			setPropertyFromGroup('unspawnNotes',i,'texture', 'WiiNotes/VoiidBullet')
			setPropertyFromGroup('unspawnNotes',i,'missHealth',0.5)
			local nd = getPropertyFromGroup('unspawnNotes',i,'noteData')
			if not getPropertyFromGroup('unspawnNotes',i,'isSustainNote') then
				setPropertyFromGroup('unspawnNotes',i,'offset.x', xOffsets[nd+1] * getPropertyFromGroup('unspawnNotes',i,'scale.x')) --set offset, make sure its scales with it so it matches with extra keys
				setPropertyFromGroup('unspawnNotes',i,'offset.y', yOffsets[nd+1] * getPropertyFromGroup('unspawnNotes',i,'scale.y'))--doing it inside here because each bullet needs a specific offset lol
			end
			setPropertyFromGroup('unspawnNotes',i,'rgbShader.enabled',false)
		end
    end
	
	callShader('createShader',{'bleed', 'VignetteEffect'})
	callShader('runShader',{'camHUD','bleed'})
    shaderVar('bleed', 'strength', 10)
    shaderVar('bleed', 'size', 0.0)
	shaderVar('bleed', 'red', 255)
end
local tracerCount = 0
local function mattShot()
	characterPlayAnim('dad', 'shoot', true)
	setProperty('dad.specialAnim', true)
	makeTracer()
end
function callShader(func,vars)
	callScript('scripts/shader',func,vars)
end
function shaderVar(shader,var,value)
	callShader('setShaderVar',{shader,var,value})
end
function goodNoteHit(id, data, noteType,sus) --the	
	if noteType == 'VoiidBullet' then
		mattShot()
		callScript('scripts/global_functions','playerDodge',{false,data})
	end
end
function noteMiss(id, data, noteType,sus) --the	
	if noteType == 'VoiidBullet' then
		mattShot()
		bleedTime = bleedTime + 5
	end
end
function makeTracer()
	local sprName = 'tracer'..tracerCount
	makeLuaSprite(sprName, nil, getProperty('dad.x')+460, getProperty('dad.y')+280+getProperty('dad.positionArray[1]'))
	makeGraphic(sprName, 4000, 5, 'ffffff')
	doTweenAlpha(sprName..'Alpha',sprName, 0, 1, 'cubeOut')
	--updateHitbox(sprName)

	--setObjectOrder('boyfriendGroup', getObjectOrder(sprName))
	setProperty(sprName..'.angle',10 + (math.random()*2))
	addLuaSprite(sprName,true)
	setObjectOrder(sprName, getObjectOrder('dadGroup')+3)
	updateHitbox(sprName)
	tracerCount = tracerCount + 1
	if tracerCount > 25 then
		tracerCount = 0;
	end
end

function lerp(a, b, ratio)
	return a + ratio * (b - a); --the funny lerp
end
local vigSize = 0
function onUpdate(elapsed)
	local targetVigSize = bleedTime*0.05
	if targetVigSize < 0 then
		targetVigSize = 0
	end
	vigSize = lerp(vigSize, targetVigSize, elapsed*8)
	if vigSize ~= 0 then
		shaderVar('bleed', 'size', vigSize)
	end
	if bleedTime > 0 then
		bleedTime = bleedTime - elapsed
		local damage = bleedDamage*elapsed
		local healthAfter = getHealth() - damage
		if healthAfter > 0.01+damage then
			setHealth(healthAfter)
		else
			--setHealth(damage)
		end
	end
end