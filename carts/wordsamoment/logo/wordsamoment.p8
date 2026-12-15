pico-8 cartridge // http://www.pico-8.com
version 43
__lua__
poke(0x5f2d, 1)
-- GAME START -----------------------
DELTATIME = nil -- global delta time
-- maybe have dedicated TIMER tables later.
TIMER = setmetatable({}, { __index = function() return 0 end }) -- Clever countdown timer helper - https://lynn.github.io/blog/pico-timers/

DURATION = {
	letter_flip = 0.07,
	letter_flip_animation = 1
}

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
end

function _init()
	for name, time in pairs(TIMER) do
		TIMER[name] = 0
	end

	TIMER.letter_flip_animation = DURATION.letter_flip_animation
end

function _update60()
	calculateDeltaTime()
	calculateTimers()
end

function _draw()
	-- -- line(64, 0, 64, 127, 8)
	-- -- line(0, 64, 127, 64, 8)
	-- print("word", (128 / 2) - 14 / 2, 56, 7)
	-- -- local x = print("word")
	-- ?"samo"
	-- ?"ment"
	if TIMER.letter_flip_animation > 0 then
		printRandomWords()
	else
		printLogo()
	end

	-- ?x
end

function printRandomWords()
	if TIMER.letter_flip == 0 then
		cls(0)
		local random_char_1 = flr(rnd(24) + 100)
		local random_char_2 = flr(rnd(24) + 100)
		local random_char_3 = flr(rnd(24) + 100)
		local random_char_4 = flr(rnd(24) + 100)
		print(chr(random_char_1, random_char_2, random_char_3, random_char_4), (128 / 2) - 14 / 2, 56, 6)
		-- local x = print("word")
		?chr(random_char_2, random_char_3, random_char_4, random_char_1)
		?chr(random_char_3, random_char_4, random_char_1, random_char_2)
		TIMER.letter_flip = DURATION.letter_flip
	end
end

function printLogo()
	cls(0)
	print("word", (128 / 2) - 14 / 2, 56, 7)
	-- local x = print("word")
	?"samo"
	?"ment"
end

__gfx__
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00700700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00077000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00077000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00700700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
