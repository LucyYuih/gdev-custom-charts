local DadX = 0
local DadY = 0
local BfX = 0
local BfY = 0

function onUpdate(elapsed)

  DadX = getMidpointX('dad') + 150 + getProperty('dad.cameraPosition[0]') + getProperty('opponentCameraOffset[0]')
  DadY = getMidpointY('dad') - 100 + getProperty('dad.cameraPosition[1]') + getProperty('opponentCameraOffset[1]')

  BfX = getMidpointX('boyfriend') - 100 - getProperty('boyfriend.cameraPosition[0]') + getProperty('boyfriendCameraOffset[0]')
  BfY = getMidpointY('boyfriend') - 100 + getProperty('boyfriend.cameraPosition[1]') + getProperty('boyfriendCameraOffset[1]')

  if mustHitSection == false then
    triggerEvent('Camera Follow Pos', DadX, DadY)
  else
    triggerEvent('Camera Follow Pos', BfX, BfY)
  end

  songPos = getSongPosition()

  currentBeat = (songPos/5000)*(curBpm/60)

  doTweenY('opponentmove', 'dad', -400 - 150*math.sin((currentBeat+12*12)*math.pi), 2)
end