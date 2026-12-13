#macro FULLSCREEN true
randomise()
window_set_fullscreen(FULLSCREEN)
global.waves = readJson("waves.json")
global.wave_atual = 1;