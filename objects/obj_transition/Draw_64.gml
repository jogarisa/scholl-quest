// --- EVENTO DRAW GUI (Transição) ---
draw_set_alpha(alpha);
draw_set_color(c_black);

// Desenha um quadrado preto gigante cobrindo a tela toda
draw_rectangle(0, 0, display_get_gui_width() * 2, display_get_gui_height() * 2, false);

// Quando a tela estiver bem escura, desenha o texto de Loading
if (state == 1 && alpha > 0.6) {
    draw_set_alpha(1); // Deixa o texto 100% visível
    draw_set_color(c_white);
    draw_set_font(Font1);
    draw_set_halign(fa_right);
    draw_set_valign(fa_bottom);
    
    // Desenha o texto no canto inferior direito
    draw_text(display_get_gui_width() - 20, display_get_gui_height() - 20, "Loading...");
}

// Reseta o alinhamento e a transparência para não bugar o resto do jogo
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_alpha(1.0);