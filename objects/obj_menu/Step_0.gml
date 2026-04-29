// --- EVENTO STEP (Menu Principal) ---

// 1. ANIMAÇÃO DE ENTRADA (Desliza da esquerda para o centro)
anim_x = lerp(anim_x, 0, 0.1);

if (opcao_clicada != -1) {
    for (var i = 0; i < menu_tamanho; i++) {
        menu_escala[i] = lerp(menu_escala[i], 1, 0.15); 
    }
    exit; 
}

var key_up = keyboard_check_pressed(vk_up) || keyboard_check_pressed(ord("W"));
var key_down = keyboard_check_pressed(vk_down) || keyboard_check_pressed(ord("S"));
var key_enter = keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_space);

var mouse_x_gui = device_mouse_x_to_gui(0);
var mouse_y_gui = device_mouse_y_to_gui(0);
var mouse_click = mouse_check_button_pressed(mb_left);

var meio_x = display_get_gui_width() / 2;
var meio_y = display_get_gui_height() / 2;
var espacamento = 50;

var indice_antigo = menu_index; 

for (var i = 0; i < menu_tamanho; i++) {
    var pos_y = meio_y + (i * espacamento);
    menu_escala[i] = lerp(menu_escala[i], 1, 0.1);

    // Ajuste da colisão para acompanhar a animação anim_x
    if (point_in_rectangle(mouse_x_gui, mouse_y_gui, (meio_x + anim_x) - 150, pos_y - 20, (meio_x + anim_x) + 150, pos_y + 20)) {
        menu_index = i;
        if (mouse_click) key_enter = true; 
    }
    
    if (menu_index == i) {
        menu_angulo[i] = dsin(current_time * 0.3 + (i * 90)) * 4; 
    } else {
        menu_angulo[i] = lerp(menu_angulo[i], 0, 0.2);
    }
}

menu_index += (key_down - key_up);
if (menu_index < 0) menu_index = menu_tamanho - 1; 
if (menu_index >= menu_tamanho) menu_index = 0; 

// Som ao mover a seleção
if (menu_index != indice_antigo) {
    audio_play_sound(snd_menu, 1, false); 
}

if (key_enter) {
    menu_escala[menu_index] = 1.6; 
    opcao_clicada = menu_index; 
    audio_play_sound(snd_menu_1, 1, false);
    alarm[0] = 15; 
}