if (os_is_paused() || window_get_width() <= 0) exit;
anim_x = lerp(anim_x, 0, 0.1);

if (opcao_sair != -1) {
    for (var i = 0; i < opcoes_tamanho; i++) {
        opcoes_escala[i] = lerp(opcoes_escala[i], 1, 0.15); 
    }
    exit; 
}

// 2. INPUTS
var key_up    = keyboard_check_pressed(vk_up)    || keyboard_check_pressed(ord("W"));
var key_down  = keyboard_check_pressed(vk_down)  || keyboard_check_pressed(ord("S"));
var key_left  = keyboard_check_pressed(vk_left)  || keyboard_check_pressed(ord("A"));
var key_right = keyboard_check_pressed(vk_right) || keyboard_check_pressed(ord("D"));
var key_enter = keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_space);
var key_esc   = keyboard_check_pressed(vk_escape);

var mouse_x_gui = device_mouse_x_to_gui(0);
var mouse_y_gui = device_mouse_y_to_gui(0);
var mouse_click_esq = mouse_check_button_pressed(mb_left);
var mouse_click_dir = mouse_check_button_pressed(mb_right);

var meio_x = display_get_gui_width() / 2;
var meio_y = display_get_gui_height() / 2;
var espaco = 50;

if (key_esc) { opcoes_index = 8; key_enter = true; }

// 3. SELEÇÃO E MOUSE
var mouse_na_opcao = -1;
for (var i = 0; i < opcoes_tamanho; i++) {
    var pos_y = meio_y + (i * espaco) - 50;
    opcoes_escala[i] = lerp(opcoes_escala[i], 1, 0.1);

    if (opcoes_index == i) {
        opcoes_angulo[i] = dsin(current_time * 0.3 + (i * 90)) * 4; 
    } else {
        opcoes_angulo[i] = lerp(opcoes_angulo[i], 0, 0.2);
    }

    if (point_in_rectangle(mouse_x_gui, mouse_y_gui, meio_x - 250, pos_y - 15, meio_x + 250, pos_y + 15)) {
        mouse_na_opcao = i;
        if (opcoes_index != i) {
            opcoes_index = i;
            if (asset_get_index("snd_menu") != -1) audio_play_sound(snd_menu, 1, false);
        }
    }
}

if (key_up || key_down) {
    opcoes_index += (key_down - key_up);
    if (opcoes_index < 0) opcoes_index = opcoes_tamanho - 1;
    if (opcoes_index >= opcoes_tamanho) opcoes_index = 0;
    if (asset_get_index("snd_menu") != -1) audio_play_sound(snd_menu, 1, false);
}

// 4. LÓGICA DE ALTERAR VALORES (COM LOOPING)
var dir = (key_right - key_left);
if (mouse_na_opcao == opcoes_index) {
    if (mouse_click_esq) dir = 1;
    if (mouse_click_dir) dir = -1;
}

if (dir != 0) {
    if (opcoes_index == 0 || opcoes_index == 1 || opcoes_index == 2 || opcoes_index == 5 || opcoes_index == 6) {
        opcoes_escala[opcoes_index] = 1.3;
        if (asset_get_index("snd_menu") != -1) audio_play_sound(snd_menu, 1, false);

        switch(opcoes_index) {
            case 0: // Master
                global.vol_index += dir;
                if (global.vol_index > 5) global.vol_index = 0;
                if (global.vol_index < 0) global.vol_index = 5;
                global.volume = valores_volume[global.vol_index];
                audio_master_gain(global.volume);
                break;
            case 1: // Music
                global.vol_musica_index += dir;
                if (global.vol_musica_index > 5) global.vol_musica_index = 0;
                if (global.vol_musica_index < 0) global.vol_musica_index = 5;
                global.volume_musica = valores_volume[global.vol_musica_index];
                var m_som = asset_get_index("snd_musica_menu");
                if (m_som != -1 && audio_is_playing(m_som)) audio_sound_gain(m_som, global.volume_musica, 0);
                break;
            case 2: // Voices
                global.vol_vozes_index += dir;
                if (global.vol_vozes_index > 5) global.vol_vozes_index = 0;
                if (global.vol_vozes_index < 0) global.vol_vozes_index = 5;
                global.volume_vozes = valores_volume[global.vol_vozes_index];
                var v_som = asset_get_index("snd_dublagem_npc");
                if (v_som != -1) {
                    audio_stop_sound(v_som);
                    var t_snd = audio_play_sound(v_som, 10, false);
                    audio_sound_gain(t_snd, global.volume_vozes, 0);
                }
                break;
            case 5: // Brightness
                global.brilho_index += dir;
                if (global.brilho_index > 4) global.brilho_index = 0;
                if (global.brilho_index < 0) global.brilho_index = 4;
                global.brilho = valores_brilho[global.brilho_index];
                break;
            case 6: // Resolution
                global.res_index += dir;
                if (global.res_index > 2) global.res_index = 0;
                if (global.res_index < 0) global.res_index = 2;
                window_set_size(resolucoes_w[global.res_index], resolucoes_h[global.res_index]);
                if (surface_exists(application_surface)) surface_resize(application_surface, resolucoes_w[global.res_index], resolucoes_h[global.res_index]);
                display_set_gui_size(resolucoes_w[global.res_index], resolucoes_h[global.res_index]);
                break;
        }
    }
}

// 5. CONFIRMAÇÃO (TOGGLES E SAÍDA)
if (key_enter || (mouse_click_esq && mouse_na_opcao == opcoes_index)) {
    if (opcoes_index == 3 || opcoes_index == 4 || opcoes_index == 7 || opcoes_index == 8) {
        opcoes_escala[opcoes_index] = 1.6;
        if (asset_get_index("snd_menu_1") != -1) audio_play_sound(snd_menu_1, 1, false);
        
        switch(opcoes_index) {
            case 3: global.tutorial_habilitado = !global.tutorial_habilitado; break;
            case 4: global.tela_cheia = !global.tela_cheia; window_set_fullscreen(global.tela_cheia); break;
            case 7: global.vsync_ativo = !global.vsync_ativo; display_reset(0, global.vsync_ativo); break;
            case 8:
                ini_open("config.ini");
                ini_write_real("Audio", "Volume", global.vol_index);
                ini_write_real("Audio", "Musica", global.vol_musica_index);
                ini_write_real("Audio", "Vozes", global.vol_vozes_index);
                ini_write_real("Video", "TelaCheia", global.tela_cheia);
                ini_write_real("Video", "Brilho", global.brilho_index);
                ini_write_real("Video", "Resolucao", global.res_index);
                ini_write_real("Video", "VSync", global.vsync_ativo);
                ini_write_real("Gameplay", "Tutorial", global.tutorial_habilitado);
                ini_close();
                opcao_sair = 8; alarm[1] = 15;
                break;
        }
    }
}