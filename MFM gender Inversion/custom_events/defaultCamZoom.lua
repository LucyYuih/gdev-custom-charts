local def = 0.9

function onCreate()
  def = getProperty('defaultCamZoom')
end

function onEvent(n,v1,v2)
  if n == 'defaultCamZoom' then
    setProperty('defaultCamZoom', v1)
  end
  if v1 == '' or v1 == '0' then
    setProperty('defaultCamZoom', def)
  end
end