function onCreate()


    makeLuaText('timeTxtVoiid','',400,0,0)
    setObjectCamera('timeTxtVoiid','hud')
    setTextBorder('timeTxtVoiid',1,'000000')
    setTextSize('timeTxtVoiid',20)

    makeLuaSprite('timeBarVoiid','timeBarBG')
    setObjectCamera('timeBarVoiid','hud')

    screenCenter('timeBarVoiid','x')
    --addLuaSprite('timeBarVoiid',true)
end
function onCreatePost()
    if timeBarType == 'Disabled' then
        setProperty('timeTxtVoiid.visible',false)
        setProperty('timeBarBGVoiid.visible',false)
    end

    if version < '0.7' then
        runHaxeCode(
            [[
                game.healthBarBG.loadGraphic(Paths.image('healthBar_bg'));
                game.healthBar.scale.set(1.02,1.35);
                game.healthBarBG.offset.x = 15;
                game.healthBarBG.offset.y = 15;
                game.timeBarBG.scale.x = 1.2;
                game.remove(game.healthBarBG);
                game.insert(game.members.indexOf(game.healthBar)+1,game.healthBarBG);
                game.insert(game.members.indexOf(game.timeBar)+1,game.getLuaObject('timeBarVoiid'));
                return;
            ]]
        )
        setObjectOrder('timeTxtVoiid',getObjectOrder('timeTxt'))
    else
        runHaxeCode(
            [[
                game.healthBar.bg.loadGraphic(Paths.image('healthBar_bg'));
                game.healthBar.leftBar.scale.set(1.02,1.35);
                game.healthBar.rightBar.scale.set(1.02,1.35);
                game.healthBar.bg.offset.x = 15;
                game.healthBar.bg.offset.y = 15;
                game.timeBar.bg.scale.x = 1.2;
                game.uiGroup.insert(game.uiGroup.members.indexOf(game.timeTxt),game.getLuaObject('timeTxtVoiid'));
                game.uiGroup.insert(game.uiGroup.members.indexOf(game.timeBar),game.getLuaObject('timeBarVoiid'));
                
                return;
            ]]
        )
    end
    
    
    setTextSize('scoreTxt',16)
    scaleObject('timeBar',1.2,1)
    setProperty('timeBar.offset.x',0)
    setProperty('timeTxt.visible',false)
    setProperty('timeBar.visible',false)
    
    if not downscroll then
        setProperty('timeBar.y',5)
    else
        setProperty('timeBar.y',screenHeight-getProperty('timeBar.height'))
    end
end
function onUpdate(el)
    local songCurPos = math.max(0,getSongPosition())
    local songPos = songLength-songCurPos
    setProperty('timeBarVoiid.x',getProperty('timeBar.x') - 39)
    setProperty('timeBarVoiid.y',getProperty('timeBar.y'))
    
    setProperty('timeTxtVoiid.x',getProperty('timeTxt.x'))
    setProperty('timeTxtVoiid.y',getProperty('timeTxt.y'))

    local time = math.floor(songPos/60000)..':'..math.floor((songPos/10000) % 6)..math.floor((songPos/1000) % 10)
    --setTextString('timeTxtVoiid',songName..' - '..string.upper(getProperty('storyDifficultyText'))..'('..time..')')
    setTextString('timeTxtVoiid',songName..' - VOIID('..time..')')
end
function onUpdatePost()
    loadGraphic('timeBarVoiid','timeBarBG',452*(math.max(1,getSongPosition())/songLength),11)
end
function onUpdateScore()
    local ratFC = getProperty('ratingFC')
    local ratPercent = getProperty('ratingPercent')
    if ratFC ~= '' and ratFC ~= 'Clear' then
        local rat = getProperty('ratingName')
        if ratFC == 'SFC' then
            ratFC = 'MFC'
        elseif ratFC == 'GFC' then
            ratFC = 'SDG'
        end
        if ratPercent == 1 then
            rat = 'SSSS'
        elseif ratPercent >= 0.95 and ratPercent < 1 then
            rat = 'SSS'
        elseif ratPercent >= 0.9 and ratPercent < 0.95 then
            rat = 'SS'
        elseif ratPercent >= 0.85 and ratPercent < 0.9 then
            rat = 'A'
        elseif ratPercent >= 0.8 and ratPercent < 0.85 then
            rat = 'B+'
        end
        rat = ' - '..rat
        ratFC = ' | '..ratFC..rat
    else
        ratFC = ''
    end
    setTextString('scoreTxt','Score: '..getProperty('songScore')..' | Combo Breaks: '..getProperty('songMisses')..' | Accurancy: '..(math.floor(ratPercent*10000)/100)..'%'..ratFC)
end