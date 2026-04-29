// 1. LISTA DE OPÇÕES (Voices na posição 2)
opcoes = ["Master Volume", "Music", "Voices", "Tutorial", "Fullscreen", "Brightness", "Resolution", "VSync", "Back"];
opcoes_index = 0;
opcoes_tamanho = array_length(opcoes);

// 2. VALORES DE REFERÊNCIA
valores_volume = [0, 0.2, 0.4, 0.6, 0.8, 1.0]; 
valores_brilho = [0.2, 0.4, 0.6, 0.8, 1.0];     
resolucoes_w = [800, 1280, 1920]; 
resolucoes_h = [600, 720, 1080];  

// 3. INICIALIZAÇÃO DE SEGURANÇA (Globais)
if (!variable_global_exists("tela_cheia")) global.tela_cheia = false;
if (!variable_global_exists("res_index")) global.res_index = 1; 
if (!variable_global_exists("vol_index")) global.vol_index = 5;       
if (!variable_global_exists("vol_musica_index")) global.vol_musica_index = 5;
if (!variable_global_exists("vol_vozes_index")) global.vol_vozes_index = 5; 
if (!variable_global_exists("brilho_index")) global.brilho_index = 4; 
if (!variable_global_exists("vsync_ativo")) global.vsync_ativo = false;
if (!variable_global_exists("tutorial_habilitado")) global.tutorial_habilitado = true;

// 4. APLICAÇÃO INICIAL
global.volume = valores_volume[global.vol_index];
global.volume_musica = valores_volume[global.vol_musica_index];
global.volume_vozes = valores_volume[global.vol_vozes_index];
global.brilho = valores_brilho[global.brilho_index];

game_set_speed(60, gamespeed_fps);
display_reset(0, global.vsync_ativo);

// 5. ANIMAÇÃO
for (var i = 0; i < opcoes_tamanho; i++) {
    opcoes_escala[i] = 1; 
    opcoes_angulo[i] = 0; 
}
opcao_sair = -1;
anim_x = -800;