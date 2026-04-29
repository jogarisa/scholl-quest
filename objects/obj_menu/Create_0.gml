// --- EVENTO CREATE (Menu Principal) ---

// 1. CARREGA AS CONFIGURAÇÕES SALVAS
ini_open("config.ini");
global.vol_index = ini_read_real("Audio", "Volume", 5);
global.vol_musica_index = ini_read_real("Audio", "Musica", 5);
global.tela_cheia = ini_read_real("Video", "TelaCheia", 0);
global.brilho_index = ini_read_real("Video", "Brilho", 4);
global.res_index = ini_read_real("Video", "Resolucao", 1);
global.vsync_ativo = ini_read_real("Video", "VSync", 0);
global.tutorial_habilitado = ini_read_real("Gameplay", "Tutorial", 1); 
ini_close();

global.tutorial_visto = false; 

// 2. VALORES PARA APLICAÇÃO
var valores_volume = [0, 0.2, 0.4, 0.6, 0.8, 1.0]; 
var valores_brilho = [0.2, 0.4, 0.6, 0.8, 1.0];
var resolucoes_w = [800, 1280, 1920]; 
var resolucoes_h = [600, 720, 1080];

global.vol_index = clamp(global.vol_index, 0, array_length(valores_volume)-1);
global.vol_musica_index = clamp(global.vol_musica_index, 0, array_length(valores_volume)-1);
global.brilho_index = clamp(global.brilho_index, 0, array_length(valores_brilho)-1);
global.res_index = clamp(global.res_index, 0, array_length(resolucoes_w)-1);

global.volume = valores_volume[global.vol_index];
global.volume_musica = valores_volume[global.vol_musica_index];
global.brilho = valores_brilho[global.brilho_index];

audio_master_gain(global.volume);
window_set_fullscreen(global.tela_cheia);
window_set_size(resolucoes_w[global.res_index], resolucoes_h[global.res_index]);
surface_resize(application_surface, resolucoes_w[global.res_index], resolucoes_h[global.res_index]);
display_reset(0, global.vsync_ativo);
game_set_speed(60, gamespeed_fps);

// 3. MENU
menu[0] = "Play";
menu[1] = "Options";
menu[2] = "Credits";
menu[3] = "Quit";
menu_index = 0; 
menu_tamanho = array_length(menu);

for (var i = 0; i < menu_tamanho; i++) {
    menu_escala[i] = 1; 
    menu_angulo[i] = 0; 
}
opcao_clicada = -1; 

// --- VARIÁVEIS DE ANIMAÇÃO ---
anim_x = -800; // Começa fora da tela à esquerda

if (!audio_is_playing(snd_musica_menu)) {
    audio_play_sound(snd_musica_menu, 10, true);
    audio_sound_gain(snd_musica_menu, global.volume_musica, 0);
}