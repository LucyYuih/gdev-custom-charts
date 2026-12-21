local songList = {}

function onCreatePost()
	initSaveData('FeverStoryMode', 'psychenginemods')
end

local allowCountdown = false

function onEndSong()
	if getDataFromSave('FeverStoryMode', 'StoryPlaySongNum') == getDataFromSave('FeverStoryMode', 'StoryWeekSongNum') then
		setDataFromSave('FeverStoryMode', 'InStoryMode', false)--这里是检测当前玩的曲子是这周的最后一首 然后就不算在Storymode 并返回主界面
		loadSong('Fever Menu', 1)
		if not allowCountdown then 
        	allowCountdown = true;
        	return Function_Stop;
    	end
		return Function_Continue;
	end
	
	if getDataFromSave('FeverStoryMode', 'InStoryMode') == true then--如果是在Storymode就加载下一首曲目
		NextSongNum = getDataFromSave('FeverStoryMode', 'StoryPlaySongNum') + 1
		setDataFromSave('FeverStoryMode', 'StoryPlaySongNum', NextSongNum)
		NextSong = getDataFromSave('FeverStoryMode', 'StoryPlayList'..NextSongNum)
		debugPrint('NextSong:'..NextSong)
		if not haveDialogue then
			loadSong(NextSong, getDataFromSave('FeverStoryMode', 'StoryWeekDifficultNum'))
		end
		
		if not allowCountdown then 
        	allowCountdown = true;
			if songName == 'C354R' then
        	if haveDialogue then
        		runTimer('startDialogueend', 0.8);
        		haveDialogue = false
        	end
			end
        	return Function_Stop;
    	end
		return Function_Continue;
	end
end

function onTimerCompleted(tag, loops, loopsLeft)
	if tag == 'startDialogueend' then -- Timer completed, play dialogue
		--triggerEvent('dialogue.setSkin', 'myskin', ''); --'default' skin is active by default
		triggerEvent('startDialogue', 'dialogueend', 'breakfast'); --value1: dialogue file name, value2: music file name (can be left blank)
	end
end

--Uncomment this to