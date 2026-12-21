local paintImage = 'paintingShit' -- change to where the image thing is located
local paintCounter = 0
local hallowCurSteps = { -- make a table to make it more optimized(better than make if or elseif) (the curSteps are predefined based on the chart already)
    [502] = function() summonPainting(); end, -- the number of [] are the curStep that the paint are summoned
    [758] = function() summonPainting(); end, -- the function need to be called between 6 and 10 steps before the Hallow Note Type
    [878] = function() summonPainting(); end, 
    [1014] = function() summonPainting(); end,
    [1078] = function() summonPainting(); end,
    [1138] = function() summonPainting(); end,
    [1270] = function() summonPainting(); end,
    [1534] = function() summonPainting(); end,
    [1590] = function() summonPainting(); end,
    [1778] = function() summonPainting(); end,
    [2070] = function() summonPainting(); end,
    [2262] = function() summonPainting(); end
};
local eclipseCurSteps = {
    [195] = function() summonPainting(); end,
    [225] = function() summonPainting(); end,
    [245] = function() summonPainting(); end,
    [327] = function() summonPainting(); end,
    [355] = function() summonPainting(); end,
    [373] = function() summonPainting(); end,
    [451] = function() summonPainting(); end,
    [459] = function() summonPainting(); end,
    [465] = function() summonPainting(); end,
    [477] = function() summonPainting(); end,
    [481] = function() summonPainting(); end,
    [498] = function() summonPainting(); end,
    [501] = function() summonPainting(); end,
    [577] = function() summonPainting(); end,
    [585] = function() summonPainting(); end,
    [593] = function() summonPainting(); end,
    [609] = function() summonPainting(); end,
    [617] = function() summonPainting(); end,
    [625] = function() summonPainting(); end,
    [629] = function() summonPainting(); end,
    [717] = function() summonPainting(); end,
    [729] = function() summonPainting(); end,
    [753] = function() summonPainting(); end,
    [757] = function() summonPainting(); end,
    [836] = function() summonPainting(); end,
    [502] = function() summonPainting(); end,
    [849] = function() summonPainting(); end,
    [852] = function() summonPainting(); end,
    [857] = function() summonPainting(); end,
    [873] = function() summonPainting(); end,
    [881] = function() summonPainting(); end,
    [885] = function() summonPainting(); end,
    [1219] = function() summonPainting(); end,
    [1221] = function() summonPainting(); end,
    [1231] = function() summonPainting(); end,
    [1237] = function() summonPainting(); end,
    [1255] = function() summonPainting(); end,
    [1265] = function() summonPainting(); end,
    [1266] = function() summonPainting(); end,
    [1267] = function() summonPainting(); end,
    [1268] = function() summonPainting(); end,
    [1311] = function() summonPainting(); end,
    [1321] = function() summonPainting(); end,
    [1329] = function() summonPainting(); end,
    [1330] = function() summonPainting(); end,
    [1372] = function() summonPainting(); end,
    [1383] = function() summonPainting(); end,
    [1387] = function() summonPainting(); end,
    [1388] = function() summonPainting(); end,
    [1391] = function() summonPainting(); end,
    [1473] = function() summonPainting(); end,
    [1485] = function() summonPainting(); end,
    [1495] = function() summonPainting(); end,
    [1497] = function() summonPainting(); end,
    [1503] = function() summonPainting(); end,
    [1507] = function() summonPainting(); end,
    [1511] = function() summonPainting(); end,
    [1515] = function() summonPainting(); end,
    [1519] = function() summonPainting(); end,
    [1527] = function() summonPainting(); end,
    [1603] = function() summonPainting(); end,
    [1611] = function() summonPainting(); end,
    [1617] = function() summonPainting(); end,
    [1629] = function() summonPainting(); end,
    [1653] = function() summonPainting(); end,
    [1729] = function() summonPainting(); end,
    [1737] = function() summonPainting(); end,
    [1745] = function() summonPainting(); end,
    [1761] = function() summonPainting(); end,
    [1769] = function() summonPainting(); end,
    [1781] = function() summonPainting(); end
};
local soulCurSteps = {
    [500] = function() summonPainting(); end,
    [526] = function() summonPainting(); end,
    [560] = function() summonPainting(); end,
    [624] = function() summonPainting(); end,
    [788] = function() summonPainting(); end,
    [820] = function() summonPainting(); end,
    [948] = function() summonPainting(); end,
    [1072] = function() summonPainting(); end,
    [1094] = function() summonPainting(); end,
    [1140] = function() summonPainting(); end,
    [1200] = function() summonPainting(); end,
    [1412] = function() summonPainting(); end,
    [1528] = function() summonPainting(); end,
    [1568] = function() summonPainting(); end,
    [1644] = function() summonPainting(); end,
    [1672] = function() summonPainting(); end,
    [1732] = function() summonPainting(); end,
    [1900] = function() summonPainting(); end,
    [1928] = function() summonPainting(); end,
    [2222] = function() summonPainting(); end,
    [2258] = function() summonPainting(); end,
    [2478] = function() summonPainting(); end,
    [2516] = function() summonPainting(); end,
    [2540] = function() summonPainting(); end,
    [2564] = function() summonPainting(); end,
    [2612] = function() summonPainting(); end,
    [2830] = function() summonPainting(); end,
    [2872] = function() summonPainting(); end,
    [3128] = function() summonPainting(); end,
    [3372] = function() summonPainting(); end,
    [3390] = function() summonPainting(); end,
    [3474] = function() summonPainting(); end,
    [3602] = function() summonPainting(); end,
    [3640] = function() summonPainting(); end
};
local oldhallowCurSteps = {
    [49] = function() summonPainting(); end,
    [82] = function() summonPainting(); end,
    [94] = function() summonPainting(); end,
    [118] = function() summonPainting(); end,
    [180] = function() summonPainting(); end,
    [196] = function() summonPainting(); end,
    [208] = function() summonPainting(); end,
    [230] = function() summonPainting(); end,
    [243] = function() summonPainting(); end,
    [263] = function() summonPainting(); end,
    [323] = function() summonPainting(); end,
    [350] = function() summonPainting(); end,
    [369] = function() summonPainting(); end,
    [564] = function() summonPainting(); end,
    [580] = function() summonPainting(); end,
    [595] = function() summonPainting(); end,
    [627] = function() summonPainting(); end,
    [655] = function() summonPainting(); end,
    [692] = function() summonPainting(); end,
    [711] = function() summonPainting(); end,
    [726] = function() summonPainting(); end,
    [742] = function() summonPainting(); end,
    [759] = function() summonPainting(); end,
    [886] = function() summonPainting(); end,
    [960] = function() summonPainting(); end,
    [983] = function() summonPainting(); end,
    [1015] = function() summonPainting(); end,
    [1044] = function() summonPainting(); end,
    [1077] = function() summonPainting(); end,
    [1096] = function() summonPainting(); end,
    [1140] = function() summonPainting(); end,
    [1163] = function() summonPainting(); end
};
local oldportraitCurSteps = {
    [0.1] = function() summonPainting(); end,
    [10] = function() summonPainting(); end,
    [36] = function() summonPainting(); end,
    [45] = function() summonPainting(); end,
    [53] = function() summonPainting(); end,
    [85] = function() summonPainting(); end,
    [93] = function() summonPainting(); end,
    [100] = function() summonPainting(); end,
    [118] = function() summonPainting(); end,
    [137] = function() summonPainting(); end,
    [154] = function() summonPainting(); end,
    [170] = function() summonPainting(); end,
    [194] = function() summonPainting(); end,
    [210] = function() summonPainting(); end,
    [226] = function() summonPainting(); end,
    [248] = function() summonPainting(); end,
    [265] = function() summonPainting(); end,
    [281] = function() summonPainting(); end,
    [297] = function() summonPainting(); end,
    [322] = function() summonPainting(); end,
    [337] = function() summonPainting(); end,
    [354] = function() summonPainting(); end,
    [376] = function() summonPainting(); end,
    [634] = function() summonPainting(); end,
    [650] = function() summonPainting(); end,
    [666] = function() summonPainting(); end,
    [682] = function() summonPainting(); end,
    [709] = function() summonPainting(); end,
    [733] = function() summonPainting(); end,
    [755] = function() summonPainting(); end,
    [762] = function() summonPainting(); end,
    [776] = function() summonPainting(); end,
    [794] = function() summonPainting(); end,
	[810] = function() summonPainting(); end,
	[834] = function() summonPainting(); end,
	[848] = function() summonPainting(); end,
	[866] = function() summonPainting(); end,
	[881] = function() summonPainting(); end,
	[916] = function() summonPainting(); end,
	[958] = function() summonPainting(); end,
	[973] = function() summonPainting(); end,
	[984] = function() summonPainting(); end,
	[1010] = function() summonPainting(); end,
	[1080] = function() summonPainting(); end,
	[1094] = function() summonPainting(); end,
	[1106] = function() summonPainting(); end,
	[1113] = function() summonPainting(); end,
	[1127] = function() summonPainting(); end,
	[1144] = function() summonPainting(); end,
	[1158] = function() summonPainting(); end,
	[1208] = function() summonPainting(); end,
	[1229] = function() summonPainting(); end,
	[1238] = function() summonPainting(); end,
	[1249] = function() summonPainting(); end,
	[1262] = function() summonPainting(); end,
	[1272] = function() summonPainting(); end,
	[1282] = function() summonPainting(); end,
	[1305] = function() summonPainting(); end,
	[1330] = function() summonPainting(); end,
	[1349] = function() summonPainting(); end,
	[1366] = function() summonPainting(); end,
	[1382] = function() summonPainting(); end,
	[1398] = function() summonPainting(); end,
	[1430] = function() summonPainting(); end,
	[1446] = function() summonPainting(); end,
	[1478] = function() summonPainting(); end,
	[1493] = function() summonPainting(); end,
	[1510] = function() summonPainting(); end,
	[1526] = function() summonPainting(); end,
	[1529] = function() summonPainting(); end,
	[1545] = function() summonPainting(); end,
	[1561] = function() summonPainting(); end,
	[1577] = function() summonPainting(); end,
	[1593] = function() summonPainting(); end,
	[1609] = function() summonPainting(); end,
	[1625] = function() summonPainting(); end,
	[1656] = function() summonPainting(); end,
	[1673] = function() summonPainting(); end,
	[1689] = function() summonPainting(); end,
	[1705] = function() summonPainting(); end,
	[1735] = function() summonPainting(); end,
	[1748] = function() summonPainting(); end,
	[1761] = function() summonPainting(); end,
	[1780] = function() summonPainting(); end,
	[1814] = function() summonPainting(); end,
	[1816] = function() summonPainting(); end,
	[1880] = function() summonPainting(); end,
	[1942] = function() summonPainting(); end
};
local oldsoulCurSteps = {
    [10] = function() summonPainting(); end,
    [10] = function() summonPainting(); end,
    [49] = function() summonPainting(); end,
    [42] = function() summonPainting(); end,
    [98] = function() summonPainting(); end,
    [114] = function() summonPainting(); end,
    [138] = function() summonPainting(); end,
    [154] = function() summonPainting(); end,
    [170] = function() summonPainting(); end,
    [186] = function() summonPainting(); end,
    [198] = function() summonPainting(); end,
    [210] = function() summonPainting(); end,
    [218] = function() summonPainting(); end,
    [226] = function() summonPainting(); end,
    [234] = function() summonPainting(); end,
    [242] = function() summonPainting(); end,
    [310] = function() summonPainting(); end,
    [322] = function() summonPainting(); end,
    [346] = function() summonPainting(); end,
    [374] = function() summonPainting(); end,
    [506] = function() summonPainting(); end,
    [522] = function() summonPainting(); end,
    [538] = function() summonPainting(); end,
    [554] = function() summonPainting(); end,
    [570] = function() summonPainting(); end,
    [586] = function() summonPainting(); end,
    [630] = function() summonPainting(); end,
    [650] = function() summonPainting(); end,
    [686] = function() summonPainting(); end,
    [741] = function() summonPainting(); end,
    [890] = function() summonPainting(); end,
    [906] = function() summonPainting(); end,
    [929] = function() summonPainting(); end,
	[946] = function() summonPainting(); end,
	[977] = function() summonPainting(); end,
	[982] = function() summonPainting(); end,
	[997] = function() summonPainting(); end,
	[1010] = function() summonPainting(); end,
	[1034] = function() summonPainting(); end,
	[1050] = function() summonPainting(); end,
	[1066] = function() summonPainting(); end,
	[1082] = function() summonPainting(); end,
	[1098] = function() summonPainting(); end,
	[1114] = function() summonPainting(); end,
	[1130] = function() summonPainting(); end,
	[1151] = function() summonPainting(); end,
	[1170] = function() summonPainting(); end,
	[1186] = function() summonPainting(); end,
	[1206] = function() summonPainting(); end,
	[1274] = function() summonPainting(); end,
	[1290] = function() summonPainting(); end,
	[1306] = function() summonPainting(); end,
	[1322] = function() summonPainting(); end,
	[1338] = function() summonPainting(); end,
	[1362] = function() summonPainting(); end,
	[1380] = function() summonPainting(); end,
	[1397] = function() summonPainting(); end,
	[1462] = function() summonPainting(); end,
	[1472] = function() summonPainting(); end,
	[1493] = function() summonPainting(); end,
	[1510] = function() summonPainting(); end,
	[1528] = function() summonPainting(); end,
	[1562] = function() summonPainting(); end,
	[1578] = function() summonPainting(); end,
	[1599] = function() summonPainting(); end,
	[1622] = function() summonPainting(); end,
	[1649] = function() summonPainting(); end,
	[1670] = function() summonPainting(); end,
	[1686] = function() summonPainting(); end,
	[1702] = function() summonPainting(); end,
	[1718] = function() summonPainting(); end,
	[1732] = function() summonPainting(); end,
	[1750] = function() summonPainting(); end,
	[1765] = function() summonPainting(); end,
	[1782] = function() summonPainting(); end,
	[1798] = function() summonPainting(); end,
	[1814] = function() summonPainting(); end,
	[1830] = function() summonPainting(); end,
	[1846] = function() summonPainting(); end,
	[1862] = function() summonPainting(); end,
	[1878] = function() summonPainting(); end,
	[1894] = function() summonPainting(); end,
	[1910] = function() summonPainting(); end,
	[1940] = function() summonPainting(); end,
	[1954] = function() summonPainting(); end,
	[1968] = function() summonPainting(); end,
	[1990] = function() summonPainting(); end,
	[2022] = function() summonPainting(); end,
	[2033] = function() summonPainting(); end
};

