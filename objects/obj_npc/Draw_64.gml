// Se o diálogo estiver rolando (Escrevendo ou Escolhendo)
if (estado_dialogo > 0) {
    var gw = display_get_gui_width();
    var gh = display_get_gui_height();

    // --- CONFIGURAÇÕES DA CAIXA ---
    var caixa_w = gw * 0.8; // A caixa ocupa 80% da largura da tela
    var caixa_h = 160;      // Altura da caixa
    var caixa_x = gw / 2;   // Fica bem no meio horizontalmente
    var caixa_y = gh - (caixa_h / 2) - 20; // Fica embaixo, com 20 pixels de margem

    // 1. Fundo da Caixa (Preto transparente)
    draw_set_alpha(0.9);
    draw_set_color(c_black);
    draw_rectangle(caixa_x - caixa_w/2, caixa_y - caixa_h/2, caixa_x + caixa_w/2, caixa_y + caixa_h/2, false);
    draw_set_alpha(1.0);
    
    // Borda Branca (Opcional, deixa mais bonito)
    draw_set_color(c_white);
    draw_rectangle(caixa_x - caixa_w/2, caixa_y - caixa_h/2, caixa_x + caixa_w/2, caixa_y + caixa_h/2, true);

    // 2. Desenha a Pergunta
    draw_set_font(Font1);
    draw_set_halign(fa_center);
    draw_set_valign(fa_top);
    draw_set_color(c_white);
    draw_text(caixa_x, caixa_y - caixa_h/2 + 15, texto_atual);

    // 3. Desenha as Opções de Resposta (Só aparecem depois que termina de ler a pergunta)
    if (estado_dialogo == 2) {
        var start_y = caixa_y - caixa_h/2 + 70; // Altura onde a primeira opção aparece
        
        for (var i = 0; i < array_length(opcoes); i++) {
            var cor = c_gray;
            var txt = opcoes[i];
            
            // Se o mouse/teclado estiver nessa opção, destaca de Amarelo!
            if (i == opcao_selecionada) {
                cor = c_yellow;
                txt = " " + txt + " "; // Coloca setinhas do lado
            }
            
            draw_set_color(cor);
            draw_text(caixa_x, start_y + (i * 25), txt); // O '25' é o espaço entre as linhas
        }
    }

    // Reseta alinhamentos para não bugar outras HUDs
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    draw_set_color(c_white);
}