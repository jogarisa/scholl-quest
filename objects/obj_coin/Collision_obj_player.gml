// --- EVENTO COLLISION COM OBJ_PLAYER (Na Moeda) ---

// Adiciona 1 à variável 'moedas' do jogador que lhe tocou
other.moedas = other.moedas + 1;

// Destrói a moeda para ela desaparecer do mapa
instance_destroy();

audio_play_sound(snd_jump,1 ,false)