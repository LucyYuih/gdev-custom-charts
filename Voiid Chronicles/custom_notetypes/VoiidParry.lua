--local parries = {}
local splashesD = 0
local splashes = 0
--local defaultX = {}
--local waitForParry = true
local songPos = 0
function onCreate()
    for unspawn = 0,getProperty('unspawnNotes.length')-1 do
        if getPropertyFromGroup('unspawnNotes',unspawn,'noteType') == 'VoiidParry' then
            setPropertyFromGroup('unspawnNotes',unspawn,'texture','WiiNotes/ParryNote')
            setPropertyFromGroup('unspawnNotes',unspawn,'offset.x',100)
            setPropertyFromGroup('unspawnNotes',unspawn,'offset.y',250)
            setPropertyFromGroup('unspawnNotes',unspawn,'copyX',false)
            setPropertyFromGroup('unspawnNotes',unspawn,'copyY',false)
            setPropertyFromGroup('unspawnNotes',unspawn,'blockHit',true)
            --[[if getPropertyFromGroup('unspawnNotes',unspawn,'mustPress') then
				table.insert(parries,getPropertyFromGroup('unspawnNotes',unspawn,'strumTime'))
			end]]---
            setPropertyFromGroup('unspawnNotes',unspawn,'rgbShader.enabled',false)
            setPropertyFromGroup('unspawnNotes',unspawn,'noteSplashData.disabled',true)
        end
    end
end
function strumPlayAnim(anim,force)
    local offsetX,offsetY = 0,0
    if anim == 'confirm' then
        offsetX,offsetY = 25,30
    elseif anim == 'press' then
        offsetX,offsetY = -3,-3
    end
    setProperty('StrumMiddle.offset.x',30 + offsetX)
    setProperty('StrumMiddle.offset.y',30 + offsetY)
    objectPlayAnimation('StrumMiddle',anim,force)
end
function onCreatePost()
    --[[for strums = 0,7 do
        table.insert(defaultX,getPropertyFromGroup('strumLineNotes',strums,'x'))
    end]]--
	makeAnimatedLuaSprite('StrumMiddle','noteSkins/NOTE_assets',getPropertyFromGroup('strumLineNotes',5,'x') + 56,getPropertyFromGroup('strumLineNotes',5,'y') )
	scaleObject('StrumMiddle',0.7,0.7)
	addAnimationByPrefix('StrumMiddle','confirm','square confirm',24,false)
	addAnimationByPrefix('StrumMiddle','press','square press',24,false)
	addAnimationByPrefix('StrumMiddle','static','square static',24,true)
	objectPlayAnimation('StrumMiddle','static',false)
	setObjectCamera('StrumMiddle','hud')
    setProperty('StrumMiddle.alpha',0.001)
	addLuaSprite('StrumMiddle',false)
	--addCharacterToMap('dad', 'Wiik3EchoParry')



end
function onUpdate()
    songPos = getSongPosition()
    if keyboardJustPressed('SPACE') then
        strumPlayAnim('press',true)
    end
    if splashes > splashesD then
        for splash = splashesD + 1,splashes do
            --setProperty('ParrySplash'..splash..'.alpha',getProperty('StrumMiddle.alpha'))
            if getProperty('ParrySplash'..splash..'.animation.curAnim.finished') then
                removeLuaSprite('ParrySplash'..splash,true)
                splashesD = splashesD + 1
            end
        end
    end
    --[[if #parries > 0 then
        local offset = stepCrochet * 10
        for parry = 1,#parries do
            if parries[parry] - songPos <= offset and waitForParry then
                for strum = 4,7 do
                    if strum <= 5 then
                        noteTweenX('middleparry'..strum,strum,defaultX[strum + 1] - 56,stepCrochet*0.001*4,'cubeOut')
                    else
                        noteTweenX('middleparry'..strum,strum,defaultX[strum + 1] + 56,stepCrochet*0.001*4,'cubeOut')
                    end
                end
                doTweenAlpha('MiddleParry','StrumMiddle',1,stepCrochet*0.001*4,'cubeOut')
                waitForParry = false
            end
            if parries[parry] < songPos-144 then
                if not waitForParry and parries[parry + 1] - songPos > offset * 2 then
                    waitForParry = true
                    for strum = 4,7 do
                        noteTweenX('middleparry'..strum,strum,defaultX[strum + 1],stepCrochet*0.001*4,'cubeIn')
                    end
                    doTweenAlpha('MiddleParry','StrumMiddle',0,stepCrochet*0.001*4,'cubeIn')
                end
                table.remove(parries,parry)
                break
            end
        end
    end]]--
    if getProperty('notes.length')-1 > 0 then
        for notes = 0,getProperty('notes.length')-1 do
            if getPropertyFromGroup('notes',notes,'noteType') == 'VoiidParry' then
                setPropertyFromGroup('notes',notes,'x',getProperty('StrumMiddle.x'))
                setPropertyFromGroup('notes',notes,'y',getProperty('StrumMiddle.y') + getPropertyFromGroup('notes',notes,'distance'))
                if getPropertyFromGroup('notes',notes,'canBeHit') and getPropertyFromGroup('notes',notes,'mustPress') and (not botPlay and keyboardJustPressed('SPACE') or botPlay and getPropertyFromGroup('notes',notes,'strumTime') - songPos <= 10) then
                    callOnLuas('goodNoteHit',{notes,getPropertyFromGroup('notes',notes,'noteData'),'VoiidParry',getPropertyFromGroup('notes',notes,'isSustainNote')},false,false)
                    strumPlayAnim('confirm',true)
                    removeFromGroup('notes',notes)
                    --removeFromGroup('notes',notes)
                end
            end
        end
    end
    if not keyboardPressed('SPACE') and not botPlay or getProperty('StrumMiddle.animation.curAnim.finished') and botPlay then
        strumPlayAnim('static',false)
    end
end
function detectRating(pos)
    local cal = math.abs(pos - songPos)
    if cal <= getPropertyFromClass('backend.ClientPrefs','data.sickWindow') then
        return 'sick'
    elseif cal <= getPropertyFromClass('backend.ClientPrefs','data.goodWindow') then
        return 'good'
    elseif cal <= getPropertyFromClass('backend.ClientPrefs','data.badWindow') then
        return 'bad'
    else
        return 'shit'
    end
end
function goodNoteHit(id,data,type,sus)
    if type == 'VoiidParry' then
        if detectRating(getPropertyFromGroup('notes',id,'strumTime')) == 'sick' then
            splashes = splashes + 1
            local name = 'ParrySplash'..splashes
            makeAnimatedLuaSprite(name,'noteSplashes/noteSplashes',getProperty('StrumMiddle.x'),getProperty('StrumMiddle.y'))
            addAnimationByPrefix(name,'splash','note splash square',24,false)
            scaleObject(name,1.2,1.2)
            setProperty(name..'.offset.x',20)
            setProperty(name..'.offset.y',70)
            setProperty(name..'.alpha',getPropertyFromClass('backend.ClientPrefs','data.splashAlpha'))
            setObjectCamera(name,'hud')
            addLuaSprite(name,true)
        end
        callScript('scripts/global_functions','playerDodge',{})
    end
end