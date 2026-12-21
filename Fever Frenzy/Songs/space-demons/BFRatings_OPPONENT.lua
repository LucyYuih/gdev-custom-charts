-- Settings (Opponent) --

    -- you angered him. | Swords 8/24/2022

    local visibleOp = true   -- Show it?

    local hidePlayer = false

    local pixelOp = false

    local foreverComboCountOp = true

    local constantGameCam = true               -- Keeps things hooked onto character

    local imagePathOp  = 'ratings/Kade/'
    local ratingGrabOp = {'sick', 'good', 'bad', 'shit'}
    local numPrefixOp  = 'num'
    local numSuffixOp  = ''

    local defaultPosRatingOp   = {350, 440}   -- Positions it'll use | default numbers: 350, 440
    local defaultPosNumOp      = {380, 535}                           --| default numbers: 380, 535

    local defaultPosRateGameOp = {nil, nil} -- Position for game cam
    local defaultPosNumGameOp  = {nil, nil}

    local ratingScaleOp        = {0.69, 0.69} -- DEFAULT: rating = 0.69, 0.69 | num = 0.5, 0.5
    local numScaleOp           = {0.5, 0.5}

    local onPlayerComboOp = false

    local camSetOp = 'game'  -- Hud | Game | Other

    local randGoods = false -- Makes some goods occasionally appear 
    local randBads  = false -- Makes some bads occasionally appear         | Should you turn all these on? Probably not
    local randShits = false -- Makes some shits occasionally appear 
    local chanceGood
    local chanceBad 
    local chanceShit

-- Modes (Opponent) --

    local simpleModeOp     = false

    local stationaryModeOp = false

    local hideRatingOp     = false 
    local hideNumsOp       = false 

    local colorRatingsOp   = false -- Ratings based on which you get
    local colorSyncingOp   = false -- Rating takes color of direction pressed 
    local colorFadeOp      = false  -- Fade to base

    local colorNumbersOp   = false -- Same as above, but for numbers
    local colorSyncNumsOp  = false
    local colorFadeNumsOp  = true

-- Colors --

    -- Opponent --

    local ratingColorsOp = {'68fafc', '48f048', 'fffecb', 'ffffff'}     

    local colorSyncOp = {'c24b99', '68fafc', '12fa05', 'f9393f'} 

-- ANIMATED RATINGS Settings --
    local ANIMATEDOP = false  -- Uses rating settings from up there

        -- If your ratings are all seperate. if not, just name them all the same
        local fileNames = {'ratings/testRating', 'ratings/testRating', 'ratings/testRating', 'ratings/testRating'}         
        local animNames = {'sick_', 'good_', 'bad_', 'shit_'}  -- Names of animations on .xml
        local animFrameRate = 60

        local animRatePos = {450, 280}
        local animRatePosGame = {nil, nil}
        local animRateOffsts = {490, 260}   -- If "onPlayerCombo" and its not quite where you want
        local animRatScale = {4, 4}

        local veloctitty = true             -- Should it hop like the regular ratings
        local ratPixl = true                -- Is the rating pixelly
        local colorAnim = false             -- Color it like regular
        local singleAnim = false            -- Only one rating at a time
        local animFade = true               -- Should it fade like regular ratings
            local initDelay = 0.2           -- Incase your rating fades before it completes the animation (How long it shows before the fade)
        --------------------------------------------------------------------------------------------------------------------------------------
        local fileNamesOp = {'ratings/testRating', 'ratings/testRating', 'ratings/testRating', 'ratings/testRating'}         
        local animNamesOp = {'sick_', 'good_', 'bad_', 'shit_'}
        local animFrameRateOp = 60

        local animRatePosOp = {350, 440}
        local animRatePosGameOp = {nil, nil}
        local animRateOffstsOp = {490, 260}
        local animRatScaleOp = {4, 4}

        local veloctittyOp = true          
        local ratPixlOp = true             
        local colorAnimOp = false          
        local singleAnimOp = false         
        local animFadeOp = true            
            local initDelayOp = 0.2

