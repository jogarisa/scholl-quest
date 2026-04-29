// --- EVENTO STEP (Movimentação e Animação) ---

// 1. VARIÁVEIS DOS BOTÕES
var key_left = keyboard_check(vk_left) || keyboard_check(ord("A"));
var key_right = keyboard_check(vk_right) || keyboard_check(ord("D"));
var key_jump = keyboard_check_pressed(vk_up) || keyboard_check_pressed(vk_space) || keyboard_check_pressed(ord("W"));

// 2. CALCULA O MOVIMENTO
var move = key_right - key_left; 
hsp = move * walk_spd;
vsp = vsp + grv;

// 3. COLISÃO HORIZONTAL
if (place_meeting(x + hsp, y, obj_ground)) {
    while (!place_meeting(x + sign(hsp), y, obj_ground)) {
        x = x + sign(hsp);
    }
    hsp = 0; 
}
x = x + hsp;

// 4. COLISÃO VERTICAL E PULO
if (place_meeting(x, y + vsp, obj_ground)) {
    while (!place_meeting(x, y + sign(vsp), obj_ground)) {
        y = y + sign(vsp);
    }
    vsp = 0; 
    
    if (key_jump) {
        vsp = jump_spd;
    }
}
y = y + vsp;

// 5. ANIMAÇÃO (CORRIGIDO PARA NÃO ACHATAR)
if (move != 0) {
    // Multiplicamos a direção (-1 ou 1) pela escala salva no Create
    image_xscale = move * base_scale; 
}

// Troca de Sprites
if (place_meeting(x, y + 1, obj_ground)) { 
    if (hsp == 0) {
        sprite_index = spr_player_idle; 
    } else {
        sprite_index = spr_player_run;    
    }
} else { 
    // Sprite de pulo/ar
    sprite_index = spr_player_jump_1;        
}