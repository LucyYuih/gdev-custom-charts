local maxScore = 100000

local noBotScore = false
local toralScore = 0
local noteScore = 0
local totalPlayableWSustainNotes = 0
local totalPlayableNSustainNotes = 0

function onStartCountdown()
	for i = 0, getProperty('unspawnNotes.length') do
		if getPropertyFromGroup('unspawnNotes', i, 'mustPress') and not getPropertyFromGroup('unspawnNotes', i, 'ignoreNote') then
			if not getPropertyFromGroup('unspawnNotes', i, 'isSustainNote') and not getPropertyFromGroup('unspawnNotes', i, 'ignoreNote') then
			    totalPlayableNSustainNotes = totalPlayableNSustainNotes + 1;
			end
			totalPlayableWSustainNotes = totalPlayableWSustainNotes + 1;
			noteNum = totalPlayableNSustainNotes
		end
	end
	noteScore = math.ceil(maxScore/noteNum)
end

function goodNoteHit(id, noteData, noteType, isSustainNote)
	if botPlay then
		if not noBotScore then
			addSongScore(id)
		end
	else
		addSongScore(id)
	end
end

function onUpdatePost()
	setProperty('songScore', toralScore)
end

function addSongScore(id)
 if songName == 'Bazinga' or songName == 'Peastep' or songName == 'Eros' or songName == 'Down-Horrendous' or songName == 'Star-Baby' or songName == 'Last-Meow' or songName == 'Prayer' or songName == 'Bad-Nun' or songName == 'Mako' or songName == 'VIM' or songName == 'Retribution' or songName == 'Honey' or songName == 'Bunnii' or songName == 'Throw-It-Back' or songName == 'Mild' or songName == 'Spice' or songName == 'Party-Crasher' or songName == 'Ur-girl' or songName == 'Preparation' or songName == 'C354R' or songName == 'Gears' or songName == 'Tranquility' or songName == 'Princess' or songName == 'Bloom' or songName == 'Hallow' or songName == 'SOUL' or songName == 'Dead-Mans-Melody' or songName == 'Grando' then
	if getPropertyFromGroup('notes', id, 'rating') == 'sick' then
		toralScore = toralScore + (noteScore*2)
	elseif getPropertyFromGroup('notes', id, 'rating') == 'good' then
		toralScore = toralScore + (noteScore/1.75*2)
	elseif getPropertyFromGroup('notes', id, 'rating') == 'bad' then
		toralScore = toralScore + (noteScore/3.5*2)
	elseif getPropertyFromGroup('notes', id, 'rating') == 'shit' then
		toralScore = toralScore + (noteScore/7.0*2)
	elseif getPropertyFromGroup('notes', id, 'rating') == 'miss' then
		addscore(-150)
	end
 elseif songName == 'Crucify' then
    if getPropertyFromGroup('notes', id, 'rating') == 'sick' then
		toralScore = toralScore + (noteScore*1.92)
	elseif getPropertyFromGroup('notes', id, 'rating') == 'good' then
		toralScore = toralScore + (noteScore/1.75*1.92)
	elseif getPropertyFromGroup('notes', id, 'rating') == 'bad' then
		toralScore = toralScore + (noteScore/3.5*1.92)
	elseif getPropertyFromGroup('notes', id, 'rating') == 'shit' then
		toralScore = toralScore + (noteScore/7.0*1.92)
	elseif getPropertyFromGroup('notes', id, 'rating') == 'miss' then
		addscore(-150)
	end
 elseif songName == 'Loaded' then
 if getPropertyFromGroup('notes', id, 'rating') == 'sick' then
		toralScore = toralScore + (noteScore*2*1.47)
	elseif getPropertyFromGroup('notes', id, 'rating') == 'good' then
		toralScore = toralScore + (noteScore/1.75*2*1.47)
	elseif getPropertyFromGroup('notes', id, 'rating') == 'bad' then
		toralScore = toralScore + (noteScore/3.5*2*1.47)
	elseif getPropertyFromGroup('notes', id, 'rating') == 'shit' then
		toralScore = toralScore + (noteScore/7.0*2*1.47)
	elseif getPropertyFromGroup('notes', id, 'rating') == 'miss' then
		addscore(-150)
	end
 elseif songName == 'Crack' then
    if getPropertyFromGroup('notes', id, 'rating') == 'sick' then
		toralScore = toralScore + (noteScore*1.97)
	elseif getPropertyFromGroup('notes', id, 'rating') == 'good' then
		toralScore = toralScore + (noteScore/1.75*1.97)
	elseif getPropertyFromGroup('notes', id, 'rating') == 'bad' then
		toralScore = toralScore + (noteScore/3.5*1.97)
	elseif getPropertyFromGroup('notes', id, 'rating') == 'shit' then
		toralScore = toralScore + (noteScore/7.0*1.97)
	elseif getPropertyFromGroup('notes', id, 'rating') == 'miss' then
		addscore(-150)
	end
 elseif songName == 'Eclipse' then
    if getPropertyFromGroup('notes', id, 'rating') == 'sick' then
		toralScore = toralScore + (noteScore*1.985)
	elseif getPropertyFromGroup('notes', id, 'rating') == 'good' then
		toralScore = toralScore + (noteScore/1.75*1.985)
	elseif getPropertyFromGroup('notes', id, 'rating') == 'bad' then
		toralScore = toralScore + (noteScore/3.5*1.985)
	elseif getPropertyFromGroup('notes', id, 'rating') == 'shit' then
		toralScore = toralScore + (noteScore/7.0*1.985)
	elseif getPropertyFromGroup('notes', id, 'rating') == 'miss' then
		addscore(-150)
	end
 else
    if getPropertyFromGroup('notes', id, 'rating') == 'sick' then
		toralScore = toralScore + noteScore
	elseif getPropertyFromGroup('notes', id, 'rating') == 'good' then
		toralScore = toralScore + (noteScore/1.75)
	elseif getPropertyFromGroup('notes', id, 'rating') == 'bad' then
		toralScore = toralScore + (noteScore/3.5)
	elseif getPropertyFromGroup('notes', id, 'rating') == 'shit' then
		toralScore = toralScore + (noteScore/7.0)
	elseif getPropertyFromGroup('notes', id, 'rating') == 'miss' then
		addscore(-150)
	end
 end
end

