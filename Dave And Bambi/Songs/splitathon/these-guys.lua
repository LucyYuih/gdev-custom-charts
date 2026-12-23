FirstBambi = false;
FirstDaveSwitch = true;

--Jesus Christ and All that is holy this is taking way too long
--Dumb Script by Gostar64

function onCreatePost()
    precacheImage('characters/Bambi_ChillingWithTheCorn')
    precacheImage('characters/Bambi_WaitWhatNow')
    precacheImage('characters/Dave_Splitathon')
    precacheImage('characters/Splitathon_Bambi')

    makeAnimatedLuaSprite('DaveBack', 'characters/Dave_Splitathon', -100, 140);
    setLuaSpriteScrollFactor('DaveBack', 0.95, 0.95)
    addAnimationByPrefix('DaveBack', 'Confused', 'Mad', 24, false);
    addAnimationByPrefix('DaveBack', 'Nice', 'Happy', 24, false);

    makeAnimatedLuaSprite('BambiBack1', 'characters/Bambi_WaitWhatNow', -200, 350);
    scaleObject('BambiBack1', 1.25, 1.25)
    setLuaSpriteScrollFactor('BambiBack1', 0.95, 0.95)
    addAnimationByPrefix('BambiBack1', 'yeah', 'what', 24, false);

    makeAnimatedLuaSprite('BambiBack2', 'characters/Bambi_ChillingWithTheCorn', -200, 350);
    scaleObject('BambiBack2', 1.25, 1.25)
    setLuaSpriteScrollFactor('BambiBack2', 0.95, 0.95)
    addAnimationByPrefix('BambiBack2', 'eat', 'cool', 24, false);
end

function onStepHit()
    if curStep == 4800 then
        FirstBambi = true;
    elseif curStep == 5824 then
        FirstBambi = false;
    elseif curStep == 6079 then
        FirstDaveSwitch = false;
    elseif curStep == 8127 then
        FirstBambi = true;
    elseif curStep == 8376 then
        FirstBambi = false;
    end
end



function onBeatHit()

    objectPlayAnimation('BambiBack1', 'yeah');
    objectPlayAnimation('BambiBack2', 'eat')

    if FirstBambi == true then
        objectPlayAnimation('DaveBack', 'Confused');
    else
        objectPlayAnimation('DaveBack', 'Nice');
    end
end

function onEvent(name, value1, value2)
    if name == 'Change Character' and value2 == 'bambi-splitathon' then
        addLuaSprite('DaveBack', false);
        removeLuaSprite('BambiBack1', false);
        removeLuaSprite('BambiBack2', false);
    elseif name == 'Change Character' and value2 == 'dave-splitathon' and FirstDaveSwitch == true then
        removeLuaSprite('DaveBack', false);
        addLuaSprite('BambiBack1', false);
    elseif name == 'Change Character' and value2 == 'dave-splitathon' and FirstDaveSwitch == false then
        removeLuaSprite('DaveBack', false);
        addLuaSprite('BambiBack2', false);
    end
end