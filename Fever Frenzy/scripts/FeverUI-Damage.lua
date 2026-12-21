--Created by RedOllie

--Changing this variable will change the damage
--Normally, variable Health increases by 0.023 when BF sings
local sickDamage = 0
local goodDamage = 0
local badDamage = 0.04
local shitDamage = 0.08
local missDamage = 0.12

function noteMiss()
    health = getProperty('health')
    setProperty('health', health - missDamage);
end

function goodNoteHit(id, dir, type, sustain)
	songMisses = getProperty('songMisses')
	health = getProperty('health')
	if not sustain then
	 if getProperty('health') >= 1.0 then
	    if getPropertyFromGroup('notes', id, 'rating') == 'sick' then
			setProperty('health', health-sickDamage/2)
	    elseif getPropertyFromGroup('notes', id, 'rating') == 'good' then
			setProperty('health', health-goodDamage/2)
	    elseif getPropertyFromGroup('notes', id, 'rating') == 'bad' then
			setProperty('health', health-badDamage/2)
	    elseif getPropertyFromGroup('notes', id, 'rating') == 'shit' then
			setProperty('health', health-shitDamage/2)
			--setProperty('songMisses', songMisses+1)
	    end
	 end
	 if getProperty('health') < 1.0 then
	    if getPropertyFromGroup('notes', id, 'rating') == 'sick' then
			setProperty('health', health-sickDamage)
	    elseif getPropertyFromGroup('notes', id, 'rating') == 'good' then
			setProperty('health', health-goodDamage)
	    elseif getPropertyFromGroup('notes', id, 'rating') == 'bad' then
			setProperty('health', health-badDamage)
	    elseif getPropertyFromGroup('notes', id, 'rating') == 'shit' then
			setProperty('health', health-shitDamage)
			--setProperty('songMisses', songMisses+1)
	    end
	 end
	end
end
