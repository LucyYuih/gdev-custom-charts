weekList = {
	tutorial = {'blank','Milk Tea'},
	week1 = {'blank', 'Peastep', 'Eros', 'Down Horrendous'},
	week2 = {'blank','Star Baby', 'Last Meow', 'Bazinga', 'Crucify'},
	week2_5 = {'blank','Prayer', 'Bad Nun'},
	week3 = {'blank','Mako', 'Vim', 'Retribution'},
	week4 = {'blank','Honey', 'Bunnii', 'Throw It Back'},
	week5 = {'blank','Mild', 'Spice', 'Party Crasher'},
	week6 = {'blank','Ur Girl', 'Chicken Sandwich', 'Funkin God'},
	week7 = {'blank','Preparation', 'C354r', 'Loaded', 'Gears'},
	week8 = {'blank','Tranquility', 'Princess', 'Crack', 'blankforbloom', 'Bloom'},
	weekBone = {'blank','Dui', 'Cosmic Swing', 'Cell from Hell', 'W00F'},
	weekIDK = {'blank','Hallow', 'Eclipse', 'Soul', 'Dead Mans Melody'},
	costumesWeek = {'blank', 'Costumes'},
	minusWeek = {'blank','Fell the Rage', 'Grando'},
	minusWeek2_5 = 'Fell the Rage',
	minusWeek7 = 'Grando'
}
local substateSprites = {
	mainMenu = {},
	storySelecting ={},
	storyC = {},
	storyF = {},
	option = {}
}

local musicVolume = 1

local choosingStory = false
local choosingCredits = false
local choosingFreeplay = false
local choosingExtra = false
local choosingOptions = false
local choosingCostumes = false
local choosingBoombox = false
local canChoose = false

local inMainMenu = true
local inStorySelecting = false
local inStorymodeC = false
local inStorymodeF = false
local inFreeplay = false
local inFChoose = false
local inFSChoose = false
local inFDChoose = false
local inOptions = false
local inExtra = false
local inCredits = false
local inBoombox = false

local SMCIW0 = false
local SMCIW1 = false
local SMCIW2 = false
local SMCIW25 = false
local SMCIW3 = false
local SMCIW4 = false
local SMCIW5 = false
local SMCIW6 = false
local SMCIW7 = false
local SMCIW8 = false
local SMCIWB = false
local SMCIWDK = false
local inDifficultChoo = false

local chooseMenu = 1

local songListF = {'Preparation', 'C354r', 'Loaded', 'Gears', 'Tranquility', 'Princess', 'Crack', 'Bloom', 'Hallow', 'Eclipse', 'Soul', 'Dead Mans Melody', 'Fell the Rage', 'Grando', 'Dul', 'Cosmic Swing', 'Cell from Hell', 'W00F', 'Hardships', 'Erm', 'Mechanical', 'Oldhallow', 'OldPortrait', 'OldSoul'}
local iconListF = {'tea', 'wtf', 'wtf', 'robot_', 'scarlet', 'scarlet', 'scarlet', 'scarlet_', 'ghost', 'ghost', 'ghost', 'blueG', 'wtf', 'taki', 'dog', 'dog', 'dog', 'dog', 'ex-6', 'week5-1', 'scarlet', 'ghost', 'ghost', 'ghost'}

local songListC = {'Milk Tea', 'Peastep', 'Eros', 'Down Horrendous', 'Star Baby', 'Last Meow', 'Bazinga', 'Crucify', 'Prayer', 'Bad Nun','Mako', 'Vim', 'Retribution','Honey', 'Bunnii', 'Throw It Back','Mild', 'Spice', 'Party Crasher', 'Ur Girl', 'Chicken Sandwich', 'Funkin God', 'Metamorphosis', 'Void', 'Down Bad', 'Farmed', 'Space Demons', 'Old Hardships'}
local iconListC = {'tea', 'week1-1', 'week1-1', 'week1-2', 'week2-1', 'week2-2', 'taki', 'taki', 'taki', 'taki', 'watermelon', 'watermelon', 'watermelonCrazy', 'week4', 'week4', 'week4', 'week5-1', 'week5-1', 'week5-2', 'week6-1', 'week6-1', 'week6-2', 'week1-1', 'week1-1', 'week1-1', 'watermelonCrazy', 'ex-5', 'ex-6'}

local difficultFList = {'Easy', 'Normal', 'Hard'}
local difficultFListNH = {'Easy', 'Normal'}
local difficultFListNE = {'Normal', 'Hard'}
local listType = 'idk'
local chooseFDifficult = 1

local songList = {}
local haveAndroidPad = false

local creditsList = {'Pillowslenty0013',
'TG',
'Henry.XML',
'Tih',
'DotZz',
'Klyde Animz', 
'swarthy_black',
'biddle',
'birdbonanza',
'blluu',
'cesarfever',
'circle',
'della',
'emg',
'flippy',
'foodieti',
'hunnibunnii',
'fplester',
'zarrene',
'winkel',
'wee',
'vortmite',
'vai',
'tokotakki',
'tea',
'shino',
'roll',
'rifxii',
'recd',
'pierogii',
'peakek',
'pancho', 
'megafreedom',
'mako',
'kip',
'isophoro',
'hyphaeshade'
}

local creditsDes = {'The leader, Main Stage Maker, Modchart Maker,main hard difficulty charter', 
'Make the Mainmenu, some stages, lua files',
'fix bugs, Make Frenzy part songs Modchart, shaders maker',
'On port weekBone, week7,week???-4',
'fixed Camera event in week6',
'Give a little help on port',
'minus songs,pixel shaders marker',
'biddle',
'birdbonanza',
'blluu',
'cesarfever',
'circle',
'della',
'emg',
'flippy',
'foodieti',
'hunnibunnii',
'fplester',
'zarrene',
'winkel',
'wee',
'vortmite',
'vai',
'tokotakki',
'tea',
'shino',
'roll',
'rifxii',
'recd',
'pierogii',
'peakek',
'pancho', 
'megafreedom',
'mako',
'kip',
'isophoro',
'hyphaeshade'
}
local creditChoose = 1

function onCreatePost()
	setProperty('camGame.visible', false)
	setProperty('camHUD.visible', false)
	--setProperty('camOther.visible', false)
	addMenuSprite('Mainmenu')
	
	makeAnimatedLuaSprite('newMouse', 'newMain/cursor', idk, idk);
	scaleObject('newMouse', 0.9, 0.9);
	setObjectCamera('newMouse', 'other')
	addLuaSprite('newMouse', true);
	addAnimationByPrefix('newMouse', 'normal', 'cursor nonselect', 24, true);
	addAnimationByPrefix('newMouse', 'choose', 'cursor qnonselect', 24, true);
	
	setDataFromSave('FeverStoryMode', 'InStoryMode', false)
	
	aPad = (getMouseX('other') > 1148 and getMouseX('other') < 2750) and (getMouseY('other') > 580 and getMouseY('other') < 707)
	leftPad = (getMouseY('camHUD') > 593 and getMouseY('camHUD') < 720) and (getMouseX('camHUD') > 0 and getMouseX('camHUD') < 132) 
	rightPad = (getMouseY('camHUD') > 593 and getMouseY('camHUD') < 720) and (getMouseX('camHUD') > 132 and getMouseX('camHUD') < 264)
end
	
