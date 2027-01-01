---- GLOBAL VARIABLES -----------------------

-- ORIGINAL PALLETE
-- COLORS = { black = 0, dark_blue = 1, dark_puple = 2, dark_green = 3, brown = 4, dark_gray = 5, gray = 6, white = 7, red = 8, orange = 9, yellow = 10, green = 11, blue = 12, indigo = 13, pink = 14, peach = 15 }

-- CUSTOM PALLETE
-- https://nerdyteachers.com/PICO-8/Palette/?c=WzAsMjcsMiwzLDIxLDUsNiw3LDE4LDI5LDE5LDExLDE2LDI2LDE0LDE3XQ==
poke(0x5f2e, 1)
pal({ [0] = 0, -5, 2, 3, -11, 5, 6, 7, -14, -9, -13, 11, -16, 13, 14, -15 }, 1)
COLORS = {
	black = 0, jade = 1, dark_purple = 2, dark_green = 3, eggplant = 4, dark_grey = 5, light_grey = 6, white = 7, plum = 8, lemon = 9, forest = 10, green = 11, onyx = 12, indigo = 13, pink = 14, midnight = 15
}

DELTATIME = nil -- global delta time
-- maybe have dedicated TIMER tables later.
TIMER = setmetatable({}, { __index = function() return 0 end }) -- Clever countdown timer helper - https://lynn.github.io/blog/pico-timers/

---- SETUP CALCULATIONS -----------------------
function calculateDeltaTime()
	if (DELTATIME == nil) then
		DELTATIME = 1 / stat(8)
		-- stat(8) = Target FPS in PICO8
	end
end

function calculateTimers()
	for name, time in pairs(TIMER) do
		TIMER[name] = max(0, time - DELTATIME)
		-- minus DELTATIME let's you write seconds as 1 not as 60
		-- added "- DELTATIME" compared to lynn's to achieve this.
	end

	for name, time in pairs(WAM.TIMER) do
		WAM.TIMER[name] = max(0, time - DELTATIME)
	end
end

-- UTILITIES -----------------------
PRINT = {
	-- redo this by hand.
	-- first make it separate for normal and big
	-- then maybe combine
	-- https://pico-8.fandom.com/wiki/Centering_Text
	-- 		textlabel="this is some cool text!!!"

	-- function hcenter(s)
	--   -- screen center minus the
	--   -- string length times the
	--   -- pixels in a char's width,
	--   -- cut in half
	--   return 64-#s*2
	-- return 61 for y
	-- end

	inCenter = function(self, text, y, style)
		local styles = {
			normal = { code = "\fb", h = 5 },
			big = { code = "\f0\^w\^t\^x5\^obff", h = 10 }
		}

		local s = styles[style] or styles.normal
		local str = s.code .. text

		-- measure off-screen; print returns the x after the last glyph
		local w = print(str, 0, -500) - 1
		-- -1 drops the trailing gap

		print(str, 64 - w / 2, y - s.h / 2)
	end,

	score = function(self, text, height)
		local text_style = "\f0\^w\^t\^x5\^obff"
		local glyph_width = 8
		local glyph_height = 12
		print(text_style .. text, 5, height - (glyph_height / 2), color)
	end,

	log = function(self, text)
		print(text, COLORS.green)
		-- one normal letter = 4 px len
	end
}

MATH = {
	getPointOnCircle = function(circleOriginX, circleOriginY, circleRadius, angle)
		local point = { x = nil, y = nil }
		point.x = circleOriginX + circleRadius * cos(angle / 360)
		point.y = circleOriginY + circleRadius * sin(angle / 360)
		return point
	end
}

TEXT = {
	style = { unfocused = "\f3\^offf", focused = "\fb\^oaff", default = "\fb\^o0ff" }
}

function resetTimer(timer)
	if TIMER[timer] == 0 then
		TIMER[timer] = DURATION[timer]
	end
end