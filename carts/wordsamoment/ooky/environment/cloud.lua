function cloudSpawn()
	local x1 = 128
	local y1 = flr(rnd(20) + 30)

	add(CLOUDS, { x1 = x1, y1 = y1, x2 = x1 + flr(rnd(10) + 10), y2 = y1 + flr(rnd(10) + 5) })
end

function cloudsUpdate()
	CLOUDS[1].x1 -= 0.03
	CLOUDS[1].x2 -= 0.03

	if (CLOUDS[1].x2 < 0) then
		del(CLOUDS, CLOUDS[1])
		cloudSpawn()
	end
end

-- DRAWING
function cloudsDraw()
	fillp(0x8293)
	ovalfill(CLOUDS[1].x1, CLOUDS[1].y1, CLOUDS[1].x2, CLOUDS[1].y2, 0x60)
	-- fillp(0x8238)
	ovalfill(CLOUDS[1].x1 + 3, CLOUDS[1].y1 - 3, CLOUDS[1].x2 + 3, CLOUDS[1].y2 - 3, 0x60)
	-- fillp(0x8107)
	ovalfill(CLOUDS[1].x1 + 5, CLOUDS[1].y1 + 3, CLOUDS[1].x2 + 5, CLOUDS[1].y2 + 3, 0x60)
	fillp()
	-- ovalfill(CLOUDS[1].x1, CLOUDS[1].y1, CLOUDS[1].x2, (CLOUDS[1].y1 + CLOUDS[1].y2) / 1.5 COLORS.dark_grey)

	-- oval(CLOUDS[1].x1, CLOUDS[1].y1, CLOUDS[1].x2, CLOUDS[1].y2, COLORS.dark_grey)
end