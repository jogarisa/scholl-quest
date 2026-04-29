// --- EVENTO ALARM 0 (obj_menu) ---
var som_fase = asset_get_index("snd_musica_jogo");

if (som_fase != -1) {
    if (!audio_is_playing(som_fase)) {
        var tocar = audio_play_sound(som_fase, 10, true);
        audio_sound_gain(tocar, global.volume_musica, 0);
    }
}

room_goto(Room1); // Ou o nome da sua sala de jogo