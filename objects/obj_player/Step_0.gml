// --- EVENTO STEP (Runner) ---

// ==========================================
// 0. CONSOLE DO DESENVOLVEDOR (F5)
// ==========================================
if (!variable_global_exists("debug_typing")) {
    global.debug_typing = false;
    global.debug_input = "";
}

if (keyboard_check_pressed(vk_f5)) {
    global.debug_typing = !global.debug_typing;
    keyboard_string = ""; 
    global.debug_input = "";
}

if (global.debug_typing) {
    global.debug_input = keyboard_string;

    // QUANDO APERTAR ENTER: Lê o Comando
    if (keyboard_check_pressed(vk_enter)) {
        var str = global.debug_input;
        var space_pos = string_pos(" ", str);
        var cmd = str;
        var val = "";

        if (space_pos > 0) {
            cmd = string_lower(string_copy(str, 1, space_pos - 1));
            val = string_delete(str, 1, space_pos);
        } else {
            cmd = string_lower(str);
        }

        var sucesso = false;

        // COMANDO 1: Teleporte (Ex: tp rm_fase2)
        if (cmd == "tp") {
            var rm = asset_get_index(val);
            if (rm != -1 && asset_get_type(val) == asset_room) { room_goto(rm); sucesso = true; }
        }
        // COMANDO 2: Vida e Cura (Ex: vida 20)
        else if (cmd == "vida" && val != "") {
            max_hits = real(string_digits(val));
            wall_hits = 0; // Zera as batidas
            sucesso = true;
        }
        // COMANDO 3: Tempo em segundos (Ex: tempo 60)
        else if (cmd == "tempo" && val != "") {
            tempo_restante = real(string_digits(val)) * 60; // Já converte para frames
            is_dead = false; // Revive se o tempo tinha acabado
            sucesso = true;
        }
        // ==========================================
        // O SUPER COMANDO: set [variavel] [valor]
        // Ex: set jump_spd -15 | set moedas 999 | set grv 0.2
        // ==========================================
        else if (cmd == "set" && val != "") {
            var space2 = string_pos(" ", val);
            if (space2 > 0) {
                var nome_var = string_copy(val, 1, space2 - 1);
                var valor_var = string_delete(val, 1, space2);
                
                // Verifica se a variável existe no seu Create
                if (variable_instance_exists(id, nome_var)) {
                    try { 
                        variable_instance_set(id, nome_var, real(valor_var)); 
                        sucesso = true; 
                    } catch(e) {}
                }
            }
        }

        // RESULTADO
        if (sucesso) {
            global.debug_typing = false;
        } else {
            keyboard_string = ""; 
            global.debug_input = "Erro! Use: tp, vida, tempo ou set var val";
        }
    }

    if (keyboard_check_pressed(vk_escape)) {
        global.debug_typing = false;
    }

    exit; // TRAVA O RUNNER AQUI ENQUANTO O CONSOLE ESTIVER ABERTO
}

// ==========================================
// 0.1 SISTEMA DE DEBUG HUD (F3)
// ==========================================
if (keyboard_check_pressed(vk_f3)) {
    if (!variable_global_exists("debug_mode")) global.debug_mode = false;
    global.debug_mode = !global.debug_mode;
    if (asset_get_index("snd_menu") != -1) audio_play_sound(snd_menu, 1, false);
}

// ==========================================
// SEU CÓDIGO NORMAL DE RUNNER DAQUI PRA BAIXO
// ==========================================
var key_jump = keyboard_check_pressed(vk_up) || keyboard_check_pressed(vk_space);
var key_crouch = keyboard_check(vk_shift) || keyboard_check(vk_down) || keyboard_check(ord("S"));

