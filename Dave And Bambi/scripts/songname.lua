function onCreatePost()

makeLuaText('mark', songName..' '..difficultyName..' - Dave Engine (KE 1.2)') 
   setTextSize('mark',getTextSize('scoreTxt'))
   setObjectCamera('mark', 'hud')
   scaleObject('mark', 0.85,0.85)
    setProperty('mark.y',getProperty('scoreTxt.y'))
   addLuaText('mark') 
 
end