if (!audio_is_playing(snd_tiro)) {
    var _som = audio_play_sound(snd_tiro, 1, false);
    audio_sound_pitch(_som, 0.7);
    audio_sound_gain(_som, 0.4, 0);
} 