function onUpdate()
	if (getMouseY('camHUD') > 0 and getMouseY('camHUD') < 75) and (getMouseX('camHUD') > 0 and getMouseX('camHUD') < 75) and mouseClicked('left') then--按左上角退出
		endSong()
	end
	
	if (getMouseY('camHUD') > 0 and getMouseY('camHUD') < 75) and (getMouseX('camHUD') > 1205 and getMouseX('camHUD') < 1280) and mouseClicked('left') then--右上角重开
		restartSong()
	end

	if haveAndroidPad == true then
		if (getMouseY('camHUD') > 461 and getMouseY('camHUD') < 593) and (getMouseX('camHUD') > 0 and getMouseX('camHUD') < 132) and mousePressed('left') then
			objectPlayAnimation('upPad', 'upP', true)
		else
			objectPlayAnimation('upPad', 'up', true)
		end
		
		if (getMouseY('camHUD') > 593 and getMouseY('camHUD') < 720) and (getMouseX('camHUD') > 0 and getMouseX('camHUD') < 132) and mousePressed('left') then
			objectPlayAnimation('leftPad', 'leftP', true)
			objectPlayAnimation('downPad', 'downP', true)
		else
			objectPlayAnimation('leftPad', 'left', true)
			objectPlayAnimation('downPad', 'down', true)
		end
	
		if (getMouseX('other') > 1148 and getMouseX('other') < 2750) and (getMouseY('other') > 580 and getMouseY('other') < 707) and mousePressed('left') then
			objectPlayAnimation('aPad', 'aP', true)
		else
			objectPlayAnimation('aPad', 'a', true)
		end
	
		if (getMouseY('camHUD') > 593 and getMouseY('camHUD') < 720) and (getMouseX('camHUD') > 132 and getMouseX('camHUD') < 264) and mousePressed('left') then
			objectPlayAnimation('rightPad', 'rightP', true)
		else
			objectPlayAnimation('rightPad', 'right', true)
		end
		
		if getPropertyFromClass('flixel.FlxG', 'keys.justPressed.ESCAPE') or (getMouseX('camHUD') > 1024 and getMouseX('camHUD') < 1024+130) and (getMouseY('camHUD') > 580 and getMouseY('camHUD') < 580+127) and mousePressed('left') then
			objectPlayAnimation('bPad', 'bP', true)
			blackTween('Mainmenu')
		else
			objectPlayAnimation('bPad', 'b', true)
		end
		
		setProperty('newMouse.visible', false)
	else
		setProperty('newMouse.visible', true)
	end
	
	setProperty('newMouse.x', getMouseX('other'))
	setProperty('newMouse.y', getMouseY('other'))
	--debugPrint(difficultName)
	--debugPrint(getPropertyFromClass('CoolUtil', 'difficulties'))
	--debugPrint(setPropertyFromClass('PlayState', 'storyPlaylist'))
	--debugPrint(getMouseX('other'), ' ', getMouseY('other'))
	if inMainMenu then
	if canChoose then
		if getMouseX('other') > 350 and getMouseX('other') < 711 and getMouseY('other') > 30 and getMouseY('other') < 486 then
			if mouseClicked('left') then
				blackTween('selecting')
			end
			if not choosingStory then 
				objectPlayAnimation('newMain/trainmenu', 'selected', true)
				setProperty('newMain/trainmenu.offset.y', -64);
				choosingStory = true
			end
		else
			objectPlayAnimation('newMain/trainmenu', 'notselected', true)
			choosingStory = false
			setProperty('newMain/trainmenu.offset.y', -107.5);
		end
		
		if getMouseX('other') > 0 and getMouseX('other') < 350 and getMouseY('other') > 150 and getMouseY('other') < 720 then
			if mouseClicked('left') then
				blackTween('credits')
			end
			if not choosingCredits then 
				objectPlayAnimation('newMain/credits', 'selected', true)
				setProperty('newMain/credits.offset.x', 0);
				setProperty('newMain/credits.offset.y', 0);
				setProperty('newMain/creditstext.visible', true)
				objectPlayAnimation('newMain/creditstext', 'selected', true)
				choosingCredits = true
			end
		else
			objectPlayAnimation('newMain/credits', 'notselected', true)
			setProperty('newMain/credits.offset.x', -216.5);
			setProperty('newMain/credits.offset.y', -171.5);
			setProperty('newMain/creditstext.visible', false)
			choosingCredits = false
		end
		
		if getMouseX('other') > 815 and getMouseX('other') < 975 and getMouseY('other') > 450 and getMouseY('other') < 600 then
			if not choosingBoombox then 
				objectPlayAnimation('newMain/boombox', 'selected', true)
				setProperty('newMain/boomboxtext.visible', true)
				objectPlayAnimation('newMain/boomboxtext', 'selected', true)
				choosingBoombox = true
			end
		else
			objectPlayAnimation('newMain/boombox', 'notselected', true)
			choosingBoombox = false
			setProperty('newMain/boomboxtext.visible', false)
		end
		
		if getMouseX('other') > 520 and getMouseX('other') < 710 and getMouseY('other') > 575 and getMouseY('other') < 720 then
			if mouseClicked('left') then
				playStoryMode('costumesWeek', 0, 0.001)
			end
			if not choosingCostumes then 
				objectPlayAnimation('newMain/costumes', 'selected', true)
				setProperty('newMain/costumes.offset.x', 73);
				setProperty('newMain/costumes.offset.y', 100);
				choosingCostumes = true
			end
		else
			objectPlayAnimation('newMain/costumes', 'notselected', true)
			setProperty('newMain/costumes.offset.x', 0);
			setProperty('newMain/costumes.offset.y', 0);
			choosingCostumes = false
		end
		
		if getMouseX('other') > 990 and getMouseX('other') < 1280 and getMouseY('other') > 150 and getMouseY('other') < 350 then
			if mouseClicked('left') then
				blackTween('freeplay')
			end
			if not choosingFreeplay then 
				objectPlayAnimation('newMain/freeplay', 'selected', true)
				setProperty('newMain/freeplay.offset.x', 255);
				setProperty('newMain/freeplay.offset.y', 170);
				choosingFreeplay = true
			end
		else
			objectPlayAnimation('newMain/freeplay', 'notselected', true)
			setProperty('newMain/freeplay.offset.x', 0);
			setProperty('newMain/freeplay.offset.y', 0);
			choosingFreeplay = false
		end
		
		if getMouseX('other') > 925 and getMouseX('other') < 1280 and getMouseY('other') > 600 and getMouseY('other') < 720 then
			if mouseClicked('left') then
				blackTween('options')
			end
			if not choosingOptions then
				objectPlayAnimation('newMain/options', 'selected', true)
				setProperty('newMain/options.offset.x', 0);
				setProperty('newMain/options.offset.y', 30);
				choosingOptions = true
			end
		else
			objectPlayAnimation('newMain/options', 'notselected', true)
			setProperty('newMain/options.offset.x', 0);
			setProperty('newMain/options.offset.y', 0);
			choosingOptions = false
		end
		
		if getMouseX('other') > 800 and getMouseX('other') < 990 and getMouseY('other') > 250 and getMouseY('other') < 360 then
			if mouseClicked('left') then
				blackTween('extra')
			end
			if not choosingExtra then
				objectPlayAnimation('newMain/extra', 'selected', true)
				setProperty('newMain/extratext.visible', true)
				setProperty('newMain/extra.offset.x', 258);
				setProperty('newMain/extra.offset.y', 259);
				objectPlayAnimation('newMain/extratext', 'selected', true)
				choosingExtra = true
			end
		else
			objectPlayAnimation('newMain/extra', 'notselected', true)
			choosingExtra = false
			setProperty('newMain/extra.offset.x', 0);
			setProperty('newMain/extra.offset.y', 0);
			setProperty('newMain/extratext.visible', false)
		end
	end
	end
	
	if inStorySelecting then
		if getMouseX('other') > 100 and getMouseX('other') < 600 and getMouseY('other') > 100 and getMouseY('other') < 620 then
			objectPlayAnimation('story/selecting/fbrochure', 'selected', true)
			setProperty('story/selecting/fscroll.visible', true)
			setProperty('story/selecting/cscroll.visible', false)
			if mouseClicked('left') then
				blackTween('storymodeF')
			end
		else
			objectPlayAnimation('story/selecting/fbrochure', 'nselected', true)
		end
		if getMouseX('other') > 680 and getMouseX('other') < 1180 and getMouseY('other') > 100 and getMouseY('other') < 620 then
			objectPlayAnimation('story/selecting/cbrochure', 'selected', true)
			setProperty('story/selecting/fscroll.visible', false)
			setProperty('story/selecting/cscroll.visible', true)
			if mouseClicked('left') then
				blackTween('storymodeC')
			end
		else
			objectPlayAnimation('story/selecting/cbrochure', 'nselected', true)
		end
	end
	
	if inStorymodeC then
		if getMouseX('other') > 570 and getMouseX('other') < 660 and getMouseY('other') > 170 and getMouseY('other') < 284 then
			if mouseClicked('left') then
				openWeekState('week1', 'peastep', 'normal')
				playWeek = "week1"
			end
			if not SMCIW1 then 
				objectPlayAnimation('story/buildings/week1', 'selected', true)
				setProperty('story/buildings/week1.offset.x', 31);
				setProperty('story/buildings/week1.offset.y', 38);
				playSound('menu/general-interact', 1)
				SMCIW1 = true
			end
		else
			objectPlayAnimation('story/buildings/week1', 'notselected', true)
			setProperty('story/buildings/week1.offset.x', -70);
			setProperty('story/buildings/week1.offset.y', -60);
			SMCIW1 = false
		end
		
		if getMouseX('other') > 550 and getMouseX('other') < 620 and getMouseY('other') > 100 and getMouseY('other') < 160 then
			if mouseClicked('left') then
				openWeekState('tutorial', 'tea', 'normal')
				playWeek = "tutorial"
			end
			if not SMCIW0 then 
				objectPlayAnimation('story/buildings/tutorial', 'selected', true)
				setProperty('story/buildings/tutorial.offset.x', 212);
				setProperty('story/buildings/tutorial.offset.y', 98);
				playSound('menu/general-interact', 1)
				SMCIW0 = true
			end
		else
			objectPlayAnimation('story/buildings/tutorial', 'notselected', true)
			setProperty('story/buildings/tutorial.offset.x', 75);
			setProperty('story/buildings/tutorial.offset.y', 25);
			SMCIW0 = false
		end
		
		if getMouseX('other') > 300 and getMouseX('other') < 500 and getMouseY('other') > 300 and getMouseY('other') < 500 then
			if mouseClicked('left') then
				openWeekState('week2', 'takiandwee', 'normal')
				playWeek = "week2"
			end
			if not SMCIW2 then 
				objectPlayAnimation('story/buildings/week2', 'selected', true)
				setProperty('story/buildings/week2.offset.x', 52);
				setProperty('story/buildings/week2.offset.y', 56);
				playSound('menu/general-interact', 1)
				SMCIW2 = true
			end
		else
			objectPlayAnimation('story/buildings/week2', 'notselected', true)
			setProperty('story/buildings/week2.offset.x', 20);
			setProperty('story/buildings/week2.offset.y', 10);
			SMCIW2 = false
		end
		
		if getMouseX('other') > 20 and getMouseX('other') < 200 and getMouseY('other') > 120 and getMouseY('other') < 350 then
			if mouseClicked('left') then
				openWeekState('week2.5', 'taki', 'old')
				playWeek = "week2_5"
			end
			if not SMCIW25 then 
				objectPlayAnimation('story/buildings/week2_5', 'selected', true)
				setProperty('story/buildings/week2_5.offset.x', 45);
				setProperty('story/buildings/week2_5.offset.y', 60);
				playSound('menu/general-interact', 1)
				SMCIW25 = true
			end
		else
			objectPlayAnimation('story/buildings/week2_5', 'notselected', true)
			setProperty('story/buildings/week2_5.offset.x', 38);
			setProperty('story/buildings/week2_5.offset.y', 60);
			SMCIW25 = false
		end
		
		if getMouseX('other') > 300 and getMouseX('other') < 500 and getMouseY('other') > 520 and getMouseY('other') < 720 then
			if mouseClicked('left') then
				openWeekState('week3', 'mako', 'normal')
				playWeek = "week3"
			end
			if not SMCIW3 then 
				objectPlayAnimation('story/buildings/week3', 'selected', true)
				setProperty('story/buildings/week3.offset.x', 60);
				setProperty('story/buildings/week3.offset.y', 55);
				playSound('menu/general-interact', 1)
				SMCIW3 = true
			end
		else
			objectPlayAnimation('story/buildings/week3', 'notselected', true)
			setProperty('story/buildings/week3.offset.x', 60);
			setProperty('story/buildings/week3.offset.y', 0);
			SMCIW3 = false
		end
		
		if getMouseX('other') > 650 and getMouseX('other') < 900 and getMouseY('other') > 500 and getMouseY('other') < 610 then
			if mouseClicked('left') then
				openWeekState('week4', 'hunni', 'normal')
				playWeek = "week4"
			end
			if not SMCIW4 then 
				objectPlayAnimation('story/buildings/week4', 'selected', true)
				setProperty('story/buildings/week4.offset.x', 50);
				setProperty('story/buildings/week4.offset.y', 38);
				playSound('menu/general-interact', 1)
				SMCIW4 = true
			end
		else
			objectPlayAnimation('story/buildings/week4', 'notselected', true)
			setProperty('story/buildings/week4.offset.x', 28);
			setProperty('story/buildings/week4.offset.y', -28);
			SMCIW4 = false
		end
		
		if getMouseX('other') > 960 and getMouseX('other') < 1160 and getMouseY('other') > 320 and getMouseY('other') < 520 then
			if mouseClicked('left') then
				openWeekState('week5', 'pepper', 'normal')
				playWeek = "week5"
			end
			if not SMCIW5 then
				objectPlayAnimation('story/buildings/week5', 'selected', true)
				setProperty('story/buildings/week5.offset.x', 30);
				setProperty('story/buildings/week5.offset.y', 38);
				playSound('menu/general-interact', 1)
				SMCIW5 = true
			end
		else
			objectPlayAnimation('story/buildings/week5', 'notselected', true)
			setProperty('story/buildings/week5.offset.x', -11);
			setProperty('story/buildings/week5.offset.y', -23);
			SMCIW5 = false
		end
		
		if getMouseX('other') > 840 and getMouseX('other') < 1000 and getMouseY('other') > 120 and getMouseY('other') < 300 then
			if mouseClicked('left') then
				openWeekState('week6', 'mega', 'normal')
				playWeek = "week6"
			end
			if not SMCIW6 then 
				objectPlayAnimation('story/buildings/week6', 'selected', true)
				setProperty('story/buildings/week6.offset.x', 30);
				setProperty('story/buildings/week6.offset.y', 38);
				playSound('menu/general-interact', 1)
				SMCIW6 = true
			end
		else
			objectPlayAnimation('story/buildings/week6', 'notselected', true)
			setProperty('story/buildings/week6.offset.x', -34)
			setProperty('story/buildings/week6.offset.y', -26);
			SMCIW6 = false
		end
	end
	
	if inStorymodeF then
		if getMouseX('other') > 540 and getMouseX('other') < 700 and getMouseY('other') > 0 and getMouseY('other') < 500 then
			if mouseClicked('left') then
				openWeekState('week7', 'robo', 'extra')
				playWeek = "week7"
			end
			if not SMCIW7 then 
				objectPlayAnimation('story/buildings/week7', 'selected', true)
				setProperty('story/buildings/week7.offset.x', 30);
				setProperty('story/buildings/week7.offset.y', 95);
				playSound('menu/general-interact', 1)
				SMCIW7 = true
			end
		else
			objectPlayAnimation('story/buildings/week7', 'notselected', true)
			setProperty('story/buildings/week7.offset.x', -108)
			setProperty('story/buildings/week7.offset.y', 95);
			SMCIW7 = false
		end
		
		if getMouseX('other') > 760 and getMouseX('other') < 1280 and getMouseY('other') > 280 and getMouseY('other') < 566 then
			if mouseClicked('left') then
				openWeekState('week8', 'scarlet', 'normal')
				playWeek = "week8"
			end
			if not SMCIW8 then 
				objectPlayAnimation('story/buildings/week8', 'selected', true)
				setProperty('story/buildings/week8.offset.x', 75);
				setProperty('story/buildings/week8.offset.y', 71);
				playSound('menu/general-interact', 1)
				SMCIW8 = true
			end
		else
			objectPlayAnimation('story/buildings/week8', 'notselected', true)
			setProperty('story/buildings/week8.offset.x', 75)
			setProperty('story/buildings/week8.offset.y', 0);
			SMCIW8 = false
		end
		
		if getMouseX('other') > 150 and getMouseX('other') < 480 and getMouseY('other') > 370 and getMouseY('other') < 660 then
			if mouseClicked('left') then
				openWeekState('week?', 'hallow', 'old')
				playWeek = "weekIDK"
			end
			if not SMCIWDK then 
				objectPlayAnimation('story/buildings/weekhallow', 'selected', true)
				setProperty('story/buildings/weekhallow.offset.x', 135);
				setProperty('story/buildings/weekhallow.offset.y', 107.5);
				playSound('menu/general-interact', 1)
				SMCIWDK = true
			end
		else
			objectPlayAnimation('story/buildings/weekhallow', 'notselected', true)
			setProperty('story/buildings/weekhallow.offset.x', 135)
			setProperty('story/buildings/weekhallow.offset.y', 85);
			SMCIWDK = false
		end
		
		if getMouseX('other') > 625 and getMouseX('other') < 790 and getMouseY('other') > 530 and getMouseY('other') < 650 then
			if mouseClicked('left') then
				openWeekState('weekbone', 'rolldog', 'old')
				playWeek = "weekBone"
			end
			if not SMCIWB then 
				objectPlayAnimation('story/buildings/weekroll', 'selected', true)
				setProperty('story/buildings/weekroll.offset.x', 39.5);
				setProperty('story/buildings/weekroll.offset.y', 33.5);
				playSound('menu/general-interact', 1)
				SMCIWB = true
			end
		else
			objectPlayAnimation('story/buildings/weekroll', 'notselected', true)
			setProperty('story/buildings/weekroll.offset.x', -20)
			setProperty('story/buildings/weekroll.offset.y', -75);
			SMCIWB = false
		end
	end
	
	if inDifficultChoo then
		if keyJustPressed('right') or ((getMouseY('camHUD') > 593 and getMouseY('camHUD') < 720) and (getMouseX('camHUD') > 132 and getMouseX('camHUD') < 264) and mouseClicked('left')) then
			DFC = DFC+1
		elseif keyJustPressed('left') or ((getMouseY('camHUD') > 593 and getMouseY('camHUD') < 720) and (getMouseX('camHUD') > 0 and getMouseX('camHUD') < 132) and mouseClicked('left')) then
			DFC = DFC-1
		end
		
		if DFC > #difficultList then
			DFC = 1
		elseif DFC == 0 then
			DFC = #difficultList
		end
		
		if keyJustPressed('space') or ((getMouseY('camHUD') > 593 and getMouseY('camHUD') < 720) and (getMouseX('camHUD') > 1148 and getMouseX('camHUD') < 1280) and mouseClicked('left')) then
			--debugPrint(DFC)
			if difficultList[DFC] == 'minus' then
				if playWeek == "week2_5" then
					loadSong(weekList["minusWeek2_5"], 1)
				end
				if playWeek == "week7" then
					loadSong(weekList["minusWeek7"], 1)
				end
			elseif difficultList[DFC] == 'easy' then
				playStoryMode(playWeek, 0, 1)
			elseif difficultList[DFC] == 'normal' then
				playStoryMode(playWeek, 1, 1)
			elseif difficultList[DFC] == 'hard' then
				playStoryMode(playWeek, 2, 1)
			end
			objectPlayAnimation('character', 'start', false)
		end
		
		objectPlayAnimation('difficult', difficultList[DFC], true)
	end
	
	if inFreeplay then
		if inFChoose then
			if keyJustPressed('left') or ((getMouseY('camHUD') > 593 and getMouseY('camHUD') < 720) and (getMouseX('camHUD') > 0 and getMouseX('camHUD') < 132) and mouseClicked('left')) then
				if chooseMenu == 1 then
					chooseMenu = 2
					runTimer('hideSongC', 6.5)
				elseif chooseMenu == 2 then
					chooseMenu = 1
					runTimer('hideSongF', 6.5)
				end
				--debugPrint('idk')
			end
			if keyJustPressed('right') or ((getMouseY('camHUD') > 593 and getMouseY('camHUD') < 720) and (getMouseX('camHUD') > 132 and getMouseX('camHUD') < 264) and mouseClicked('left')) then
				if chooseMenu == 1 then
					chooseMenu = 2
					runTimer('hideSongC', 6.5)
				elseif chooseMenu == 2 then
					chooseMenu = 1
					runTimer('hideSongF', 6.5)
				end
				--debugPrint('idk, too')
			end
			if getPropertyFromClass('flixel.FlxG', 'keys.justPressed.ENTER') or keyJustPressed('space') or ((getMouseX('other') > 1148 and getMouseX('other') < 2750) and (getMouseY('other') > 580 and getMouseY('other') < 707) and mouseClicked('left')) then
				openFreeplaySongChoose(chooseMenu)
			end
			
			if chooseMenu == 1 then
				objectPlayAnimation('classicmC', 'notchoose', true)
				objectPlayAnimation('frenzymC', 'choose', true)
			end
			if chooseMenu == 2 then
				objectPlayAnimation('classicmC', 'choose', true)
				objectPlayAnimation('frenzymC', 'notchoose', true)
			end
		end
		if inFSChoose then
			if chooseMenu == 0 then
				chooseMenu = #songList
			end
			if chooseMenu > #songList then
				chooseMenu = 1
			end
			if keyJustPressed('left') or ((getMouseY('camHUD') > 593 and getMouseY('camHUD') < 720) and (getMouseX('camHUD') > 0 and getMouseX('camHUD') < 132) and mouseClicked('left')) then
				chooseMenu = chooseMenu-1
			end
			if keyJustPressed('right') or ((getMouseY('camHUD') > 593 and getMouseY('camHUD') < 720) and (getMouseX('camHUD') > 132 and getMouseX('camHUD') < 264) and mouseClicked('left')) then
				chooseMenu = chooseMenu+1
			end
			if getPropertyFromClass('flixel.FlxG', 'keys.justPressed.ENTER') or keyJustPressed('space') or ((getMouseX('other') > 1148 and getMouseX('other') < 2750) and (getMouseY('other') > 580 and getMouseY('other') < 707) and mouseClicked('left')) then
				playSong = songList[chooseMenu]
				inFSChoose = false
				runTimer('choosedifficult', 0.1)
			end
			setTextString('songText', '< '..songList[chooseMenu]..' >')
			if listType == 'C' then
				if chooseMenu >= 1 and chooseMenu <= 4 then
					objectPlayAnimation('Menu', 'week1', true)
				elseif chooseMenu >= 5 and chooseMenu <= 8 then
					objectPlayAnimation('Menu', 'week2', true)
				elseif chooseMenu >= 9 and chooseMenu <= 10 then
					objectPlayAnimation('Menu', 'week2.5', true)
				elseif chooseMenu >= 11 and chooseMenu <= 13 then
					objectPlayAnimation('Menu', 'week3', true)
				elseif chooseMenu >= 14 and chooseMenu <= 16 then
					objectPlayAnimation('Menu', 'week4', true)
				elseif chooseMenu >= 17 and chooseMenu <= 19 then
					objectPlayAnimation('Menu', 'week5', true)
				elseif chooseMenu >= 20 and chooseMenu <= 22 then
					objectPlayAnimation('Menu', 'week6', true)
				elseif chooseMenu >= 23 then
					objectPlayAnimation('Menu', 'extra', true)
				end
				makeLuaSprite('Ficon', 'freeplayIcon/'..iconListC[chooseMenu], 240, getProperty('FiconBar.y'));
				scaleObject('Ficon', 1, 1);
				setObjectCamera('Ficon', 'other')
				addLuaSprite('Ficon', false);
			end
			if listType == 'F' then
				if chooseMenu >= 1 and chooseMenu <= 4 then
					objectPlayAnimation('Menu', 'week7', true)
				elseif chooseMenu >= 5 and chooseMenu <= 8 then
					objectPlayAnimation('Menu', 'week8', true)
				elseif chooseMenu >= 9 and chooseMenu <= 12 then
					objectPlayAnimation('Menu', 'weekminus', true)
				elseif chooseMenu >= 13 and chooseMenu <= 14 then
					objectPlayAnimation('Menu', 'weekminus', true)
				elseif chooseMenu >= 15 and chooseMenu <= 18 then
					objectPlayAnimation('Menu', 'week9', true)
				elseif chooseMenu >= 19 and chooseMenu <= 24 then
					objectPlayAnimation('Menu', 'extra', true)
				end
				makeLuaSprite('Ficon', 'freeplayIcon/'..iconListF[chooseMenu], 240, getProperty('FiconBar.y'));
				scaleObject('Ficon', 1, 1);
				setObjectCamera('Ficon', 'other')
				addLuaSprite('Ficon', false);
			end
		end
		if inFDChoose then
			specialSong1 = {'Cosmic Swing', 'Cell from Hell', 'W00F'}
			specialSong2 = {'Prayer', 'Bad Nun'}
			specialSong3 = {'Feel The Rage','Grando','Eros','Mechanical','Old Hardships','Oldsoul','Oldhallow','Oldportrait','Farmed'}
			for i = 1, 3 do
				if playSong == specialSong1[i] then
					table.remove(difficultFList, 3)
				end
			end
			for i = 1, 2 do
				if playSong == specialSong2[i] then
					table.remove(difficultFList, 3)
				end
			end
			for i = 1, #specialSong3 do
				if playSong == specialSong1[i] then
					table.remove(difficultFList, 1)
				end
			end

			if keyJustPressed('left') or ((getMouseY('camHUD') > 593 and getMouseY('camHUD') < 720) and (getMouseX('camHUD') > 0 and getMouseX('camHUD') < 132) and mouseClicked('left')) then
				chooseFDifficult = chooseFDifficult-1
			end
			if keyJustPressed('right') or ((getMouseY('camHUD') > 593 and getMouseY('camHUD') < 720) and (getMouseX('camHUD') > 132 and getMouseX('camHUD') < 264) and mouseClicked('left')) then
				chooseFDifficult = chooseFDifficult+1
			end
			if chooseFDifficult == 0 then
				chooseFDifficult = #difficultFList
			end
			if chooseFDifficult > #difficultFList then
				chooseFDifficult = 1
			end
			if (getMouseX('other') > 1148 and getMouseX('other') < 2750) and (getMouseY('other') > 580 and getMouseY('other') < 707) and mouseClicked('left') then
				if difficultFList[chooseFDifficult] == 'Hard' then
					loadSong(playSong, 2)
				elseif difficultFList[chooseFDifficult] == 'Normal' then
					loadSong(playSong, 1)
				elseif difficultFList[chooseFDifficult] == 'Easy' then
					loadSong(playSong, 0)
				end
			end
			setTextString('difficultText', '< '..difficultFList[chooseFDifficult]..' >')
		end
	end
	if inCredits then
		if keyJustPressed('left') or ((getMouseY('camHUD') > 593 and getMouseY('camHUD') < 720) and (getMouseX('camHUD') > 0 and getMouseX('camHUD') < 132) and mouseClicked('left')) then
			creditChoose = creditChoose-1
		end
		if keyJustPressed('right') or ((getMouseY('camHUD') > 593 and getMouseY('camHUD') < 720) and (getMouseX('camHUD') > 132 and getMouseX('camHUD') < 264) and mouseClicked('left')) then
			creditChoose = creditChoose+1
		end
		if creditChoose == 0 then
			creditChoose = #creditsList
		end
		if creditChoose > #creditsList then
			creditChoose = 1
		end
		
		makeLuaSprite('CreditIcon', 'credits-icons/'..creditsList[creditChoose], 120, 50);
		scaleObject('CreditIcon', 1.5, 1.5);
		setObjectCamera('CreditIcon', 'other')
		addLuaSprite('CreditIcon', false)
		
		makeLuaText('tips2', creditsList[creditChoose], 1000, 400, 150)
		setTextAlignment('tips2', 'center')
		setObjectCamera('tips2', 'other')
		setTextSize('tips2', 50)
		addLuaText('tips2')
		
		makeLuaText('tips', creditsDes[creditChoose], 1000, 100, 515)
		setTextAlignment('tips', 'center')
		setObjectCamera('tips', 'other')
		setTextSize('tips', 50)
		addLuaText('tips')
		--debugPrint('6')
	end
	if getPropertyFromClass('flixel.FlxG', 'keys.justPressed.C') then
		killMe()
	end
