function onCreate()
	local downScroll = getPropertyFromClass("ClientPrefs", "downScroll");

if songName == 'Ur-girl' or songName == 'Chicken-Sandwich' or songName == 'Funkin-god' then
	if not downScroll then
		makeLuaText("title_text", "", 1000, 140, 580);
		makeLuaText("description_text", "", 1000, 140, 610);
		setTextFont('title_text', 'pixel.ttf');
		setTextFont('description_text', 'pixel.ttf');
	else
		makeLuaText("description_text", "", 1000, 140, 45);
		makeLuaText("title_text", "", 1000, 140, 15);
		setTextFont('title_text', 'pixel.ttf');
		setTextFont('description_text', 'pixel.ttf');
	end
else
	if not downScroll then
		makeLuaText("title_text", "", 1000, 140, 580);
		makeLuaText("description_text", "", 1000, 140, 610);
		makeLuaText("subtitle", "", 1000, 140, 540);
	else
		makeLuaText("description_text", "", 1000, 140, 45);
		makeLuaText("title_text", "", 1000, 140, 15);
		makeLuaText("subtitle", "", 1000, 140, 540);
	end
end
 
	setProperty("title_text.alpha", 0);
	if songName == 'Ur-girl' or songName == 'Chicken-Sandwich' or songName == 'Funkin-god' then
	setTextSize("title_text", 18);
	addLuaText("title_text", true);
	else
	setTextSize("title_text", 32);
	setTextSize("subtitle", 30);
	addLuaText("title_text", true);
	end

	setProperty("description_text.alpha", 0);
	if songName == 'Ur-girl' or songName == 'Chicken-Sandwich' or songName == 'Funkin-god' then
	setTextSize("description_text", 12);
	addLuaText("description_text", true);
	else
	setTextSize("description_text", 20);
	addLuaText("description_text", true);
	end
end

function onCreatePost()
	setProperty("iconP1F.alpha", 0);
	setProperty("iconP2F.alpha", 0);
	setProperty("iconP1.alpha", 0);
	setProperty("iconP2.alpha", 0);
end

function onEvent(n, v1, v2)
	if n == "CreditsToPort" then
		setTextString("title_text", v1);
		setTextString("description_text", v2);
		setObjectOrder("title_text", getObjectOrder('healthBar') + 114514);
		setObjectOrder("description_text", getObjectOrder('healthBar') + 114514);
	end
	if n == "sub" then
		setTextString("subtitle", v1);
		setObjectOrder("subtitle", getObjectOrder('healthBar') + 114515);
	end
end

function onSongStart()
	doTweenAlpha("title_tween_in", "title_text", 1, 1.25, "expoInOut");
	doTweenAlpha("desc_tween_in", "description_text", 1, 1.25, "expoInOut");
end

function onBeatHit()
    if songName == 'Star-Baby' or songName == 'Peastep' or songName == 'Eros' or songName == 'Down-Horrendous' or songName == 'Last-Meow' or songName == 'Crucify' or songName == 'Mako' or songName == 'VIM' or songName == 'Honey' or songName == 'Bunnii' or songName == 'Throw-It-Back' or songName == 'Mild' or songName == 'Spice' or songName == 'Ur-girl' or songName == 'Chicken-Sandwich' or songName == 'Funkin-god' or songName == 'Preparation' or songName == 'Gears' or songName == 'Tranquility' or songName == 'Princess' or songName == 'Bloom' or songName == 'Crack' or songName == 'Hallow' or songName == 'Eclipse' or songName == 'SOUL' or songName == 'Prayer' or songName == 'Feel-The-Rage' or songName == 'Erm' or songName == 'Mechanical' or songName == 'Grando' or songName == 'DUI' or songName == 'Cosmic-Swing' or songName == 'Cell-From-Hell' or songName == 'W00F' or songName == 'Oldhallow' or songName == 'Oldportrait' or songName == 'Oldsoul' or songName == 'Void' or songName == 'Old-Hardships' or songName == 'Hardships' or songName == 'Milk-Tea' then
	if curBeat == 12 then
		doTweenAlpha("title_tween_out", "title_text", 0, 1.25, "expoInOut");
		doTweenAlpha("desc_tween_out", "description_text", 0, 1.25, "expoInOut");
	end
	end
	if songName == 'Bazinga' or songName == 'Retribution' or songName == 'Party-Crasher' or songName == 'C354R' or songName == 'Loaded' or songName == 'Farmed' then
	if curBeat == 44 then
		doTweenAlpha("title_tween_out", "title_text", 0, 1.25, "expoInOut");
		doTweenAlpha("desc_tween_out", "description_text", 0, 1.25, "expoInOut");
	end
	end
    if songName == 'Star-Baby' or songName == 'Peastep' or songName == 'Eros' or songName == 'Down-Horrendous' or songName == 'Last-Meow' or songName == 'Crucify' or songName == 'Mako' or songName == 'VIM' or songName == 'Honey' or songName == 'Bunnii' or songName == 'Throw-It-Back' or songName == 'Mild' or songName == 'Spice' or songName == 'Ur-girl' or songName == 'Chicken-Sandwich' or songName == 'Funkin-god' or songName == 'Preparation' or songName == 'Gears' or songName == 'Tranquility' or songName == 'Princess' or songName == 'Bloom' or songName == 'Crack' or songName == 'Hallow' or songName == 'Eclipse' or songName == 'SOUL' or songName == 'Prayer' or songName == 'Feel-The-Rage' or songName == 'Erm' or songName == 'Mechanical' or songName == "Grando" or songName == 'DUI' or songName == 'Cosmic-Swing' or songName == 'Cell-From-Hell' or songName == 'W00F' or songName == 'Oldhallow' or songName == 'Oldportrait' or songName == 'Oldsoul' or songName == 'Void' or songName == 'Old-Hardships' or songName == 'Hardships' or songName == 'Milk-Tea' then
	if curBeat == 14 then
		doTweenAlpha("iconP1_tween_in", "iconP1F", 1, 1.25, "fade");
		doTweenAlpha("iconP2_tween_in", "iconP2F", 1, 1.25, "fade");
        triggerEvent('credits', 'on', '')
	end
	end
	if songName == 'Bazinga' or songName == 'Retribution' or songName == 'Party-Crasher' or songName == 'C354R' or songName == 'Loaded' or songName == 'Farmed' then
	if curBeat == 46 then
		doTweenAlpha("iconP1_tween_in", "iconP1F", 1, 1.25, "fade");
		doTweenAlpha("iconP2_tween_in", "iconP2F", 1, 1.25, "fade");
        triggerEvent('credits', 'on', '')
	end
	end
        if songName == 'Dead-Mans-Melody' then
        if curBeat == 158 then
		doTweenAlpha("title_tween_out", "title_text", 0, 1.25, "expoInOut");
		doTweenAlpha("desc_tween_out", "description_text", 0, 1.25, "expoInOut");
	end
	end
