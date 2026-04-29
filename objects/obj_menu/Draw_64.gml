// --- EVENTO DRAW GUI (Menu Principal) ---
var meio_x = display_get_gui_width() / 2;
var meio_y = display_get_gui_height() / 2;
var espacamento = 50; 

draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_color(c_white);

// ==========================================
// DESENHA A LOGO DO JOGO (SPRITE) - Com Animação
// ==========================================
var mov_x = dsin(current_time * 0.1) * 20;

// Agora a logo também respeita o anim_x da entrada
draw_sprite_ext(spr_titulo, 0, meio_x + mov_x + anim_x, meio_y - 200, 1, 1, 0, c_white, 1);

// ==========================================
// DESENHA OS BOTÕES - Com Animação
// ==========================================
draw_set_font(Font1); 

for (var i = 0; i < menu_tamanho; i++) {
    var pos_y = meio_y + (i * espacamento);
    var texto_final = menu[i];
    
    if (i == menu_index) {
        draw_set_color(c_yellow); 
        texto_final = " " + menu[i] + " "; 
    } else {
        draw_set_color(c_white); 
    }
    
    // Aplicado o anim_x no eixo X
    draw_text_transformed(meio_x + anim_x, pos_y, texto_final, menu_escala[i], menu_escala[i], menu_angulo[i]);
}

draw_set_halign(fa_left);
draw_set_valign(fa_top);

// Efeito de escurecer a tela (Brilho)
if (variable_global_exists("brilho")) {
    var escurecer = 1.0 - global.brilho;
    draw_set_alpha(escurecer);
    draw_set_color(c_black);
    draw_rectangle(0, 0, display_get_gui_width() * 2, display_get_gui_height() * 2, false);
    draw_set_alpha(1.0);
}