end

function onStartCountdown()
	    playMusic('freakyMenu', musicVolume)
	    runTimer('Intromenu', 1)
	    
		return Function_Stop;
end

function onTimerCompleted(tag)
	if tag == 'Intromenu' then
		setProperty('newMain/trainmenu.visible', true)
		objectPlayAnimation('newMain/trainmenu', 'Intro', true)
		runTimer('stop', 0.15)
	end
	if tag == 'stop' then
		canChoose = true
	end
	
	if tag == 'changeSubstateselecting' then
		addMenuSprite('selecting')
	end
	
	if tag == 'changeSubstatestorymodeC' then
		addMenuSprite('storymodeC')
	end
	
	if tag == 'changeSubstatestorymodeF' then
		addMenuSprite('storymodeF')
	end
	
	if tag == 'changeSubstatefreeplay' then
		addMenuSprite('freeplay')
	end
	
	if tag == 'changeSubstateoptions' then
		addMenuSprite('options')
	end
	
	if tag == 'changeSubstateMainmenu' then
		addMenuSprite('Mainmenu')
	end
	
	if tag == 'changeSubstateextra' then
		addMenuSprite('extra')
	end
	
	if tag == 'changeSubstatecredits' then
		addMenuSprite('credits')
	end
	
	if tag == 'canChooseSong' then
		inFSChoose = true
	end
	
	if tag == 'choosedifficult' then
		inFDChoose = true
	end
	
	if tag == 'playStoryMode' then
		loadSong(StoryModeSong1, StoryModedifficult)
	end
	
	if tag == 'hideSongF' then
		if inFreeplay and not inFSChoose and not inFDChoose then
			loadSong('Mechanical', 1)
		end
	end
	
	if tag == 'endMenu' then
		endSong()
	end