if songName == 'Dead-Mans-Melody' then	
if curBeat == 160 then
		doTweenAlpha("iconP1_tween_in", "iconP1F", 1, 1.25, "fade");
		doTweenAlpha("iconP2_tween_in", "iconP2F", 1, 1.25, "fade");
        triggerEvent('credits', 'on', '')
	end
	end
	if songName == 'Bad-Nun' or songName == 'Down-Bad' then
        if curBeat == 78 then
		doTweenAlpha("title_tween_out", "title_text", 0, 1.25, "expoInOut");
		doTweenAlpha("desc_tween_out", "description_text", 0, 1.25, "expoInOut");
	end
	end
if songName == 'Bad-Nun' or songName == 'Down-Bad' then	
if curBeat == 80 then
		doTweenAlpha("iconP1_tween_in", "iconP1F", 1, 1.25, "fade");
		doTweenAlpha("iconP2_tween_in", "iconP2F", 1, 1.25, "fade");
        triggerEvent('credits', 'on', '')
	end
	end
	 if songName == 'Metamorphosis' then
        if curBeat == 45 then
		doTweenAlpha("title_tween_out", "title_text", 0, 1.25, "expoInOut");
		doTweenAlpha("desc_tween_out", "description_text", 0, 1.25, "expoInOut");
	end
	end
if songName == 'Metamorphosis' then	
if curBeat == 47 then
		doTweenAlpha("iconP1_tween_in", "iconP1F", 1, 1.25, "fade");
		doTweenAlpha("iconP2_tween_in", "iconP2F", 1, 1.25, "fade");
        triggerEvent('credits', 'on', '')
	end
	end
end
function onStepHit()
if songName == 'DUI' then
if curStep == 2078 or curStep == 2063 or curStep == 2095 or curStep == 2111 or curStep == 2204 or curStep == 2239 or curStep == 2267 or curStep == 2286 or curStep == 2309 then
doTweenAlpha("subtitle", "subtitle", 0, 0.85, "fade");
end
if curStep == 2083 or curStep == 2066 or curStep == 2098 or curStep == 2180 or curStep == 2212 or curStep == 2242 or curStep == 2270 or curStep == 2289 then
doTweenAlpha("subtitle", "subtitle", 1, 0.00000000001, "fade");
end
end
if songName == 'Bazinga' then
if curStep == 1510 then
doTweenAlpha("subtitle", "subtitle", 0, 0.85, "fade");
end
end
if songName == 'Old-Hardships' or songName == 'Hardships' then
if curStep == 641 then
doTweenAlpha("subtitle", "subtitle", 0, 0.85, "fade");
end
end
if songName == 'Party-Crasher' then
if curStep == 1041 or curStep == 1161 then
doTweenAlpha("subtitle", "subtitle", 0, 0.85, "fade");
end
end
end