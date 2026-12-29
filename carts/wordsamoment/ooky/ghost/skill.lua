------ skill.lua -----------------------
---- CALCULATIONS -----------------------
function ghostInvisibleSkillUpdate()
	if TIMER.ghost_invisible_cooldown == 0 then
		if btnp(🅾️) then
			sfx(2)
			TIMER.ghost_invisible = DURATION.ghost_invisible
			GHOST.invisible = true
			TIMER.ghost_invisible_cooldown = DURATION.ghost_invisible_cooldown + DURATION.ghost_invisible
		end
	end

	if TIMER.ghost_invisible == 0 then
		sfx(-2)
		GHOST.invisible = false
	end
end

---- DRAWING -----------------------
function ghostInvisibleSkillIconDraw()
	palt(COLORS.jade, true)
	palt(COLORS.black, false)
	if MODE.game_over then
		spr(10, 2, 110, 2, 2)
	else
		if TIMER.skill_icon_animation == 0 then
			TIMER.skill_icon_animation = DURATION.skill_icon_animation
			GHOST_SKILL.icon_y_offset = 1 - GHOST_SKILL.icon_y_offset
		end

		local elapsedTime = TIMER.ghost_invisible_cooldown / DURATION.ghost_invisible_cooldown
		local skillHeight = 0 + (2 - 0) * elapsedTime
		-- 2 is the total height needed to draw the full icon sprite (it's 2 sprites)

		local elapsedTimeInUse = TIMER.ghost_invisible / DURATION.ghost_invisible
		local skillHeightInUse = 2 + (0 - 2) * elapsedTimeInUse

		if TIMER.ghost_invisible_cooldown == 0 then
			spr(12, 2, 110 - GHOST_SKILL.icon_y_offset, 2, 2)
		elseif GHOST.invisible then
			spr(12, 2, 110, 2, 2)
			rrect(2, 110, 16, 16, 1, COLORS.green)
			-- top left corner dots
			pset(4, 112, COLORS.green)
			pset(4, 114, COLORS.green)
			pset(6, 112, COLORS.green)

			-- top right corner dots
			pset(13, 112, COLORS.green)
			pset(15, 112, COLORS.green)
			pset(15, 114, COLORS.green)

			-- bottom left corner dots
			pset(4, 121, COLORS.green)
			pset(4, 123, COLORS.green)
			pset(6, 123, COLORS.green)

			-- bottom right corner dots
			pset(15, 121, COLORS.green)
			pset(13, 123, COLORS.green)
			pset(15, 123, COLORS.green)

			spr(10, 2, 110, 2, skillHeightInUse)
		else
			spr(12, 2, 110, 2, 2)
			spr(10, 2, 110, 2, skillHeight)
		end
	end
	palt(COLORS.jade, false)
	palt(COLORS.black, true)
end