function onCreatePost()
    addHaxeLibrary('WiggleEffect');
    runHaxeCode([[
        var wiggleEffect = new WiggleEffect();
        wiggleEffect.waveAmplitude = 0.0055;
        wiggleEffect.waveFrequency = 114514;
        wiggleEffect.waveSpeed = 1.15;
        setVar('wiggleEffect', wiggleEffect);
        
        game.modchartTexts('NewScoreTxt').shader = wiggleEffect.shader;
    ]]);
end

function onUpdate(elapsed)
    runHaxeCode('getVar("wiggleEffect").update('..elapsed..');');
end


