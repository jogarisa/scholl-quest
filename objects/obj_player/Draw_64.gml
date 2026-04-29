// --- EVENTO DRAW GUI (Runner) ---

// TRAVA DE SEGURANÇA: Se o jogo for minimizado, interrompe o desenho para não dar erro fatal
if (!surface_exists(application_surface) || window_get_width() <= 0) exit;

// 1. HUD DE DEBUG (Só aparece se global.debug_mode for true - Aperte F3)
if (variable_global_exists("debug_mode") && global.debug_mode) {
    draw_set_font(Font1); 
    draw_set_color(c_white);

    var vidas_restantes = max_hits - wall_hits;
    draw_text(20, 20, "Batidas na Parede: " + string(wall_hits));
    draw_text(20, 50, "Batidas para perder: " + string(vidas_restantes));

    var segundos_restantes = ceil(tempo_restante / 60);
    draw_text(20, 80, "Tempo Restante: " + string(segundos_restantes) + "s");
    draw_text(20, 110, "Moedas: " + string(moedas));
    
    draw_set_color(c_yellow);
    draw_text(20, 140, "Velocidade (HSP): " + string_format(hsp, 1, 2));
    draw_set_color(c_white);
}

// 2. TELA DE MORTE
if (is_dead) {
    draw_set_color(c_red);
    var meio_x = display_get_gui_width() / 2;
    var meio_y = display_get_gui_height() / 2;
    draw_set_halign(fa_center);
    
    if (tempo_restante <= 0) draw_text(meio_x, meio_y, "TEMPO ESGOTADO!");
    else draw_text(meio_x, meio_y, "GAME OVER!");
    draw_set_halign(fa_left);
    draw_set_color(c_white);
}

// 3. MENU DE TUTORIAL (RESPONSIVO)
if (tutorial_ativo) {
    var gui_w = display_get_gui_width();
    var gui_h = display_get_gui_height();
    var meio_x = gui_w / 2;
    var meio_y = gui_h / 2;

    draw_set_alpha(0.7);
    draw_set_color(c_black);
    draw_rectangle(0, 0, gui_w, gui_h, false);
    draw_set_alpha(1.0);

    var spr_w = sprite_get_width(spr_tutorial);
    var spr_h = sprite_get_height(spr_tutorial);
    var scale_final = min((gui_w * 0.8) / spr_w, (gui_h * 0.8) / spr_h); 
    
    draw_sprite_ext(spr_tutorial, 0, meio_x, meio_y, scale_final, scale_final, 0, c_white, 1);

    var alpha_piscando = abs(dsin(current_time * 0.2)); 
    draw_set_alpha(alpha_piscando);
    draw_set_color(c_yellow);
    draw_set_halign(fa_center);
    draw_text(meio_x, gui_h - 50, "Press ANY KEY to start");
    
    draw_set_alpha(1.0);
    draw_set_halign(fa_left);
    draw_set_color(c_white);
}

// ==========================================
// 4. CONSOLE DO DESENVOLVEDOR (F5) 
// ==========================================
if (variable_global_exists("debug_typing") && global.debug_typing) {
    draw_set_font(-1); 
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    
    var pos_x = 10;
    var pos_y = 10;
    var box_w = 340; // Aumentei um pouco a caixa para caber as dicas
    var box_h = 60;
    
    draw_set_alpha(0.85);
    draw_set_color(c_black);
    draw_rectangle(pos_x, pos_y, pos_x + box_w, pos_y + box_h, false);
    draw_set_alpha(1.0);
    
    // Título / Ajuda
    draw_set_color(c_yellow);
    draw_text(pos_x + 10, pos_y + 10, "Comandos: tp, vida, tempo, set [var] [val]");
    
    // --- LÓGICA DA SUGESTÃO (Autocompletar) ---
    var sugestao = "";
    // Coloquei algumas das suas variáveis principais na lista para o jogo te sugerir!
    var lista_comandos = [
        "tp rm_", "vida ", "tempo ", 
        "set hsp ", "set hsp_max ", "set aceleracao ", 
        "set knockback_multi ", "set moedas ", "set grv ", "set jump_spd "
    ];
    
    if (string_length(global.debug_input) > 0) {
        for(var i = 0; i < array_length(lista_comandos); i++) {
            if (string_pos(string_lower(global.debug_input), lista_comandos[i]) == 1) {
                sugestao = lista_comandos[i];
                break;
            }
        }
    }
    
    // Desenha a SUGESTÃO (Cinza escuro)
    draw_set_color(c_dkgray);
    if (sugestao != "" && string_pos("Erro!", global.debug_input) == 0) {
        draw_text(pos_x + 10, pos_y + 35, sugestao);
    }
    
    // Desenha o QUE VOCÊ ESTÁ DIGITANDO (Branco)
    draw_set_color(c_white);
    draw_text(pos_x + 10, pos_y + 35, global.debug_input + "_");
    
    // Reseta
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}