end

function blackTween(newSubstate)
	makeLuaSprite('blackBG', nil, 0, 0)
	makeGraphic('blackBG', 1280, 720, '000000')
	addLuaSprite('blackBG', true)
	setProperty('blackBG.alpha', 0)
	setObjectCamera('blackBG', 'other')
	doTweenAlpha('blackAlpha', 'blackBG', 1, 0.5)
	runTimer('changeSubstate'..newSubstate, 0.6)
end

function addMenuSprite(name)
	doTweenAlpha('blackAlpha', 'blackBG', 0, 0.3)
	if name == 'Mainmenu' then
		inMainMenu = true
		inStorySelecting = false
		inStorymodeC = false
		inStorymodeF = false
		inFreeplay = false
		inFChoose = false
		inFSChoose = false
		inFDChoose = false
		inOptions = false
		inExtra = false
		inCredits = false
		inBoombox = false
		
		makeSprite('newMain/subway_bg_2', 0, 0, 1, false, 'mainMenu')
	
		makeAnimSprite('newMain/trainmenu', 110, 30, 1.45, false, 'mainMenu')
		addAnimationByPrefix('newMain/trainmenu', 'intro', 'Train come', 24, true);
		addAnimationByPrefix('newMain/trainmenu', 'confrim', 'Train confirm', 24, true);
		addAnimationByPrefix('newMain/trainmenu', 'notselected', 'Train notselected', 24, true);
		addAnimationByPrefix('newMain/trainmenu', 'selected', 'Train selected', 24, true);
		setProperty('newMain/trainmenu.visible', false)
	
		makeSprite('newMain/subway_bg', 0, 0, 1, false, 'mainMenu')
	
		makeAnimSprite('newMain/credits', -225, -100, 1, false, 'mainMenu')
		addAnimationByPrefix('newMain/credits', 'notselected', 'credits notselected', 24, true);
		addAnimationByPrefix('newMain/credits', 'selected', 'credits selected', 24, true);
		setProperty('newMain/credits.offset.x', -216.5);
		setProperty('newMain/credits.offset.y', -171.5);
	
		makeAnimSprite('newMain/creditstext', 300, 175, 0.9, false, 'mainMenu')
		addAnimationByPrefix('newMain/creditstext', 'selected', 'credits text', 24, true);
		setProperty('newMain/creditstext.visible', false)
	
		makeAnimSprite('newMain/freeplay', 1110, 170, 1, false, 'mainMenu')
		addAnimationByPrefix('newMain/freeplay', 'notselected', 'Freeplay not selected', 24, true);
		addAnimationByPrefix('newMain/freeplay', 'selected', 'Freeplay selected', 24, true);
	
		makeAnimSprite('newMain/extra', 840, 205, 1, false, 'mainMenu')
		addAnimationByPrefix('newMain/extra', 'notselected', 'extras notselected', 24, true);
		addAnimationByPrefix('newMain/extra', 'selected', 'extras selected', 24, true);
	
		makeAnimSprite('newMain/extratext', 1000, 205, 0.3, false, 'mainMenu')
		addAnimationByPrefix('newMain/extratext', 'selected', 'extra text', 24, true);
		setProperty('newMain/extratext.visible', false)
	
		makeAnimSprite('newMain/costumes', 520, 575, 1, false, 'mainMenu')
		addAnimationByPrefix('newMain/costumes', 'notselected', 'costume notselected', 24, true);
		addAnimationByPrefix('newMain/costumes', 'selected', 'costume selected', 24, true);
	
		makeAnimSprite('newMain/options', 925, 600, 1, false, 'mainMenu')
		addAnimationByPrefix('newMain/options', 'notselected', 'options notselected', 24, true);
		addAnimationByPrefix('newMain/options', 'selected', 'options selected', 24, true);
	
		makeAnimSprite('newMain/boombox', 815, 450, 1, false, 'mainMenu')
		addAnimationByPrefix('newMain/boombox', 'notselected', 'boombox not selected', 24, true);
		addAnimationByPrefix('newMain/boombox', 'selected', 'boombox selected', 24, true);
	
		makeAnimSprite('newMain/boomboxtext', 675, 550, 0.96, false, 'mainMenu')
		addAnimationByPrefix('newMain/boomboxtext', 'selected', 'boombox text', 24, true);
		setProperty('newMain/boomboxtext.visible', false)
		runTimer('Intromenu', 1)
		removeLuaText('tips')
		removeLuaText('tips2')
		removeLuaText('songText')
		removeLuaText('difficultText')
		
		addAndroidPad('null', 'null')
	end
	if name == 'selecting' then
		inStorySelecting = true
		inMainMenu = false
		makeSprite('story/selecting/bg', 0, 0, 1, false, 'storySelecting')
		makeSprite('story/selecting/fscroll', -50, 0, 1.55, false, 'storySelecting')
		makeSprite('story/selecting/cscroll', -50, 0, 1.55, false, 'storySelecting')
		setProperty('story/selecting/fscroll.visible', false)
		setProperty('story/selecting/cscroll.visible', false)
		setProperty('story/selecting/fscroll.alpha', 0.5)
		setProperty('story/selecting/cscroll.alpha', 0.5)
		
		makeAnimSprite('story/selecting/fbrochure', 150, 100, 0.7, false, 'storySelecting')
		addAnimationByPrefix('story/selecting/fbrochure', 'notselected', 'confirm', 24, true);
		addAnimationByPrefix('story/selecting/fbrochure', 'selected', 'selected', 24, true);
		addAnimationByPrefix('story/selecting/fbrochure', 'open', 'open', 24, true);
		
		makeAnimSprite('story/selecting/cbrochure', 720, 100, 0.7, false, 'storySelecting')
		addAnimationByPrefix('story/selecting/cbrochure', 'notselected', 'confirm', 24, true);
		addAnimationByPrefix('story/selecting/cbrochure', 'selected', 'selected', 24, true);
		addAnimationByPrefix('story/selecting/cbrochure', 'open', 'open', 24, true);
	end
	
	if name == 'storymodeC' then
		inStorySelecting = false
		inStorymodeC = true
		makeSprite('story/bg_og', 0, 0, 1280/1440, false, 'storyC')
		
		makeAnimSprite('story/buildings/week1', 465, 35, 0.7, false, 'storyC')
		addAnimationByPrefix('story/buildings/week1', 'notselected', 'week1notselected', 24, true);
		addAnimationByPrefix('story/buildings/week1', 'selected', 'week1selected', 24, true);
		
		makeAnimSprite('story/buildings/tutorial', 582, 115, 0.7, false, 'storyC')
		addAnimationByPrefix('story/buildings/tutorial', 'notselected', 'tutorialselected', 24, true);
		addAnimationByPrefix('story/buildings/tutorial', 'selected', 'tutorialnonselected', 24, true);
		
		makeAnimSprite('story/buildings/week2', 275, 250, 0.7, false, 'storyC')
		addAnimationByPrefix('story/buildings/week2', 'notselected', 'week2notselected', 24, true);
		addAnimationByPrefix('story/buildings/week2', 'selected', 'week2selected', 24, true);
		
		makeAnimSprite('story/buildings/week2_5', 25, 125, 0.7, false, 'storyC')
		addAnimationByPrefix('story/buildings/week2_5', 'notselected', 'week2.5notselected', 24, true);
		addAnimationByPrefix('story/buildings/week2_5', 'selected', 'week2.5selected', 24, true);
		
		makeAnimSprite('story/buildings/week3', 285, 470, 0.7, false, 'storyC')
		addAnimationByPrefix('story/buildings/week3', 'notselected', 'week3notselected', 24, true);
		addAnimationByPrefix('story/buildings/week3', 'selected', 'week3selected', 24, true);
		
		makeAnimSprite('story/buildings/week4', 650, 455, 0.7, false, 'storyC')
		addAnimationByPrefix('story/buildings/week4', 'notselected', 'week4notselected', 24, true);
		addAnimationByPrefix('story/buildings/week4', 'selected', 'week4selected', 24, true);
		
		makeAnimSprite('story/buildings/week5', 900, 275, 0.7, false, 'storyC')
		addAnimationByPrefix('story/buildings/week5', 'notselected', 'week5notselected', 24, true);
		addAnimationByPrefix('story/buildings/week5', 'selected', 'week5selected', 24, true);
		
		makeAnimSprite('story/buildings/week6', 775, 50, 0.7, false, 'storyC')
		addAnimationByPrefix('story/buildings/week6', 'notselected', 'week6notselected', 24, true);
		addAnimationByPrefix('story/buildings/week6', 'selected', 'week6selected', 24, true);
	end
	
	if name == 'storymodeF' then
		inStorySelecting = false
		inStorymodeF = true
		
		makeSprite('story/bg_frenzy', 0, 0, 1280/1440, false, 'storyF')
		
		makeAnimSprite('story/buildings/week7', 425, -20, 0.7, false, 'storyC')
		addAnimationByPrefix('story/buildings/week7', 'notselected', 'week 7nselected', 24, true);
		addAnimationByPrefix('story/buildings/week7', 'selected', 'week 7selected', 24, true);
		
		makeAnimSprite('story/buildings/week8', 735, 185, 0.7, false, 'storyC')
		addAnimationByPrefix('story/buildings/week8', 'notselected', 'week 8nselected', 24, true);
		addAnimationByPrefix('story/buildings/week8', 'selected', 'week 8selected', 24, true);
		
		makeAnimSprite('story/buildings/weekhallow', 0, 250, 0.7, false, 'storyC')
		addAnimationByPrefix('story/buildings/weekhallow', 'notselected', 'week ?nselected', 24, true);
		addAnimationByPrefix('story/buildings/weekhallow', 'selected', 'week ?selected', 24, true);
		
		makeAnimSprite('story/buildings/weekroll', 568, 425, 0.7, false, 'storyC')
		addAnimationByPrefix('story/buildings/weekroll', 'notselected', 'week arnselected', 24, true);
		addAnimationByPrefix('story/buildings/weekroll', 'selected', 'week arselected', 24, true);
		
		makeSprite('story/bg_frenzy_front', 0, 0, 1280/1440, false, 'storyF')
	end
	
	if name == 'freeplay' then
		inMainMenu = false
		inFreeplay = true
		inFChoose = true
		chooseMenu = 1
		makeLuaSprite('bg', 'freeplay/bg', 0, 0);
		scaleObject('bg', 1, 1);
		setObjectCamera('bg', 'other')
		addLuaSprite('bg', false);
	
		makeAnimatedLuaSprite('peeps', 'freeplay/peeps', 19, 65);
		scaleObject('peeps', 0.67, 0.67);
		setObjectCamera('peeps', 'other')
		addAnimationByPrefix('peeps', 'idle', 'people', 24, true);
		addLuaSprite('peeps', false);
	
		makeLuaSprite('chairs', 'freeplay/chairs', 319, 134);
		scaleObject('chairs', 1, 1);
		setObjectCamera('chairs', 'other')
		addLuaSprite('chairs', false);
	
		makeLuaSprite('frontChairs', 'freeplay/frontChairs', 0, 0);
		scaleObject('frontChairs', 1, 1);
		setObjectCamera('frontChairs', 'other')
		addLuaSprite('frontChairs', false);
	
		makeAnimatedLuaSprite('pepper', 'characters/pepper/hands', 262, 150);
		scaleObject('pepper', 0.67, 0.67);
		setObjectCamera('pepper', 'other')
		addAnimationByPrefix('pepper', 'idle', 'pepper', 24, true);
		addLuaSprite('pepper', false);
		
		makeAnimatedLuaSprite('classicm', 'freeplay/classicm', 609, 456);
		scaleObject('classicm', 0.67, 0.67);
		setObjectCamera('classicm', 'other')
		addAnimationByPrefix('classicm', 'n', 'Classicn', 24, true);
		addAnimationByPrefix('classicm', 's', 'Classics', 24, true);
		addLuaSprite('classicm', false)
	
		makeAnimatedLuaSprite('frenzym', 'freeplay/frenzym', 374, 456);
		scaleObject('frenzym', 0.67, 0.67);
		setObjectCamera('frenzym', 'other')
		addAnimationByPrefix('frenzym', 'n', 'Frenzyn', 24, true);
		addAnimationByPrefix('frenzym', 's', 'Frenzys', 24, true);
		addLuaSprite('frenzym', false);
		
		makeAnimatedLuaSprite('fever', 'characters/fever/freeplay', 760, 120);
		scaleObject('fever', 1, 1);
		setObjectCamera('fever', 'other')
		addLuaSprite('fever', false);
		addAnimationByPrefix('fever', 'idle', 'fever idle', 24, true);
		
		makeAnimatedLuaSprite('pepperP', 'characters/pepper/freeplay', 150, 280);
		scaleObject('pepperP', 1, 1);
		setObjectCamera('pepperP', 'other')
		addLuaSprite('pepperP', false);
		addAnimationByPrefix('pepperP', 'idle', 'pepper idle0', 24, true);
	
		makeLuaSprite('table', 'freeplay/table', 257, 385);
		scaleObject('table', 1, 1);
		setObjectCamera('table', 'other')
		addLuaSprite('table', false);
		
		makeAnimatedLuaSprite('classicmC', 'freeplay/classicm', 680, 480);
		scaleObject('classicmC', 0.7, 0.7);
		setObjectCamera('classicmC', 'other')
		addLuaSprite('classicmC', false);
		addAnimationByPrefix('classicmC', 'choose', 'Classicselected', 24, true);
		addAnimationByPrefix('classicmC', 'notchoose', 'Classicnotselected', 24, true);
		
		makeAnimatedLuaSprite('frenzymC', 'freeplay/frenzym', 430, 480);
		scaleObject('frenzymC', 0.7, 0.7);
		setObjectCamera('frenzymC', 'other')
		addLuaSprite('frenzymC', false);
		addAnimationByPrefix('frenzymC', 'choose', 'Frenzyselected', 24, true);
		addAnimationByPrefix('frenzymC', 'notchoose', 'Frenzynotselected', 24, true);
	
		objectPlayAnimation('classicmC', 'notchoose', true)
		objectPlayAnimation('frenzymC', 'choose', true)
		
		addAndroidPad('LR', 'AB')
		
		setProperty('newMouse.visible', false)
	end
	
	if name == 'options' then
		inMainMenu = false
		inStorySelecting = false
		inStorymodeC = false
		inStorymodeF = false
		inFreeplay = false
		inFChoose = false
		inFSChoose = false
		inFDChoose = false
		inOptions = true
		inExtra = false
		inCredits = false
		inBoombox = false
		
		addAndroidPad('UD', 'AB')
		
		makeLuaSprite('bg', 'options/bg', 0, 0);
		scaleObject('bg', 1.01, 1.01);
		setObjectCamera('bg', 'other')
		addLuaSprite('bg', false);
		
		makeAnimatedLuaSprite('water', 'options/water', -45, 0);
		scaleObject('water', 1, 1);
		setObjectCamera('water', 'other')
		addAnimationByPrefix('water', 'water', 'water', 24, true);
		addLuaSprite('water', false);
		
		makeAnimatedLuaSprite('controls', 'options/controls', 50, 0);
		scaleObject('controls', 1, 1);
		setObjectCamera('controls', 'other')
		addAnimationByPrefix('controls', 'not', 'controlsnselected', 24, true);
		addAnimationByPrefix('controls', 'choose', 'controlsselected', 24, true);
		addLuaSprite('controls', false);
		
		makeAnimatedLuaSprite('gameplay', 'options/gameplay', 350, 120);
		scaleObject('gameplay', 1, 1);
		setObjectCamera('gameplay', 'other')
		addAnimationByPrefix('gameplay', 'not', 'gameplaynselected', 24, true);
		addAnimationByPrefix('gameplay', 'choose', 'gameplayselected', 24, true);
		addLuaSprite('gameplay', false);
		
		makeAnimatedLuaSprite('performance', 'options/performance', 350, 275);
		scaleObject('performance', 1, 1);
		setObjectCamera('performance', 'other')
		addAnimationByPrefix('performance', 'not', 'performancenselected', 24, true);
		addAnimationByPrefix('performance', 'choose', 'performanceselected', 24, true);
		addLuaSprite('performance', false);
		
		makeAnimatedLuaSprite('visuals', 'options/visuals', 50, 200);
		scaleObject('visuals', 1, 1);
		setObjectCamera('visuals', 'other')
		addAnimationByPrefix('visuals', 'not', 'visualsnselected', 24, true);
		addAnimationByPrefix('visuals', 'choose', 'visualsselected', 24, true);
		addLuaSprite('visuals', false);
		
		makeLuaSprite('bars', 'options/bars', 945, 220);
		scaleObject('bars', 1.01, 1.01);
		setObjectCamera('bars', 'other')
		addLuaSprite('bars', false);
		
		makeLuaText('tips', "I don't want to do this\npress B return to Mainmenu", 1000, 200, 515)
		setTextAlignment('tips', 'left')
		setObjectCamera('tips', 'other')
		setTextSize('tips', 50)
		addLuaText('tips')
	end
	if name == 'extra' then
		inMainMenu = false
		inStorySelecting = false
		inStorymodeC = false
		inStorymodeF = false
		inFreeplay = false
		inFChoose = false
		inFSChoose = false
		inFDChoose = false
		inOptions = true
		inExtra = true
		inCredits = false
		inBoombox = false
		
		addAndroidPad('ijdjdjsjsjsnsnsnnsmdmsksns', 'AB')
		
		makeLuaSprite('bg', 'menuDesat', 0, 0);
		scaleObject('bg', 1, 1);
		setObjectCamera('bg', 'other')
		addLuaSprite('bg', false);
		setProperty('bg.color', getColorFromHex('114514'))
		
		makeLuaText('tips2', "HEY there's nothing here except you", 1000, 150, 360)
		setTextAlignment('tips2', 'left')
		setObjectCamera('tips2', 'other')
		setTextSize('tips2', 35)
		addLuaText('tips2')
		
		makeLuaText('tips', "Press C to kill yourself", 1000, 0, 680)
		setTextAlignment('tips', 'left')
		setObjectCamera('tips', 'other')
		setTextSize('tips', 35)
		addLuaText('tips')
	end
	if name == 'credits' then
		inMainMenu = false
		inStorySelecting = false
		inStorymodeC = false
		inStorymodeF = false
		inFreeplay = false
		inFChoose = false
		inFSChoose = false
		inFDChoose = false
		inOptions = false
		inExtra = false
		inCredits = true
		inBoombox = false
		
		addAndroidPad('LR', 'AB')
		
		makeLuaSprite('bg', 'menuDesat', 0, 0);
		scaleObject('bg', 1, 1);
		setObjectCamera('bg', 'other')
		addLuaSprite('bg', false);
		setProperty('bg.color', getColorFromHex('00FFFF'))
	end
