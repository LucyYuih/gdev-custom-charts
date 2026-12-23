local originalGhostTappingValue = true;
function onCreate()
	originalGhostTappingValue = getPropertyFromClass('backend.ClientPrefs', 'data.ghostTapping');
	setPropertyFromClass('backend.ClientPrefs', 'data.ghostTapping', false);
end

function onDestroy()
	setPropertyFromClass('backend.ClientPrefs', 'data.ghostTapping', originalGhostTappingValue);
end