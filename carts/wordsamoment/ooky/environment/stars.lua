function starsInit()
	for i = 0, 3, 1 do
		add(STARS, { x = flr(rnd(70) + 20), y = flr(rnd(20) + 2), random_r = rnd(100) / 100 })
	end
	TIMER.star_spawn_time = DURATION.star_spawn_time
	TIMER.star_radius_time = DURATION.star_radius_time
	TIMER.star_color_time = DURATION.star_color_time
end

function starsUpdate()
	if TIMER.star_spawn_time == 0 then
		add(STARS, { x = flr(rnd(70) + 20), y = flr(rnd(20) + 2), random_r = rnd(100) / 100 })
		TIMER.star_spawn_time = DURATION.star_spawn_time
	end
	if #STARS > WORLD.max_stars then
		del(STARS, STARS[1])
	end

	-- if TIMER.star_radius_time == 0 then
	-- 	TIMER.star_radius_time = DURATION.star_radius_time
	-- end

	if TIMER.star_color_time == 0 then
		TIMER.star_color_time = DURATION.star_color_time
	end
end

-- DRAWING
function starsDraw()
	local elapsedRadiusTime = (TIMER.star_radius_time / DURATION.star_radius_time)
	local elapsedColorTime = (TIMER.star_color_time / DURATION.star_color_time)
	for star in all(STARS) do
		local radius = flr((elapsedRadiusTime + star.random_r) % 2)
		-- local color = flr((elapsedColorTime + star.random_r) % 2)
		local random_color = flr(elapsedColorTime % #WORLD.star_palette) + flr(rnd(3)) + 1
		printh("flr((elapsedColorTime * #WORLD.star_palette) % #WORLD.star_palette) + 1: " .. flr((elapsedColorTime * #WORLD.star_palette) % #WORLD.star_palette) + 1)
		printh("elapsedColorTime * #WORLD.star_palette: " .. elapsedColorTime * #WORLD.star_palette)
		printh("elapsedColorTime: " .. elapsedColorTime)
		circ(star.x, star.y, 2, WORLD.star_palette[random_color])
	end
end