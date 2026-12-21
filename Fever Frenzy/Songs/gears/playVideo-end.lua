local allowCountdown = false
function onEndSong()
    if not allowCountdown and not seenCutscene then 
        startVideo('gearsEnding');
        allowCountdown = true;
     return Function_Stop;
     end
return Function_Continue;
end
