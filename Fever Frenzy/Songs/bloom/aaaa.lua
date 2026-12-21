local shadname = "stridentCrisisWavy"

	function onCreatePost()
		initLuaShader("stridentCrisisWavye")
		setSpriteShader('princessClocks', shadname)
	end

function onUpdate(elapsed)
	setShaderFloat('princessClocks', 'uWaveAmplitude', 0.08)
	setShaderFloat('princessClocks', 'uFrequency', 0.03)
	setShaderFloat('princessClocks', 'uSpeed', 0.1)
		end

function onUpdatePost(elapsed)
setShaderFloat('princessClocks', 'uTime', os.clock())
end