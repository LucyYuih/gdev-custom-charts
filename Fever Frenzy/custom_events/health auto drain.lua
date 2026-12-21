function onEvent(n,v1,v2)


	if name == 'health auto drain' then
         if value1 == 'on' then
           if getProperty('health') > 0.2 then
	setProperty('health', getProperty('health')-0.005);
		runTimer('drain', 0.1);
           end
		 end
	     if value1 == 'off' then
		  if getProperty('health') > 0.2 then
	setProperty('health', getProperty('health')-0.0000000000000000000000000000114514);
		runTimer('drain', 114514);
          end
         end
	end



end