function onStepHit()
    local hallowCurStep = hallowCurSteps[curStep];
    local eclipseCurStep = eclipseCurSteps[curStep];
    local soulCurStep = soulCurSteps[curStep];
	local oldhallowCurStep = oldhallowCurSteps[curStep];
	local oldportraitCurStep = oldportraitCurSteps[curStep];
	local oldsoulCurStep = oldsoulCurSteps[curStep];

    if songName:lower() == 'hallow' then
        if hallowCurStep then
            hallowCurStep();
        end
    end

    if songName:lower() == 'eclipse' then
        if eclipseCurStep then
            eclipseCurStep();
        end
    end

    if songName:lower() == 'soul' then
        if soulCurStep then
            soulCurStep();
        end
    end
	
	if songName:lower() == 'oldhallow' then
        if oldhallowCurStep then
            oldhallowCurStep();
        end
    end
	
	if songName:lower() == 'oldportrait' then
        if oldportraitCurStep then
            oldportraitCurStep();
        end
    end
	
	if songName:lower() == 'oldsoul' then
        if oldsoulCurStep then
            oldsoulCurStep();
        end
    end
end

function summonPainting()
	paintCounter = paintCounter + 1;
	local paint = 'paint'..tostring(paintCounter);

	makeAnimatedLuaSprite(paint, paintImage, defaultBoyfriendX - 50, defaultBoyfriendY + 50);
	addAnimationByPrefix(paint, 'start', 'paintingShit', 30, false);
	playAnim(paint, 'start', true);
	addLuaSprite(paint, true);

	runHaxeCode([[
		game.modchartSprites.get(']]..paint..[[').animation.finishCallback = function(name:String) {
			game.remove(game.modchartSprites.get(']]..paint..[['));
		}
	]]);
end