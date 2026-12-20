---- CALCULATIONS -----------------------
function shadowMoonUpdate()
	-- Outer shadow
	MOON.outer_shadow.elapsed_time = TIMER.moon_outer_shadow / (MOON.outer_shadow.duration / 3) % 3
	if flr(MOON.outer_shadow.elapsed_time) < 1 then
		-- f(x) = A + (B - A)*x
		MOON.outer_shadow.radius = MOON.outer_shadow.start_radius + (MOON.outer_shadow.end_radius - MOON.outer_shadow.start_radius) * MOON.outer_shadow.elapsed_time
	elseif flr(MOON.outer_shadow.elapsed_time) >= 1 and flr(MOON.outer_shadow.elapsed_time) <= 2 then
		MOON.outer_shadow.radius = MOON.outer_shadow.end_radius + (MOON.outer_shadow.start_radius - MOON.outer_shadow.end_radius) * (MOON.outer_shadow.elapsed_time - 1)
	end

	-- Inner shadow
	MOON.inner_shadow.elapsed_time = TIMER.moon_inner_shadow / (MOON.inner_shadow.duration / 3) % 3
	if flr(MOON.inner_shadow.elapsed_time) < 1 and flr(MOON.inner_shadow.elapsed_time) <= 2 then
		-- f(x) = A + (B - A)*x
		MOON.inner_shadow.radius = MOON.inner_shadow.start_radius + (MOON.inner_shadow.end_radius - MOON.inner_shadow.start_radius) * MOON.inner_shadow.elapsed_time
	elseif flr(MOON.inner_shadow.elapsed_time) >= 1 then
		MOON.inner_shadow.radius = MOON.inner_shadow.end_radius + (MOON.inner_shadow.start_radius - MOON.inner_shadow.end_radius) * (MOON.inner_shadow.elapsed_time - 1)
	end
end

function craterMoonUpdate()
	if TIMER.moon_crater == 0 then
		local craterX = flr(rnd(18) + 6)
		local craterY = flr(rnd(20) + 39)
		-- f(x) = 13 - x // f(7) = 13 - 7 = 6 (Grey) //  f(6) = 13 - 6 = 7 (White) in current color selection. (utilities.lua COLORS)
		sset(craterX, craterY, 13 - sget(craterX, craterY))

		TIMER.moon_crater = MOON.crater.duration
	end
end

function environmentUpdate()
	shadowMoonUpdate()
	craterMoonUpdate()
end

function starsUpdate()
end

-- to generate stars rewrite
-- function generateWall()
-- 	if #WALLS < GAME.max_walls then
-- 		local gap_position = (flr(rnd(11)) * 8) + 8
-- 		local bricks = { 0, 8, 16, 24, 32, 40, 48, 56, 64, 72, 80, 88, 96, 104, 112, 120, 128 }
-- 		for i = 0, 3 do
-- 			del(bricks, gap_position + (i * 8))
-- 		end
-- 		local wall = {
-- 			x = 128,
-- 			width = GAME.sprite_size,
-- 			gap_position = gap_position,
-- 			bricks = bricks,
-- 			-- Shared x and width for top and bottom wall
-- 			top_part = { y = WORLD.ceiling, height = gap_position },
-- 			bottom_part = { y = gap_position + GAME.wall_gap, height = WORLD.floor }
-- 		}
-- 		add(WALLS, wall)
-- 	end
-- end

---- DRAWING -----------------------

function starsDraw()
end
function moonDraw()
	if TIMER.moon_inner_shadow == 0 then
		TIMER.moon_inner_shadow = MOON.inner_shadow.duration
	end

	if TIMER.moon_outer_shadow == 0 then
		TIMER.moon_outer_shadow = MOON.outer_shadow.duration
	end

	fillp(0x95a6)
	circfill(MOON.outer_shadow.center_x, MOON.outer_shadow.center_y, MOON.outer_shadow.radius, COLORS.midnight)
	fillp(0xa5a5)
	circ(MOON.inner_shadow.center_x, MOON.inner_shadow.center_y, MOON.inner_shadow.radius, COLORS.black)
	-- change moon color on level difficutly
	fillp()
	-- reset

	-- Moon Sprite
	spr(64, 102, -6, 4, 4)
	pset(MOON.crater.x, MOON.crater.y, MOON.crater.color)
	-- rect(109, 1, 126, 21, COLORS.green)
end

function mainSceneDraw()
	local sky_gap = 90
	-- Sky Division
	rectfill(0, sky_gap, 127, sky_gap * 2, COLORS.midnight)

	fillp(0x8345)
	rectfill(0, sky_gap, 127, sky_gap + 6, 0x0F)
	fillp(0x1c2a)
	rectfill(0, sky_gap - 3, 127, sky_gap, 0xF0)

	fillp()

	moonDraw()
end