end

function openWeekState(Wname, Cname, difficult)
	makeLuaSprite('characterBG', 'story/characterBGS/'..Cname, 1300, 0);
	scaleObject('characterBG', 1.04, 1.04);
	setObjectCamera('characterBG', 'other')
	addLuaSprite('characterBG', false);
	doTweenX('characterBG', 'characterBG', 520, 0.5, 'quadOut')
	
	if Wname == 'tutorial' then
	addStoryCharacter(Cname, 300, 80)
	elseif Wname == 'week1' then
	addStoryCharacter(Cname, 300, 80)
	elseif Wname == 'week2' then
	addStoryCharacter(Cname, 300, 80)
	elseif Wname == 'week2.5' then
	addStoryCharacter(Cname, 300, 80)
	elseif Wname == 'week3' then
	addStoryCharacter(Cname, 300, 80)
	elseif Wname == 'week4' then
	addStoryCharacter(Cname, 300, 80)
	elseif Wname == 'week5' then
	addStoryCharacter(Cname, 550, 80)
	elseif Wname == 'week6' then
	addStoryCharacter(Cname, 300, 80)
	elseif Wname == 'week7' then
	addStoryCharacter(Cname, 300, 80)
	elseif Wname == 'week8' then
	addStoryCharacter(Cname, 300, 80)
	elseif Wname == 'weekBone' then
	addStoryCharacter(Cname, 300, 80)
	elseif Wname == 'week?' then
	addStoryCharacter(Cname, 300, 80)
	end
	
	makeLuaSprite('selectBG', 'story/selectBG', -700, 0);
	scaleObject('selectBG', 0.9, 0.9);
	setObjectCamera('selectBG', 'other')
	addLuaSprite('selectBG', false);
	doTweenX('selectBG', 'selectBG', 0, 0.5, 'quadOut')
	
	makeAnimatedLuaSprite('week', 'story/weeks', -700, 200);
	scaleObject('week', 0.65, 0.65);
	setObjectCamera('week', 'other')
	addAnimationByPrefix('week', 'idle', Wname..'0', 24, true);
	addLuaSprite('week', false);
	doTweenX('week', 'week', 50, 0.5, 'quadOut')
	
	inStorymodeC = false
	inStorymodeF = false
	inDifficultChoo = true
	DFC = 1
	
	if difficult == 'normal' then
		difficultList = {'easy', 'normal', 'hard'}
	elseif difficult == 'extra' then
		difficultList = {'easy', 'normal', 'hard', 'minus'}
	elseif difficult == 'old' then
		difficultList = {'easy', 'normal'}
	end
	
	makeAnimatedLuaSprite('difficult', 'story/difficulties', -700, 450);
	scaleObject('difficult', 0.35, 0.35);
	setObjectCamera('difficult', 'other')
	addAnimationByPrefix('difficult', 'hard', 'hard', 24, true);
	addAnimationByPrefix('difficult', 'minus', 'minus', 24, true);
	addAnimationByPrefix('difficult', 'easy', 'easy', 24, true);
	addAnimationByPrefix('difficult', 'normal', 'normal', 24, true);
	addLuaSprite('difficult', false);
	doTweenX('difficulties', 'difficult', 150, 0.5, 'quadOut')
	
	makeAnimatedLuaSprite('arrows1', 'story/arrows', -700, 450);
	scaleObject('arrows1', 1, 1);
	setObjectCamera('arrows1', 'other')
	addAnimationByPrefix('arrows1', 'normal', 'arrow0', 24, true);
	addLuaSprite('arrows1', false);
	setProperty('arrows1.flipX', true)
	doTweenX('arrows1', 'arrows1', 75, 0.5, 'quadOut')
	
	makeAnimatedLuaSprite('arrows2', 'story/arrows', -700, 450);
	scaleObject('arrows2', 1, 1);
	setObjectCamera('arrows2', 'other')
	addAnimationByPrefix('arrows2', 'normal', 'arrow0', 24, true);
	addLuaSprite('arrows2', false);
	doTweenX('arrows2', 'arrows2', 450, 0.5, 'quadOut')
	
	addAndroidPad('LR', 'AB')
	
	setProperty('newMouse.visible', false)
