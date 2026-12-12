function startMusic(song)
	if MUSIC.stopped then
		music(song, MUSIC.fade)
		MUSIC.stopped = false
	end
end

function stopMusic()
	if not MUSIC.stopped then
		music(-1, MUSIC.fade)
		MUSIC.stopped = true
	end
end