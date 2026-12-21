local shadname = "light-wiggle"

	function onCreatePost()
		initLuaShader("light-wiggle")
		setSpriteShader('alleywaybroken', shadname)
	end

function onUpdate(elapsed)
	setShaderFloat('alleywaybroken', 'uWaveAmplitude', 0.08)
	setShaderFloat('alleywaybroken', 'uFrequency', 0.03)
	setShaderFloat('alleywaybroken', 'uSpeed', 0.1)
		end

function onUpdatePost(elapsed)
setShaderFloat('alleywaybroken', 'uTime', os.clock())
end