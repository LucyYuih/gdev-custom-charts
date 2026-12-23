--CAMERA SYSTEM MADE BY NOOBMAN, DO NOT REMOVE MY CREDITS!

--ALSO THIS AUTOMATICALLY GRABS THE CHARACTERS CAMERA POSITION

--SETTINGS--

local dadstrength = 50
local bfstrength = 50
local debugmode = false

--NOT SETTINGS--

local dadx = 0
local dady = 0

local bfx = 0
local bfy = 0

function onCreatePost()
	if debugmode == true then
		makeLuaSprite('dadi', '', dadx, dady);
		makeGraphic('dadi', 25, 25, 'FFFFFF')
		addLuaSprite('dadi', true);

		makeLuaSprite('dadl', '', dadx -dadstrength, dady);
		makeGraphic('dadl', 25, 25, 'C24B99')
		addLuaSprite('dadl', true);

		makeLuaSprite('dadd', '', dadx, dady +dadstrength);
		makeGraphic('dadd', 25, 25, '00FFFF')
		addLuaSprite('dadd', true);

		makeLuaSprite('dadu', '', dadx, dady -dadstrength);
		makeGraphic('dadu', 25, 25, '12FA05')
		addLuaSprite('dadu', true);

		makeLuaSprite('dadr', '', dadx +dadstrength, dady);
		makeGraphic('dadr', 25, 25, 'F9393F')
		addLuaSprite('dadr', true);


		makeLuaSprite('bfi', '', bfx, bfy);
		makeGraphic('bfi', 25, 25, 'FFFFFF')
		addLuaSprite('bfi', true);

		makeLuaSprite('bfl', '', bfx -bfstrength, bfy);
		makeGraphic('bfl', 25, 25, 'C24B99')
		addLuaSprite('bfl', true);

		makeLuaSprite('bfd', '', bfx, bfy +bfstrength);
		makeGraphic('bfd', 25, 25, '00FFFF')
		addLuaSprite('bfd', true);

		makeLuaSprite('bfu', '', bfx, bfy -bfstrength);
		makeGraphic('bfu', 25, 25, '12FA05')
		addLuaSprite('bfu', true);

		makeLuaSprite('bfr', '', bfx +bfstrength, bfy);
		makeGraphic('bfr', 25, 25, 'F9393F')
		addLuaSprite('bfr', true);
	end
end

