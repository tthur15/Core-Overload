#macro FULLSCREEN true
randomise()
draw_set_font(Font1)
window_set_fullscreen(FULLSCREEN)
global.waves = readJson("waves.json")
global.wave_atual = 1;

//show_debug_message($"!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!{gpu_get_depth()}")