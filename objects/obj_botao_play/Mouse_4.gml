global.wave_atual = 1;
global.energia_max = 5;
global.energia = global.energia_max;
global.sobrecarga = false;

global.atkSpd = 1;
global.tiro_triplo = false;
global.tiro_perfurante = 0;
global.ricochete = 0;

audio_play_sound(snd_botao, 2, false);

room_goto(Room1);