function onUpdate()
	if not mustHitSection then
		setProperty('bfi.alpha', 0.3)
		setProperty('bfl.alpha', 0.3)
		setProperty('bfd.alpha', 0.3)
		setProperty('bfu.alpha', 0.3)
		setProperty('bfr.alpha', 0.3)
		if getProperty('dad.animation.curAnim.name') == 'idle' or getProperty('dad.animation.curAnim.name') == 'idle-alt' or getProperty('dad.animation.curAnim.name') == 'danceLeft' or getProperty('dad.animation.curAnim.name') == 'danceRight' then
			triggerEvent('Camera Follow Pos',dadx,dady)

			setProperty('dadi.alpha', 1)
			setProperty('dadl.alpha', 0.5)
			setProperty('dadd.alpha', 0.5)
			setProperty('dadu.alpha', 0.5)
			setProperty('dadr.alpha', 0.5)
		end
		if getProperty('dad.animation.curAnim.name') == 'singLEFT' or getProperty('dad.animation.curAnim.name') == 'singLEFT-alt' then
			triggerEvent('Camera Follow Pos',dadx -dadstrength,dady)

			setProperty('dadi.alpha', 0.5)
			setProperty('dadl.alpha', 1)
			setProperty('dadd.alpha', 0.5)
			setProperty('dadu.alpha', 0.5)
			setProperty('dadr.alpha', 0.5)
		end
		if getProperty('dad.animation.curAnim.name') == 'singDOWN' or getProperty('dad.animation.curAnim.name') == 'singDOWN-alt' then
			triggerEvent('Camera Follow Pos',dadx,dady +dadstrength)

			setProperty('dadi.alpha', 0.5)
			setProperty('dadl.alpha', 0.5)
			setProperty('dadd.alpha', 1)
			setProperty('dadu.alpha', 0.5)
			setProperty('dadr.alpha', 0.5)
		end
		if getProperty('dad.animation.curAnim.name') == 'singUP' or getProperty('dad.animation.curAnim.name') == 'singUP-alt' then
			triggerEvent('Camera Follow Pos',dadx,dady -dadstrength)

			setProperty('dadi.alpha', 0.5)
			setProperty('dadl.alpha', 0.5)
			setProperty('dadd.alpha', 0.5)
			setProperty('dadu.alpha', 1)
			setProperty('dadr.alpha', 0.5)
		end
		if getProperty('dad.animation.curAnim.name') == 'singRIGHT' or getProperty('dad.animation.curAnim.name') == 'singRIGHT-alt' then
			triggerEvent('Camera Follow Pos',dadx +dadstrength,dady)

			setProperty('dadi.alpha', 0.5)
			setProperty('dadl.alpha', 0.5)
			setProperty('dadd.alpha', 0.5)
			setProperty('dadu.alpha', 0.5)
			setProperty('dadr.alpha', 1)
		end
	elseif mustHitSection then
		setProperty('dadi.alpha', 0.3)
		setProperty('dadl.alpha', 0.3)
		setProperty('dadd.alpha', 0.3)
		setProperty('dadu.alpha', 0.3)
		setProperty('dadr.alpha', 0.3)
		if getProperty('boyfriend.animation.curAnim.name') == 'idle' or getProperty('boyfriend.animation.curAnim.name') == 'idle-alt' or getProperty('boyfriend.animation.curAnim.name') == 'danceLeft' or getProperty('boyfriend.animation.curAnim.name') == 'danceRight' then
			triggerEvent('Camera Follow Pos',bfx,bfy)

		setProperty('bfi.alpha', 1)
		setProperty('bfl.alpha', 0.5)
		setProperty('bfd.alpha', 0.5)
		setProperty('bfu.alpha', 0.5)
		setProperty('bfr.alpha', 0.5)
		end
		if getProperty('boyfriend.animation.curAnim.name') == 'singLEFT' or getProperty('boyfriend.animation.curAnim.name') == 'singLEFT-alt' then
			triggerEvent('Camera Follow Pos',bfx -bfstrength,bfy)

		setProperty('bfi.alpha', 0.5)
		setProperty('bfl.alpha', 1)
		setProperty('bfd.alpha', 0.5)
		setProperty('bfu.alpha', 0.5)
		setProperty('bfr.alpha', 0.5)
		end
		if getProperty('boyfriend.animation.curAnim.name') == 'singDOWN' or getProperty('boyfriend.animation.curAnim.name') == 'singDOWN-alt' then
			triggerEvent('Camera Follow Pos',bfx,bfy +bfstrength)

		setProperty('bfi.alpha', 0.5)
		setProperty('bfl.alpha', 0.5)
		setProperty('bfd.alpha', 1)
		setProperty('bfu.alpha', 0.5)
		setProperty('bfr.alpha', 0.5)
		end
		if getProperty('boyfriend.animation.curAnim.name') == 'singUP' or getProperty('boyfriend.animation.curAnim.name') == 'singUP-alt' then
			triggerEvent('Camera Follow Pos',bfx,bfy -bfstrength)

		setProperty('bfi.alpha', 0.5)
		setProperty('bfl.alpha', 0.5)
		setProperty('bfd.alpha', 0.5)
		setProperty('bfu.alpha', 1)
		setProperty('bfr.alpha', 0.5)
		end
		if getProperty('boyfriend.animation.curAnim.name') == 'singRIGHT' or getProperty('boyfriend.animation.curAnim.name') == 'singRIGHT-alt' then
			triggerEvent('Camera Follow Pos',bfx +bfstrength,bfy)

		setProperty('bfi.alpha', 0.5)
		setProperty('bfl.alpha', 0.5)
		setProperty('bfd.alpha', 0.5)
		setProperty('bfu.alpha', 0.5)
		setProperty('bfr.alpha', 1)
		end
	end

		dadx = getMidpointX('dad') + 100 + (getProperty('dad.cameraPosition[0]') + getProperty('opponentCameraOffset[0]'))
		dady = getMidpointY('dad') - 100 + (getProperty('dad.cameraPosition[1]') + getProperty('opponentCameraOffset[1]'))
		
		bfx = getMidpointX('boyfriend') - 100 - (getProperty('boyfriend.cameraPosition[0]') - getProperty('boyfriendCameraOffset[0]'))
		bfy = getMidpointY('boyfriend') - 100 + (getProperty('boyfriend.cameraPosition[1]') + getProperty('boyfriendCameraOffset[1]'))

		setProperty('dadi.x', dadx)
		setProperty('dadi.y', dady)

		setProperty('dadl.x', dadx -dadstrength)
		setProperty('dadl.y', dady)

		setProperty('dadd.x', dadx)
		setProperty('dadd.y', dady +dadstrength)

		setProperty('dadu.x', dadx)
		setProperty('dadu.y', dady -dadstrength)

		setProperty('dadr.x', dadx +dadstrength)
		setProperty('dadr.y', dady)


		setProperty('bfi.x', bfx)
		setProperty('bfi.y', bfy)

		setProperty('bfl.x', bfx -bfstrength)
		setProperty('bfl.y', bfy)

		setProperty('bfd.x', bfx)
		setProperty('bfd.y', bfy +bfstrength)

		setProperty('bfu.x', bfx)
		setProperty('bfu.y', bfy -bfstrength)

		setProperty('bfr.x', bfx +bfstrength)
		setProperty('bfr.y', bfy)
end