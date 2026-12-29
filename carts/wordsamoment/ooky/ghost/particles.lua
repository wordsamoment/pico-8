------ particles.lua -----------------------
---- GHOST PARTICLE CALCULATIONS -----------------------

function ghostParticlesSpawn(ghost_x)
	if TIMER.ghost_particle_spawn_time == 0 then
		add(GHOST_PARTICLES, { x = ghost_x, y = GHOST.y + 6, speed = 0.1, life = 40 })
		TIMER.ghost_particle_spawn_time = DURATION.ghost_particle_spawn_time
	end
end

function ghostParticlesMove()
	resetTimer("ghost_particle_move_time")
	local elapsedTime = (TIMER.ghost_particle_move_time / DURATION.ghost_particle_move_time) + 0.5
	-- +0.5 to produce values between 1.5 and 0.5. flr() then maps that to 1 or 0. Useful later for % 2

	for particle in all(GHOST_PARTICLES) do
		particle.x -= particle.speed
		particle.y = GHOST.y + 6 + flr((elapsedTime % 2))
		particle.life -= 1
		if particle.life == 0 then
			del(GHOST_PARTICLES, particle)
		end
	end
end

---- DRAWING -----------------------
function ghostParticlesDraw(ghost_x, ghost_y)
	for particle in all(GHOST_PARTICLES) do
		pset(particle.x, particle.y, ghostGetCurrentColor(ghost_x, ghost_y))
	end
end