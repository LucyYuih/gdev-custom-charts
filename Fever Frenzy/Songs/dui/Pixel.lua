function onCreatePost()
    runHaxeCode([[
        game.initLuaShader('Pixel2');
        shader0 = game.createRuntimeShader('Pixel2');
        game.camGame.setFilters([new ShaderFilter(shader0)]);
        shader0.setFloat('amount',114514191810);

    ]])

end



function onStepHit()
    if curStep > 1535 and curStep < 2048 then
        runHaxeCode([[


        shader0.setFloat('amount',1.3);

        ]])
    end
	if curStep >= 2048 then
        runHaxeCode([[


        shader0.setFloat('amount', 114514);

        ]])
    end
end


function lerp(a, b, t)
    return (1-t)*a + t*b
end

function boundTo(val, min, max)
    if val < min then
        return min
    elseif val > max then
        return max
    else
        return val
    end
end