end

function addStoryCharacter(name, Px, Py)
   if name == 'peastep' then
	makeAnimatedLuaSprite('character', 'story/characters/peastep', 1800, -10);
   end
   if name == 'tea' then
	makeAnimatedLuaSprite('character', 'story/characters/tea', 1800, 100);
   end
   if name == 'takiandwee' then
   makeAnimatedLuaSprite('character', 'story/characters/takiandwee', 1800, -110);
   end
   if name == 'taki' then
   makeAnimatedLuaSprite('character', 'story/characters/taki', 1800, -110);
   end
   if name == 'mako' then
   makeAnimatedLuaSprite('character', 'story/characters/mako', 1800, 90);
   end
   if name == 'hunni' then
   makeAnimatedLuaSprite('character', 'story/characters/hunni', 1835, -60);
   end
   if name == 'pepper' then
   makeAnimatedLuaSprite('character', 'story/characters/pepper', 1895, -60);
   end
   if name == 'mega' then
   makeAnimatedLuaSprite('character', 'story/characters/mega', 1800, 50);
   end
   if name == 'robo' then
   makeAnimatedLuaSprite('character', 'story/characters/robo', 1900, 60);
   end
   if name == 'scarlet' then
   makeAnimatedLuaSprite('character', 'story/characters/scarlet', 1770, 0);
   end
   if name == 'hallow' then
   makeAnimatedLuaSprite('character', 'story/characters/hallow', 1770, -115);
   end
   if name == 'rolldog' then
   makeAnimatedLuaSprite('character', 'story/characters/rolldog', 1770, -115);
   end
	scaleObject('character', 1.1, 1.1);
	setObjectCamera('character', 'other')
	if name == 'peastep' or name == 'taki' or name == 'takiandwee' then
	addAnimationByPrefix('character', 'idle', 'idle', 19.5, true);
	elseif name == 'tea' then
	addAnimationByPrefix('character', 'idle', 'idle', 21, true);
	else
	addAnimationByPrefix('character', 'idle', 'idle', 18, true);
	end
	addAnimationByPrefix('character', 'start', 'flare', 24, false);
	addLuaSprite('character', false);
	doTweenX('character', 'character', getProperty('character.x')-1100, 0.5, 'quadOut')
