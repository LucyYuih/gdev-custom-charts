local function fix()
    if getProperty('gf.animation.curAnim.name') ~= 'sad' then return end
    if getProperty('gf.animation.curAnim.looped') ~= true then return end
    if getProperty('gf.stunned') == true then return end
    local speed = tonumber(getProperty('gfSpeed')) or 1
    local every = tonumber(getProperty('gf.danceEveryNumBeats')) or 1
    local n = math.floor(speed * every + 0.5)
    if n < 1 then n = 1 end
    if (curBeat or 0) % n ~= 0 then return end
    setProperty('gf.specialAnim', false)
    characterDance('gf')
end

function onBeatHit()
    pcall(fix)
end

function onCreatePost()
setObjectCamera('comboGroup')
end

function goodNoteHitPre()
setProperty('showComboNum',combo>8)
end
function opponentNoteHit(i,d)
callMethod('opponentStrums.members['..d..'].playAnim', {'static', true})
end