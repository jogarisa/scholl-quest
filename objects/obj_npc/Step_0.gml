var mx = device_mouse_x_to_gui(0);
var my = device_mouse_y_to_gui(0);
var mouse_mexeu = (mx != mx_anterior || my != my_anterior);

// Seguranca para global de volume
if (!variable_global_exists("volume_vozes")) global.volume_vozes = 0.5;

// 1. INICIAR DIÁLOGO
if (estado_dialogo == 0) {
    if (keyboard_check_pressed(ord("E")) && distance_to_object(obj_player_normal) < 60) {
        estado_dialogo = 1;
        caractere_index = 0;
        texto_atual = "";
        texto_completo = texto_pergunta;
        
        if (asset_get_index("snd_menu") != -1) {
            var snd = audio_play_sound(snd_menu, 10, false);
            audio_sound_gain(snd, global.volume_vozes, 0); 
        }
    }
}

// 2. DIGITANDO O TEXTO
if (estado_dialogo == 1) {
    if (instance_exists(obj_player_normal)) obj_player_normal.hsp = 0;

    if (caractere_index < string_length(texto_completo)) {
        sprite_index = sprite_falando;
        caractere_index += velocidade_texto;
        texto_atual = string_copy(texto_completo, 1, floor(caractere_index));
        
        if (keyboard_check_pressed(vk_enter)) {
            caractere_index = string_length(texto_completo);
            texto_atual = texto_completo;
        }
    } else {
        sprite_index = sprite_parado;
        // Se acabamos de digitar um feedback, vamos para o timer de espera (Estado 3)
        if (texto_completo == texto_vitoria || texto_completo == texto_derrota) {
            estado_dialogo = 3;
            timer_feedback = 0; // Reseta o cronômetro
        } else {
            estado_dialogo = 2; // Era a pergunta, vai para as opções
        }
    }
}

// 3. SELECIONANDO RESPOSTA (Estado 2)
if (estado_dialogo == 2) {
    if (instance_exists(obj_player_normal)) obj_player_normal.hsp = 0;

    // Navegação Teclado
    if (keyboard_check_pressed(vk_up) || keyboard_check_pressed(ord("W"))) opcao_selecionada--;
    if (keyboard_check_pressed(vk_down) || keyboard_check_pressed(ord("S"))) opcao_selecionada++;
    
    // Navegação Mouse
    var guia_h = display_get_gui_height();
    var clicou_mouse = false;
    for (var i = 0; i < array_length(opcoes); i++) {
        var yy_opcao = guia_h - 120 + (i * 25);
        if (mx > 80 && mx < 400 && my > yy_opcao - 10 && my < yy_opcao + 15) {
            if (mouse_mexeu) opcao_selecionada = i;
            if (mouse_check_button_pressed(mb_left)) clicou_mouse = true;
        }
    }

    if (opcao_selecionada < 0) opcao_selecionada = array_length(opcoes) - 1;
    if (opcao_selecionada >= array_length(opcoes)) opcao_selecionada = 0;

    // Confirmar
    if (keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_space) || clicou_mouse) {
        caractere_index = 0;
        texto_atual = "";
        estado_dialogo = 1; 
        
        if (opcao_selecionada == opcao_correta) {
            texto_completo = texto_vitoria;
            if (instance_exists(obj_victory_1_2f)) {
                with(obj_victory_1_2f) { visible = true; image_speed = 1; }
            }
        } else {
            texto_completo = texto_derrota;
        }
    }
}

// 4. ESPERANDO PARA FECHAR (Estado 3)
if (estado_dialogo == 3) {
    if (instance_exists(obj_player_normal)) obj_player_normal.hsp = 0;
    
    timer_feedback++;
    if (timer_feedback >= tempo_espera_feedback) {
        estado_dialogo = 0; // Finalmente fecha o diálogo
    }
}

mx_anterior = mx;
my_anterior = my;