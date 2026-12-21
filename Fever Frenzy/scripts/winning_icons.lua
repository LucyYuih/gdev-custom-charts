function onCreatePost()
    makeBFIcons()
    makeDadIcons()
end

function onUpdatePost()
    updateBFIcons()
    updateDadIcons()
end

function onEvent(name, value1, value2)
        if name == 'Change Character' then
    makeBFIcons()
    makeDadIcons()
    end
end

function makeBFIcons()
    if not hideHud then
        makeAnimatedLuaSprite('BFWinIcon', nil, getProperty('iconP1.x'), getProperty('iconP1.y'))
        loadGraphic('BFWinIcon', 'icons/icon-'..getProperty('boyfriend.healthIcon'), 150)
        addAnimation('BFWinIcon', 'icons/icon-'..getProperty('boyfriend.healthIcon'), {0, 1, 2}, 0, true)
        addAnimation('BFWinIcon', 'icons/icon-'..getProperty('boyfriend.healthIcon'), {1, 0, 0}, 0, true)
        addAnimation('BFWinIcon', 'icons/icon-'..getProperty('boyfriend.healthIcon'), {2, 0, 0}, 0, true)
        addLuaSprite('BFWinIcon', true)
          setProperty('BFWinIcon.flipX', true)
        --setProperty('icon3.antialiasing', false)
        setObjectOrder('BFWinIcon', getObjectOrder('iconP1') + 1)
        setObjectCamera('BFWinIcon', 'hud')
        setProperty('iconP1.visible', false)
        setProperty('BFWinIcon.alpha', getProperty('iconP1.alpha'))
        setProperty('BFWinIcon.color', getProperty('iconP1.color'))
    end
end

function makeDadIcons()
    if not hideHud then
        makeAnimatedLuaSprite('WinningIconDad', nil, getProperty('iconP2.x'), getProperty('iconP2.y'))
        loadGraphic('WinningIconDad', 'icons/icon-'..getProperty('dad.healthIcon'), 150)
        addAnimation('WinningIconDad', 'icons/icon-'..getProperty('dad.healthIcon'), {0, 1, 2}, 0, true)
        addAnimation('WinningIconDad', 'icons/icon-'..getProperty('dad.healthIcon'), {1, 0, 0}, 0, true)
        addAnimation('WinningIconDad', 'icons/icon-'..getProperty('dad.healthIcon'), {2, 0, 0}, 0, true)
        addLuaSprite('WinningIconDad', true)
        --setProperty('icon3.antialiasing', false)
        setObjectOrder('WinningIconDad', getObjectOrder('iconP2') - 1)
        setObjectCamera('WinningIconDad', 'hud')
        setProperty('iconP2.visible', false)
        setProperty('WinningIconDad.alpha', getProperty('iconP2.alpha'))
        setProperty('WinningIconDad.color', getProperty('iconP2.color'))
    end
end

function updateBFIcons()
    if not hideHud then
        setProperty('BFWinIcon.y', getProperty('iconP1.y'))
        setProperty('BFWinIcon.x', getProperty('iconP1.x'))
        setProperty('BFWinIcon.origin.y', getProperty('iconP1.origin.y'))
        setProperty('BFWinIcon.origin.x', getProperty('iconP1.origin.x'))
        setProperty('BFWinIcon.scale.x', getProperty('iconP1.scale.x'))
        setProperty('BFWinIcon.scale.y', getProperty('iconP1.scale.y'))
        setObjectOrder('BFWinIcon', getObjectOrder('iconP1') + 1)
        setProperty('BFWinIcon.angle', getProperty('iconP1.angle'))
        setProperty('BFWinIcon.alpha', getProperty('iconP1.alpha'))
        setProperty('BFWinIcon.color', getProperty('iconP1.color'))
        end
        if getProperty('healthBar.percent') < 20 then
            setProperty('BFWinIcon.animation.curAnim.curFrame', '1')
        else
            if getProperty('healthBar.percent') > 80 then
                setProperty('BFWinIcon.animation.curAnim.curFrame', '2')
            else
            setProperty('BFWinIcon.animation.curAnim.curFrame', '0')
        end
    end
end

function updateDadIcons()
    if not hideHud then
        setProperty('WinningIconDad.y', getProperty('iconP2.y'))
        setProperty('WinningIconDad.x', getProperty('iconP2.x'))
        setProperty('WinningIconDad.origin.y', getProperty('iconP2.origin.y'))
        setProperty('WinningIconDad.origin.x', getProperty('iconP2.origin.x'))
        setProperty('WinningIconDad.scale.x', getProperty('iconP2.scale.x'))
        setProperty('WinningIconDad.scale.y', getProperty('iconP2.scale.y'))
        setObjectOrder('WinningIconDad', getObjectOrder('iconP2') + 1)
        setProperty('WinningIconDad.angle', getProperty('iconP2.angle'))
        setProperty('WinningIconDad.alpha', getProperty('iconP2.alpha'))
        setProperty('WinningIconDad.color', getProperty('iconP2.color'))
        end
        if getProperty('healthBar.percent') < 20 then
            setProperty('WinningIconDad.animation.curAnim.curFrame', '2')
        else
            if getProperty('healthBar.percent') > 80 then
                setProperty('WinningIconDad.animation.curAnim.curFrame', '1')
            else
            setProperty('WinningIconDad.animation.curAnim.curFrame', '0')
        end
            end
        end