end

function openFreeplaySongChoose(type)
	inFChoose = false
	if type == 1 then
		makeLuaSprite('ChooseMenuF', 'freeplay/ChooseMenuF', 0, 720);
		scaleObject('ChooseMenuF', 1, 1);
		setObjectCamera('ChooseMenuF', 'other')
		addLuaSprite('ChooseMenuF', false);
		doTweenY('ChooseMenuF', 'ChooseMenuF', 0, 0.75, 'backInOut')
		
		runTimer('canChooseSong', 0.2)
		chooseMenu = 1
		listType = 'F'
		songList = songListF
		--debugPrint(songList)
		
		makeLuaText('songText', 'idk', 1000, 200, 950)
		setTextAlignment('songText', 'left')
		setObjectCamera('songText', 'other')
		setTextSize('songText', 50)
		addLuaText('songText')
		setTextFont('songText', 'song.ttf')
		doTweenY('songText', 'songText', 230, 0.75, 'backInOut')
		
		makeLuaText('difficultText', 'ONLY HARD?', 1000, 200, 1000)
		setTextAlignment('difficultText', 'left')
		setObjectCamera('difficultText', 'other')
		setTextSize('difficultText', 30)
		addLuaText('difficultText')
		setTextFont('difficultText', 'song.ttf')
		doTweenY('difficultText', 'difficultText', 320, 0.75, 'backInOut')
		
		makeLuaSprite('FiconBar', nil, -240, 1000)
		addLuaSprite('FiconBar')
		doTweenY('FiconBar', 'FiconBar', 400, 0.75, 'backInOut')
	end
	if type == 2 then
		makeLuaSprite('ChooseMenuC', 'freeplay/ChooseMenuC', 0, 720);
		scaleObject('ChooseMenuC', 1, 1);
		setObjectCamera('ChooseMenuC', 'other')
		addLuaSprite('ChooseMenuC', false);
		doTweenY('ChooseMenuC', 'ChooseMenuC', 0, 0.75, 'backInOut')
		
		runTimer('canChooseSong', 0.2)
		chooseMenu = 1
		listType = 'C'
		songList = songListC
		--debugPrint(songList)
		
		makeLuaText('songText', 'idk', 1000, 200, 950)
		setTextAlignment('songText', 'left')
		setObjectCamera('songText', 'other')
		setTextSize('songText', 50)
		addLuaText('songText')
		setTextFont('songText', 'song.ttf')
		doTweenY('songText', 'songText', 230, 0.75, 'backInOut')
		
		makeLuaText('difficultText', 'ONLY HARD?', 1000, 200, 1000)
		setTextAlignment('difficultText', 'left')
		setObjectCamera('difficultText', 'other')
		setTextSize('difficultText', 30)
		addLuaText('difficultText')
		setTextFont('difficultText', 'song.ttf')
		doTweenY('difficultText', 'difficultText', 320, 0.75, 'backInOut')
		
		makeLuaSprite('FiconBar', nil, -240, 1000)
		addLuaSprite('FiconBar')
		doTweenY('FiconBar', 'FiconBar', 400, 0.75, 'backInOut')
	end
	makeAnimatedLuaSprite('Menu', 'freeplay/menu', 730, 920);
	scaleObject('Menu', 1.85, 1.85);
	setObjectCamera('Menu', 'other')
	addAnimationByPrefix('Menu', 'week1', 'week1', 24, true);
	addAnimationByPrefix('Menu', 'week2', 'week20', 24, true);
	addAnimationByPrefix('Menu', 'week2.5', 'week2.50', 24, true);
	addAnimationByPrefix('Menu', 'week3', 'week3', 24, true);
	addAnimationByPrefix('Menu', 'week4', 'week4', 24, true);
	addAnimationByPrefix('Menu', 'week5', 'week5', 24, true);
	addAnimationByPrefix('Menu', 'week6', 'week6', 24, true);
	addAnimationByPrefix('Menu', 'week7', 'week7', 24, true);
	addAnimationByPrefix('Menu', 'week8', 'week8', 24, true);
	addAnimationByPrefix('Menu', 'week9', 'week9', 24, true);
	addAnimationByPrefix('Menu', 'extra', 'extra', 24, true);
	addAnimationByPrefix('Menu', 'weekhallow', 'weekhallow', 24, true);
	addAnimationByPrefix('Menu', 'weekminus', 'weekminus', 24, true);
	addLuaSprite('Menu', false);
	doTweenY('Menu', 'Menu', 200, 0.75, 'backInOut')
