---- CALCULATIONS -----------------------

function environmentUpdate()
	starsUpdate()
	cloudsUpdate()
	shadowMoonUpdate()
	craterMoonUpdate()
end

function environmentInit()
	starsInit()
	cloudSpawn()
end

---- DRAWING -----------------------

-- local elapsedTime = (TIMER.ghost_particle_move_time / DURATION.ghost_particle_move_time) + 0.5
-- particle.y = GHOST.y + 6 + flr((elapsedTime % 2))

function mainSceneDraw()
	local sky_gap = 90
	local sky_color = COLORS.midnight

	if SCORE.count >= 100 then
		pal(COLORS.midnight, COLORS.plum, 0)
	end
	-- Sky Division
	rectfill(0, sky_gap, 127, sky_gap * 2, sky_color)

	fillp(0x8345)
	rectfill(0, sky_gap, 127, sky_gap + 6, 0x0F)
	fillp(0x1c2a)
	rectfill(0, sky_gap - 3, 127, sky_gap, 0xF0)

	fillp()

	starsDraw()
	-- cloudsDraw()
	moonDraw()
end