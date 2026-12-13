if (state == 1) {
	alpha += (1 / (game_get_speed(gamespeed_fps)))
	if (alpha >= 1) {
		room_goto(_room)
		state = 2
	}
}
else if (state == 2) {
	alpha -= (1 / (game_get_speed(gamespeed_fps)))
	if (alpha <= 0) {
		room_goto(_room)
		state = 0
	}
}