end

function playStoryMode(week, difficult, wait)
	setDataFromSave('FeverStoryMode', 'InStoryMode', true)
	setDataFromSave('FeverStoryMode', 'StoryPlaySongNum', 1)
	setDataFromSave('FeverStoryMode', 'StoryWeekSongNum', #weekList[week])
	setDataFromSave('FeverStoryMode', 'StoryWeekDifficultNum', difficult)
	for i = 1, #weekList[week] do
		setDataFromSave('FeverStoryMode', 'StoryPlayList'..i, weekList[week][i])
	end
	runTimer('playStoryMode', wait)
	StoryModedifficult = difficult
	StoryModeSong1 = weekList[week][1]
end

function addAndroidPad(LType, RType)
		if LType == 'UD' then
			haveAndroidPad = true
			makeAnimatedLuaSprite('upPad', 'androidcontrols/Android', 0, 461)
			setObjectCamera('upPad', 'other')
			addLuaSprite('upPad', true)
			addAnimationByPrefix('upPad', 'up', 'up1', 24, false)
			addAnimationByPrefix('upPad', 'upP', 'up2', 24, false)
			setProperty('upPad.alpha', 0.7)
			setProperty('upPad.color',getColorFromHex('00FF00'))
		
			makeAnimatedLuaSprite('downPad', 'androidcontrols/Android', 0, 593)
			setObjectCamera('downPad', 'other')
			addLuaSprite('downPad', true)
			addAnimationByPrefix('downPad', 'down', 'down1', 24, false)
			addAnimationByPrefix('downPad', 'downP', 'down2', 24, false)
			setProperty('downPad.alpha', 0.7)
			setProperty('downPad.color',getColorFromHex('00FFFF'))
		elseif LType == 'LR' then
			haveAndroidPad = true
			makeAnimatedLuaSprite('leftPad', 'androidcontrols/Android', 0, 593)
			setObjectCamera('leftPad', 'other')
			addLuaSprite('leftPad', true)
			addAnimationByPrefix('leftPad', 'left', 'left1', 24, false)
			addAnimationByPrefix('leftPad', 'leftP', 'left2', 24, false)
			setProperty('leftPad.alpha', 0.7)
			setProperty('leftPad.color',getColorFromHex('FF00FF'))
		
			makeAnimatedLuaSprite('rightPad', 'androidcontrols/Android', 132, 593)
			setObjectCamera('rightPad', 'other')
			addLuaSprite('rightPad', true)
			addAnimationByPrefix('rightPad', 'right', 'right1', 24, false)
			addAnimationByPrefix('rightPad', 'rightP', 'right2', 24, false)
			setProperty('rightPad.alpha', 0.7)
			setProperty('rightPad.color',getColorFromHex('FF0000'))
		elseif LType == 'null' then
			haveAndroidPad = false
			removeLuaSprite('leftPad', true)
			removeLuaSprite('rightPad', true)
			removeLuaSprite('downPad', true)
			removeLuaSprite('upPad', true)
		end
		
		if RType == 'A' then
			haveAndroidPad = true
			makeAnimatedLuaSprite('aPad', 'androidcontrols/Android', 1148, 593)
			setObjectCamera('aPad', 'other')
			addLuaSprite('aPad', true)
			addAnimationByPrefix('aPad', 'a', 'a1', 24, false)
			addAnimationByPrefix('aPad', 'aP', 'a2', 24, false)
			setProperty('aPad.alpha', 0.7)
			setProperty('aPad.color',getColorFromHex('FF0000'))
		elseif RType == 'AB' then
			haveAndroidPad = true
			makeAnimatedLuaSprite('aPad', 'androidcontrols/Android', 1148, 593)
			setObjectCamera('aPad', 'other')
			addLuaSprite('aPad', true)
			addAnimationByPrefix('aPad', 'a', 'a1', 24, false)
			addAnimationByPrefix('aPad', 'aP', 'a2', 24, false)
			setProperty('aPad.alpha', 0.7)
			setProperty('aPad.color',getColorFromHex('FF0000'))
			
			makeAnimatedLuaSprite('bPad', 'androidcontrols/Android', 1024, 593)
			setObjectCamera('bPad', 'other')
			addLuaSprite('bPad', true)
			addAnimationByPrefix('bPad', 'b', 'b1', 24, false)
			addAnimationByPrefix('bPad', 'bP', 'b2', 24, false)
			setProperty('bPad.color',getColorFromHex('FFCB00'))
		elseif RType == 'null' then
			haveAndroidPad = false
			removeLuaSprite('bPad', true)
			removeLuaSprite('aPad', true)
		end
end

function makeSprite(name, x, y, size, front, type)
	makeLuaSprite(name, name, x, y);
	scaleObject(name, size, size);
	setObjectCamera(name, 'other')
	addLuaSprite(name, front);
	table.insert(substateSprites[type], name)
end

function makeAnimSprite(name, x, y, size, front, type)
	makeAnimatedLuaSprite(name, name, x, y);
	scaleObject(name, size, size);
	setObjectCamera(name, 'other')
	addLuaSprite(name, front);
	table.insert(substateSprites[type], name)
end

function killMe()
	setProperty('health', -114514*19191810)
end