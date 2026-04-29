// --- EVENTO ALARM 0 (Menu Principal) ---
switch(opcao_clicada) {
    case 0: // PLAY
        // 1. Para a música do menu antes de sair
        if (audio_is_playing(snd_musica_menu)) {
            audio_stop_sound(snd_musica_menu);
        }
        
        // 2. Toca a música da fase (snd_musica_jogo)
        // O volume é puxado da global global.volume_musica que configuramos nas opções
        var som_fase = audio_play_sound(snd_musica_jogo, 10, true);
        audio_sound_gain(som_fase, global.volume_musica, 0);

        // 3. Vai para a sala do jogo (Instantâneo como você pediu)
        room_goto(rm_fase1); 
    break;         
    
    case 1: // OPTIONS
        room_goto(Room_Opcoes); 
    break;   
    
    case 2: // CREDITS
        room_goto(Room_Creditos); 
    break; 
    
    case 3: // QUIT
        game_end(); 
    break;               
}