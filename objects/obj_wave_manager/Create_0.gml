wave_timer = 120;

aviso_recarga = (global.wave_atual > 1 && (global.wave_atual - 1) mod 4 == 0) ? 120 : 0;
aviso_y = 0;

if (!audio_is_playing(snd_music)) {
    var _mus = audio_play_sound(snd_music, 0, true);
    audio_sound_gain(_mus, 0.35, 0);
}

if(!variable_global_exists("wave_atual")){
	global.wave_atual = 1;
}

while(global.wave_atual>array_length(global.waves)){
	var _molde = global.waves[array_length(global.waves) - 2];
	var nova_lista = array_create(0);
	
	for(var i = 0; i < array_length(_molde.enemies); i+=2){
		array_push(nova_lista, _molde.enemies[i], _molde.enemies[i+1] + 2);
	}
	
	array_push(nova_lista, "Horse", 1);
	
	array_push(global.waves, {enemies: nova_lista});
}

spawnWave(global.wave_atual);