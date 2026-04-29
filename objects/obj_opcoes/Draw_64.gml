if (!surface_exists(application_surface)) exit;

draw_set_halign(fa_center);
draw_set_valign(fa_middle);

var meio_x = display_get_gui_width() / 2;
var meio_y = display_get_gui_height() / 2;
var espaco = 50;

draw_set_font(Font1);
draw_set_color(c_white);
draw_text(meio_x + anim_x, meio_y - 170, "SETTINGS");

for(var i = 0; i < opcoes_tamanho; i++) {
    var pos_y = meio_y + (i * espaco) - 50;
    var texto_final = opcoes[i];
    
    if (i == 0) texto_final += ": " + string(round(valores_volume[global.vol_index] * 100)) + "%";
    if (i == 1) texto_final += ": " + string(round(valores_volume[global.vol_musica_index] * 100)) + "%";
    if (i == 2) texto_final += ": " + string(round(valores_volume[global.vol_vozes_index] * 100)) + "%";
    if (i == 3) texto_final += ": " + (global.tutorial_habilitado ? "On" : "Off");
    if (i == 4) texto_final += ": " + (global.tela_cheia ? "On" : "Off");
    if (i == 5) texto_final += ": " + string(round(valores_brilho[global.brilho_index] * 100)) + "%";
    if (i == 6) texto_final += ": " + string(resolucoes_w[global.res_index]) + "x" + string(resolucoes_h[global.res_index]);
    if (i == 7) texto_final += ": " + (global.vsync_ativo ? "On" : "Off");

    if (i == opcoes_index) {
        draw_set_color(c_yellow);
        draw_set_font(Font2);
        var largura_texto = string_width(texto_final) * opcoes_escala[i];
        var dist_seta = (largura_texto / 2) + 60; 
        
        draw_text_transformed(meio_x - dist_seta + anim_x, pos_y, "<", opcoes_escala[i], opcoes_escala[i], opcoes_angulo[i]);
        draw_text_transformed(meio_x + dist_seta + anim_x, pos_y, ">", opcoes_escala[i], opcoes_escala[i], opcoes_angulo[i]);
        draw_set_font(Font1); 
    } else {
        draw_set_color(c_white);
    }
    
    draw_text_transformed(meio_x + anim_x, pos_y, texto_final, opcoes_escala[i], opcoes_escala[i], opcoes_angulo[i]);
}

// BRILHO SEGURO
var escurecer = 1.0 - global.brilho;
if (escurecer > 0) {
    draw_set_alpha(escurecer);
    draw_set_color(c_black);
    draw_rectangle(0, 0, display_get_gui_width(), display_get_gui_height(), false);
    draw_set_alpha(1.0);
}

draw_set_halign(fa_left);
draw_set_valign(fa_top);