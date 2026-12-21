function onEvent(eventName, value1, value2)
    if eventName == 'Summon Paiting' then
        summonPainting();
    end
end

function summonPainting()
	paintCounter = paintCounter + 1;
	local paint = 'paint'..tostring(paintCounter);

	makeAnimatedLuaSprite(paint, 'paintingShit', defaultBoyfriendX - 50, defaultBoyfriendY + 50);
	addAnimationByPrefix(paint, 'start', 'paintingShit', 30, false);
	playAnim(paint, 'start', true);
	addLuaSprite(paint, true);

	runHaxeCode([[
		game.modchartSprites.get(']]..paint..[[').animation.finishCallback = function(name:String) {
			game.remove(game.modchartSprites.get(']]..paint..[['));
		}
	]]);
end