-- Dont touch these unless you know what you're doing | I don't sadly :(
    local fakeCombo = 0
    local thousOp = false
    local ehOp = 0
    local hmmOp = ''
    --
    local once = false -- for said option
    local onceOp = false
    local brokeCombo = nil -- only one set of 0's will appear if you miss more than 1 time in a row

--------------------------------------------------------------------------|The Code Shit|---------------------------------------------------------------------------------------------
-----------------------------------------------------------------------|By Unholywanderer04|------------------------------------------------------------------------------------------

function onDestroy()
    setPropertyFromClass('ClientPrefs', 'hideHud', false) -- So the stupid thing actually (hopefully) unhides once you complete a song >:(
end

function onCreatePost()
    if getPropertyFromClass('PlayState', 'isPixelStage') then
        pixelOp = true
    end
   
    -- Pixel shit, move this if you're gonna do sumthin wacky --
    -- But if it's for setting a stage, like the school, just keep it here --

    if pixelOp then
        imagePathOp = 'pixelUI/'

        ratingGrabOp = {'sick-pixel', 'good-pixel', 'bad-pixel', 'shit-pixel'}
        ratingScaleOp = {5, 5}

        numSuffixOp = '-pixel'
        numScaleOp = {5.5, 5.5}

        defaultPosRateGameOp = {getProperty('gf.x') - 150, getProperty('gf.y') + 150}
        defaultPosNumGameOp = {getProperty('gf.x') - 150, getProperty('gf.y') + 250}

        colorSyncOp = {'e276ff', '3dcaff', '71e300', 'ff884e'}

        ratingColorsOp[1] = '3dcaff'
        ratingColorsOp[2] = '71e300'
    end

    -- Rating check --
    if defaultPosRateGameOp[1] == nil and defaultPosRateGameOp[2] == nil then
        defaultPosRateGameOp = {getProperty('dad.x') + 370, getProperty('dad.y') + 150} end


    -- Number check --
    if defaultPosNumGameOp[1] == nil and defaultPosNumGameOp[2] == nil then
        defaultPosNumGameOp = {defaultPosRateGameOp[1] + 30, defaultPosRateGameOp[2] + 100} end

    -- Animated --
    if animRatePosGameOp[1] == nil and animRatePosGameOp[2] == nil then
        animRatePosGameOp = {getProperty('dad.x') + 370, getProperty('dad.y') + 150} end

    if visible == true then -- getting rid of this crashes the game??? alright????
        --setPropertyFromClass('ClientPrefs', 'hideHud', true)
    end
end

local begin = false
local didIt = false
function onUpdate(elapsed)
    if hidePlayer then
        setPropertyFromClass('ClientPrefs', 'hideHud', true)
    elseif not hidePlayer then
        setPropertyFromClass('ClientPrefs', 'hideHud', false)
    end

    if constantGameCam then
        if camSetOp == 'game' then
            dadPos = getProperty('dad.positionArray')

            if not pixelOp then
                dad1 = dadPos[1] + (getProperty('dad.x') + 320)
                dad2 = getMidpointY('dad') - 150
            else
                dad1 = dadPos[1] + (getMidpointX('dad') - 330)
                dad2 = dadPos[2] + 150
            end

            defaultPosRateGameOp = {dad1, dad2}
            defaultPosNumGameOp  = {defaultPosRateGameOp[1] + 30, defaultPosRateGameOp[2] + 100}
            animRatePosGameOp    = {dad1, dad2}
        end
    end

    -- These are here for more randomness --
    chanceGood = math.random(1, 50)
    chanceBad = math.random(1, 65)
    chanceShit = math.random(1, 74)
end

function animatedAss(char)
    if singleAnimOp then ehOp = 0 end
    sob = hmmOp ..'lyOp'.. ehOp

    if onPlayerComboOp and camSetOp == 'hud' then
        if ratiNumOp ~= nil then
            makeAnimatedLuaSprite(sob, fileNamesOp[ratiNumOp], animRateOffstsOp[1] + comboOffset[1], animRateOffstsOp[2] - comboOffset[2])
            addAnimationByPrefix(sob, 'yeah', animNamesOp[ratiNumOp], animFrameRateOp, false)
        end
    elseif camSetOp == 'game' then
        if ratiNumOp ~= nil then
            makeAnimatedLuaSprite(sob, fileNamesOp[ratiNumOp], animRatePosGameOp[1], animRatePosGameOp[2])
            addAnimationByPrefix(sob, 'yeah', animNamesOp[ratiNumOp], animFrameRateOp, false)
        end
    else
        if ratiNumOp ~= nil then
            makeAnimatedLuaSprite(sob, fileNamesOp[ratiNumOp], animRatePosOp[1], animRatePosOp[2])
            addAnimationByPrefix(sob, 'yeah', animNamesOp[ratiNumOp], animFrameRateOp, false)
        end
    end
    if colorAnimOp then
        setProperty(sob .. '.color', getColorFromHex(thisOneOp))
    end
    setObjectCamera(sob, camSetOp)
    setObjectOrder(sob, getObjectOrder('strumLineNotes')-1)
    scaleObject(sob, animRatScaleOp[1], animRatScaleOp[2])
    
    objectPlayAnimation(sob, 'yeah', false)

    if ratPixlOp then setProperty(sob ..'.antialiasing', false) end
    addLuaSprite(sob, true)
    
    if veloctittyOp then
        setProperty(sob ..'.acceleration.y', 550)
        setProperty(sob ..'.velocity.x', math.random(0,10))
        setProperty(sob ..'.velocity.y', -180)
    end
    if animFadeOp then
        doTweenAlpha('nachotweenAnimOpp' .. anHmmOp .. fakeEhOp, sob, 0, initDelayOp + (stepCrochet * 0.004), 'quartIn')
    end
    if colorFadeOp and colorAnimOp then
        doTweenColor('coolAnimOp', sob, ratingColorsOp[4], 0.2 + (stepCrochet * 0.002), 'quartIn')
    end
    
end

---------------------------- Daddy Dearest <3 (Opponent) ---------------------------------

function opponentNoteHit(id, direction, noteType, isSustainNote) 
    if visibleOp == true then
        comboOffset = getPropertyFromClass('ClientPrefs', 'comboOffset') -- rating offsets
        if not isSustainNote then

            if simpleModeOp then
                ehOp = 0 -- Keep at 0 so it can't spawn more than one
            end

            strumTime = getPropertyFromGroup('notes', id, 'strumTime')
            hmmOp = getRating(strumTime - getSongPosition() + getPropertyFromClass('ClientPrefs','ratingOffset'), 'dad')
            if hideRatingOp then
                hmmOp = ''
            end

            anHmmOp = hmmOp
            ratingColoOp = ''
            ratiNumOp = 0

            if  hmmOp == 'sick' then ratiNumOp = 1 elseif 
                hmmOp == 'good' then ratiNumOp = 2 elseif
                hmmOp == 'bad'  then ratiNumOp = 3 elseif
                hmmOp == 'shit' then ratiNumOp = 4
            else
                ratiNumOp = nil
            end

            if ratiNumOp ~= nil then
                ratingColoOp = ratingColorsOp[ratiNumOp]
            else
                ratingColoOp = ratingColorsOp[4]
            end

            thisOneOp = nil

            if colorRatingsOp and not colorSyncingOp then
                thisOneOp = ratingColoOp
            elseif colorSyncingOp then
                if hmmOp ~= 'shit' then thisOneOp = colorSyncOp[direction+1] else thisOneOp = ratingColorsOp[4] end
            else
                thisOneOp = ratingColorsOp[4]
            end

            if colorNumbersOp and not colorSyncNumsOp then numUseOp = ratingColoOp
            elseif colorSyncNumsOp == true then numUseOp = colorSyncOp[direction+1]
            else numUseOp = ratingColorsOp[4] end

            -------------------------------Ratings---------------------------------------
            if ANIMATEDOP then
                animatedAss()
            else
                ratingSpawnOp = hmmOp ..'lyOp' .. ehOp
                if onPlayerComboOp and camSetOp == 'hud' then
                    if ratiNumOp ~= nil then
                        makeLuaSprite(ratingSpawnOp, imagePathOp .. ratingGrabOp[ratiNumOp], 400 + comboOffset[1], 230 - comboOffset[2])
                    end
                elseif camSetOp == 'game' then
                    if ratiNumOp ~= nil then
                        makeLuaSprite(ratingSpawnOp, imagePathOp .. ratingGrabOp[ratiNumOp], defaultPosRateGameOp[1], defaultPosRateGameOp[2])
                    end
                else
                    if ratiNumOp ~= nil then
                        makeLuaSprite(ratingSpawnOp, imagePathOp .. ratingGrabOp[ratiNumOp], defaultPosRatingOp[1], defaultPosRatingOp[2])
                    end
                end
                setProperty(ratingSpawnOp .. '.color', getColorFromHex(thisOneOp))
                setObjectCamera(ratingSpawnOp, camSetOp)
                setObjectOrder(ratingSpawnOp, getObjectOrder('strumLineNotes')-1)
                scaleObject(ratingSpawnOp, ratingScaleOp[1], ratingScaleOp[2])
                if pixelOp then
                    setProperty(ratingSpawnOp .. '.antialiasing', false)
                end
                addLuaSprite(ratingSpawnOp, true)
                if stationaryModeOp == false then
                    setProperty(ratingSpawnOp .. '.acceleration.y', 550)
                    setProperty(ratingSpawnOp ..'.velocity.x', math.random(0,10))
                    setProperty(ratingSpawnOp ..'.velocity.y', -180)
                end
                doTweenAlpha('nachotweenSickO' .. ehOp, ratingSpawnOp, 0, 0.2 + (stepCrochet * 0.004), 'quartIn')
                if colorFadeOp then
                    doTweenColor('coolSOp' .. ehOp, ratingSpawnOp, ratingColorsOp[4], 0.2 + (stepCrochet * 0.002), 'quartIn')
                end
                if getProperty(ratingSpawnOp ..'.alpha') == 0 then
                    removeLuaSprite(ratingSpawnOp, false)
                end 
            end

            ehOp = ehOp + 1 -- makes it look right
            if ehOp > 100 then
                ehOp = 0 
            end

            -------------------------------Counter---------------------------------------
            fakeCombo = fakeCombo + 1
            if fakeCombo > 9999 then
                fakeCombo = 9999 -- finally, fixed max value
            end

            fakeAssComboAss = {}

            unoOp = table.insert(fakeAssComboAss, ((fakeCombo % 10)))
            dosOp = table.insert(fakeAssComboAss, math.floor((fakeCombo / 10) % 10))
            thrOp = table.insert(fakeAssComboAss, math.floor((fakeCombo / 100) % 10))
            if fakeCombo >= 1000 then
                fuoOp = table.insert(fakeAssComboAss, math.floor((fakeCombo / 1000) % 10))
            end
            --------------------------------Numbers----------------------------------------

            if hideNumsOp == false then                    
                numCount = 1 -- 1
                if fakeCombo >= 10 then numCount = 2 end -- 01
                if fakeCombo >= 100 or foreverComboCountOp == false then numCount = 3 end -- 001
                if fakeCombo >= 1000 then numCount = 4 end -- 0001

                sequence = nil
                for i = 1, numCount do
                    if foreverComboCountOp then multBy = (((i + 2) - numCount) * 43) else multBy = ((i - 1) * 43) end

                    sequence = numPrefixOp .. fakeAssComboAss[i] .. numSuffixOp
                    spawnOp = ehOp .. i
                
                    if onPlayerComboOp and camSetOp == 'hud' then
                        makeLuaSprite('numOp' .. spawnOp, imagePathOp .. sequence, 444 + comboOffset[3] - multBy, 390 - comboOffset[4])
                    elseif camSetOp == 'game' then
                        makeLuaSprite('numOp' .. spawnOp, imagePathOp .. sequence, defaultPosNumGameOp[1] - multBy, defaultPosNumGameOp[2])
                    else
                        makeLuaSprite('numOp' .. spawnOp, imagePathOp .. sequence, defaultPosNumOp[1] - multBy, defaultPosNumOp[2])
                    end
                    setObjectCamera('numOp' .. spawnOp, camSetOp)
                    setProperty('numOp' .. spawnOp .. '.color', getColorFromHex(numUseOp))
                    setObjectOrder('numOp' .. spawnOp, getObjectOrder('strumLineNotes')-1)
                    if pixelOp then
                        setProperty('numOp' .. spawnOp .. '.antialiasing', false)
                    end
                    scaleObject('numOp' .. spawnOp, numScaleOp[1], numScaleOp[2])
                    addLuaSprite('numOp' .. spawnOp, true)
                    if stationaryModeOp == false then
                        setProperty('numOp' .. spawnOp .. '.acceleration.y', math.random(200, 400))
                        setProperty('numOp' .. spawnOp ..'.velocity.x', math.random(-5, 5))
                        setProperty('numOp' .. spawnOp ..'.velocity.y', math.random(-140, -160))
                    end
                    doTweenAlpha('nachotweenNumOpGo' .. ehOp .. i, 'numOp' .. spawnOp, 0, 0.2 + (stepCrochet * 0.008), 'quartIn')
                    if colorFadeNumsOp then
                        doTweenColor('itsjustafadOp' .. ehOp .. i, 'numOp' .. spawnOp, ratingColorsOp[4], 0.2 + (stepCrochet * 0.005), 'quartIn')
                    end
                end
            end
        end
    end
end

function getRating(diff, char) -- fused them, cuz they basically did the same thing
    if char == 'dad' then
        if chanceGood >= 48 and randGoods then return 'good' elseif 
           chanceBad  >= 63 and randBads  then return 'bad'  elseif 
           chanceShit >= 72 and randShits then return 'shit' else
           return 'sick'
        end
    end
end

function onMoveCamera(c)
    if c == 'dad' then
    camSetOp = 'game'
else

    camSetOp = 'hud'
end
end