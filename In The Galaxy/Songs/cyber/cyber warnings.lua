local CFG = {
    timeOffset = 0,
    easyOff    = true,
    set        = nil,
}

local IMG = 'galaxy/hud/'
local WARN = {
    {tag = 'cyberWarn1', normal = 'war',  hard = 'war1', t0 = 56629.213483146064, t1 = 60000},
    {tag = 'cyberWarn2', normal = 'war0', hard = 'war2', t0 = 132134.8314606745,  t1 = 136179.7752808992},
}
local X0, XEND, Y = -240, 10, 400
local SPEED = 5 * 120 / 1000
local FRAMES = {'cyberGT', 'cyberGB', 'cyberGL', 'cyberGR', 'cyberHT', 'cyberHB', 'cyberHL', 'cyberHR'}

local S = {ready = false, disabled = false, ordered = false, set = nil}

local function pickSet()
    if CFG.set == 'normal' or CFG.set == 'hard' then return CFG.set end
    local dn = (type(difficultyName) == 'string') and string.lower(difficultyName) or ''
    if dn == 'easy' or dn == 'normal' or dn == 'hard' then return dn end
    local d = tonumber(difficulty) or 1
    if d == 0 then return 'easy' elseif d == 1 then return 'normal' end
    return 'hard'
end

local function fixOrder()
    local low = nil
    for index, t in ipairs(FRAMES) do
        if luaSpriteExists(t) then
            local o = getObjectOrder(t)
            if type(o) == 'number' and o >= 0 and (low == nil or o < low) then low = o end
        end
    end
    if low == nil then return end
    for index, w in ipairs(WARN) do
        local o = getObjectOrder(w.tag)
        if type(o) == 'number' and o > low then setObjectOrder(w.tag, low) end
    end
end

local function create()
    S.set = pickSet()
    if S.set == 'easy' and CFG.easyOff then return end
    if S.set == 'easy' then S.set = 'normal' end
    for index, w in ipairs(WARN) do
        makeLuaSprite(w.tag, IMG .. w[S.set], X0, Y)
        setObjectCamera(w.tag, 'camHUD')
        setScrollFactor(w.tag, 0, 0)
        setProperty(w.tag .. '.antialiasing', true)
        setProperty(w.tag .. '.visible', false)
        addLuaSprite(w.tag, true)
        w.vis, w.x = false, X0
    end
    S.ready = true
end

local function update()
    if not S.ordered then fixOrder(); S.ordered = true end
    local p = getSongPosition() - CFG.timeOffset
    for index, w in ipairs(WARN) do
        local vis, x = false, X0
        if p <= w.t1 and p >= w.t0 then
            vis = true
            x = math.min(XEND, X0 + SPEED * (p - w.t0))
        end
        if w.vis ~= vis then
            if vis then fixOrder() end
            setProperty(w.tag .. '.visible', vis)
            w.vis = vis
        end
        if vis and w.x ~= x then setProperty(w.tag .. '.x', x); w.x = x end
    end
end

local function fail()
    if S.disabled then return end
    S.disabled = true
    for index, w in ipairs(WARN) do pcall(setProperty, w.tag .. '.visible', false) end
end

local strikes = {}
local function strike(key, ok)
    if ok then strikes[key] = 0; return end
    strikes[key] = (strikes[key] or 0) + 1
    if strikes[key] >= 30 then fail() end
end

function onCreatePost()
    if not pcall(create) then fail() end
end

function onUpdate(elapsed)
    if S.disabled or not S.ready then return end
    strike('update', pcall(update))
end
