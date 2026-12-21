local PLAIN = {
    story = 'Story Mode', freeplay = 'Freeplay', charting = 'Charting Mode', bot = 'Autoplay',
    practice = 'Practice Mode', loading = 'Initialising song...', cutscene = 'In a Cutscene',
    gameOver = 'Game Over', deaths = 'Blueballed', paused = 'Paused', starting = 'Song Starting',
    health = 'Health', noScore = 'Score/Acc | Miss/Combo'
}
local SMALL = {
    story = 'Sᴛᴏʀʏ Mᴏᴅᴇ', freeplay = 'Fʀᴇᴇᴘʟᴀʏ', charting = 'Cʜᴀʀᴛɪɴɢ Mᴏᴅᴇ', bot = 'Aᴜᴛᴏᴘʟᴀʏ',
    practice = 'Pʀᴀᴄᴛɪᴄᴇ Mᴏᴅᴇ', loading = 'Iɴɪᴛɪᴀʟɪsɪɴɢ Sᴏɴɢ…', cutscene = 'Iɴ ᴀ Cᴜᴛsᴄᴇɴᴇ',
    gameOver = 'Gᴀᴍᴇ Oᴠᴇʀ', deaths = 'Bʟᴜᴇʙᴀʟʟᴇᴅ', paused = 'Pᴀᴜsᴇᴅ', starting = 'Sᴏɴɢ Sᴛᴀʀᴛɪɴɢ',
    health = 'Hᴇᴀʟᴛʜ', noScore = 'Sᴄᴏʀᴇ/Aᴄᴄ | Mɪss/Cᴏᴍʙᴏ'
}
local WEEKS = {
    galaxy = 'Kastimagina Ya', game = 'Kastimagina Ya', kastimagina = 'Kastimagina Ya',
    cona = 'Kalisa', underworld = 'Kalisa', cyber = 'Kalisa',
    newton = '???', destiny = '???', peace = '???'
}
local COUNTDOWN = {'3…', '2…', '1…', 'Go!'}
local sendRate = 1

local T = PLAIN
local active = false
local hideTimer, showCharting = false, true
local header, deathText, pauseText = '', '', ''
local countdownText = nil
local started, gameOver = false, false
local offset = 0
local lastKey = nil
local sinceSend = sendRate

local function setting(name, default)
    local v = getModSetting(name)
    if v == nil then return default end
    return v
end

local function send(details, state, icon, timed)
    local key = details .. '|' .. state .. '|' .. icon .. '|' .. tostring(timed)
    if key == lastKey then return end
    lastKey = key
    local left = nil
    if timed then left = math.max(0, songLength - getSongPosition() - offset) end
    changeDiscordPresence(details, state, icon, timed, left)
end

local function playingText()
    if getProperty('inCutscene') == true then return T.cutscene end
    if countdownText ~= nil then return countdownText end
    if not started then return T.loading end
    if showCharting and getPropertyFromClass('states.PlayState', 'chartingMode') then return T.charting end
    local hp = math.ceil((getProperty('health') or 1) * 50) .. '%'
    if botPlay then return T.bot .. ' | ' .. T.health .. ': ' .. hp end
    if practice then return T.practice .. ' | ' .. T.health .. ': ' .. hp end
    if score == 0 then return T.noScore .. ' | HP: ' .. hp end
    local acc = (math.floor((getProperty('ratingPercent') or 0) * 10000) / 100) .. '%'
    local fc = (misses == 0) and ratingFC or misses
    return score .. '/' .. acc .. ' | ' .. fc .. '/x' .. (getProperty('combo') or 0) .. ' | ' .. hp
end

local function refresh()
    if not active or gameOver then return end
    local icon = getProperty('dad.healthIcon') or ''
    if getProperty('inCutscene') == true then icon = 'incutscene' end
    send(pauseText .. header, playingText() .. deathText, icon, started and pauseText == '' and not hideTimer)
end

function onCreatePost()
    if changeDiscordPresence == nil or not getPropertyFromClass('backend.ClientPrefs', 'data.discordRPC') then
        close()
        return
    end
    setProperty('autoUpdateRPC', false)

    local song = songName:lower()
    if song == 'galaxymenu' then
        changeDiscordPresence('In the Menus', nil)
        close()
        return
    end
    active = true

    hideTimer = setting('hideTimer', hideTimer)
    showCharting = setting('showChartingMode', showCharting)
    if setting('customFont', false) then T = SMALL end

    if (deaths or 0) > 0 then deathText = ' | ' .. T.deaths .. ': ' .. deaths end
    local where = T.freeplay .. ': '
    if isStoryMode then
        where = T.story .. ': '
        if WEEKS[song] then where = where .. WEEKS[song] .. ' - ' end
    end
    header = where .. songName .. ' (' .. (getProperty('storyDifficultyText') or '') .. ')'
    if playbackRate ~= 1 then header = header .. ' x' .. playbackRate end
    refresh()
end

function onUpdatePost(elapsed)
    if not active then return end
    sinceSend = sinceSend + elapsed
    if sinceSend >= sendRate then
        sinceSend = 0
        refresh()
    end
end

function onCountdownTick(counter)
    if not active then return end
    if COUNTDOWN[counter + 1] then
        countdownText = T.starting .. ': ' .. COUNTDOWN[counter + 1]
        refresh()
    end
end

function onSongStart()
    if not active then return end
    offset = getPropertyFromClass('backend.ClientPrefs', 'data.noteOffset') or 0
    countdownText = nil
    started = true
    refresh()
end

function onEndSong()
    started = false
end

function onPause()
    if not active or gameOver then return end
    pauseText = '(' .. T.paused .. ') '
    refresh()
end

function onResume()
    if not active or gameOver then return end
    pauseText = ''
    refresh()
end

function onGameOver()
    if not active or gameOver then return end
    local state = T.gameOver
    if score ~= 0 then state = state .. ' | ' .. playingText() end
    gameOver = true
    deathText = ' | ' .. T.deaths .. ': ' .. ((deaths or 0) + 1)
    send(header, state .. deathText, 'gameover', false)
end
