local shadname = "wiggle"

	function onCreatePost()
		initLuaShader("wiggle")
		setSpriteShader('painting', shadname)
	end

function onUpdate(elapsed)
	setShaderFloat('painting', 'uWaveAmplitude', 0.03)
	setShaderFloat('painting', 'uFrequency', 0.2)
	setShaderFloat('painting', 'uSpeed', 0.8)
		end

function onUpdatePost(elapsed)
setShaderFloat('painting', 'uTime', os.clock())
end