if (tutorial_ativo) {
    if (keyboard_check_pressed(vk_anykey) || mouse_check_button_pressed(mb_any)) {
        tutorial_ativo = false;
        global.tutorial_visto = true; 
        if (asset_get_index("snd_menu_1") != -1) audio_play_sound(snd_menu_1, 1, false);
    }
} 
else {
    // 1. JUMP BUFFER / MOVIMENTO
    if (key_jump) jump_buffer = 8;
    if (jump_buffer > 0) jump_buffer -= 1;

    if (!is_dead && !has_won) {
        tempo_restante -= 1;
        if (tempo_restante <= 0) { tempo_restante = 0; is_dead = true; hsp = 0; alarm[0] = 60; }
        if (hsp < 8) hsp += 0.5; else if (hsp < hsp_max) hsp += aceleracao;
    } else hsp = 0;

    // 2. COLISÕES HORIZONTAIS
    if (place_meeting(x + hsp, y, obj_ground)) {
        while (!place_meeting(x + sign(hsp), y, obj_ground)) x += sign(hsp);
        if (!is_dead && !has_won) {
            wall_hits += 1;
            if (wall_hits >= max_hits) { is_dead = true; hsp = 0; alarm[0] = 60; }
            else hsp *= knockback_multi;
        }
    }
    x += hsp;

    // 3. GRAVIDADE E FAST FALL
    vsp += grv;
    if (!place_meeting(x, y + 1, obj_ground)) {
        if (key_crouch && !is_dead && !has_won) { vsp += fast_fall_force; is_fast_falling = true; }
        else is_fast_falling = false;
    }

    // COLISÕES VERTICAIS E PULO
    if (place_meeting(x, y + vsp, obj_ground)) {
        while (!place_meeting(x, y + sign(vsp), obj_ground)) y += sign(vsp);
        if (is_fast_falling) { flash_timer = 4; cam_shake_impact = 12; is_fast_falling = false; }
        vsp = 0;
        if (jump_buffer > 0 && !key_crouch && !is_dead && !has_won) { vsp = jump_spd; jump_buffer = 0; }
    }
    y += vsp;

    // 4. LÓGICA DE SPRITES
    if (is_dead) {
        sprite_index = spr_player_dead;
        mask_index = spr_player_run; 
    }
    else if (has_won) {
        sprite_index = spr_player_victory;
        mask_index = spr_player_run;
    }
    else {
        var tem_teto = place_meeting(x, y - 20, obj_ground);

        if (place_meeting(x, y + 1, obj_ground)) {
            if (key_crouch || (tem_teto && sprite_index == spr_player_crouch)) {
                sprite_index = spr_player_crouch;
                mask_index = spr_player_crouch;
            } else {
                mask_index = spr_player_run;
                var abs_hsp = abs(hsp);
                
                if (abs_hsp <= 1) sprite_index = spr_player_idle;
                else if (abs_hsp > 1 && abs_hsp < vel_estagio2) sprite_index = spr_player_run_slow;
                else if (abs_hsp >= vel_estagio2 && abs_hsp < vel_estagio3) sprite_index = spr_player_run;
                else if (abs_hsp >= vel_estagio3) sprite_index = spr_player_run_fast;
                
                image_speed = 1 + (abs_hsp / 40); 
            }
        } 
        else {
            sprite_index = spr_player_jump;
            mask_index = (tem_teto && sprite_index == spr_player_crouch) ? spr_player_crouch : spr_player_run;
            image_speed = 1;
        }

        // PARTÍCULAS DE VELOCIDADE
        if (hsp > 8) {
            var chance_de_particula = (hsp - 8) / 10;
            if (random(1) < chance_de_particula) {
                var px = x + irandom_range(-15, 15);
                var py = y - irandom_range(0, sprite_height / 2);
                part_particles_create(part_sys, px, py, part_trail, max(1, floor(chance_de_particula)));
            }
        }
    }
}

// 5. CÂMERA DINÂMICA
if (variable_instance_exists(id, "cam_w_original") && cam_w_original != 0) {
    var extra_speed = max(0, hsp - 8);
    var zoom_pulse = (hsp > 14 && !is_dead && !has_won) ? dsin(current_time * 0.4) * 40 : 0;
    var target_angle = (hsp > 14 && !is_dead && !has_won) ? dsin(current_time * 0.2) * cam_tilt_force : 0;
    
    camera_set_view_angle(cam, lerp(camera_get_view_angle(cam), target_angle, 0.1));
    
    var target_w = cam_w_original + (extra_speed * cam_zoom_force) + zoom_pulse;
    var target_h = cam_h_original + ((extra_speed * cam_zoom_force) + zoom_pulse) * (cam_h_original / cam_w_original);
    
    camera_set_view_size(cam, lerp(camera_get_view_width(cam), target_w, 0.05), lerp(camera_get_view_height(cam), target_h, 0.05));
    
    if (cam_shake_impact > 0) cam_shake_impact -= 1;
    var shake_x = irandom_range(-extra_speed * cam_shake_force, extra_speed * cam_shake_force) + irandom_range(-cam_shake_impact, cam_shake_impact);
    var shake_y = irandom_range(-extra_speed * cam_shake_force, extra_speed * cam_shake_force) + irandom_range(-cam_shake_impact, cam_shake_impact);
    camera_set_view_pos(cam, camera_get_view_x(cam) + shake_x, camera_get_view_y(cam) + shake_y);
}