// --- EVENTO DESENHAR (Draw) do obj_npc ---
draw_self(); // Desenha o NPC de volta na tela!

var dist = distance_to_object(obj_player_normal);

// Aviso para apertar E (Só aparece se o diálogo NÃO começou)
if (estado_dialogo == 0 && dist < 60) {
    if (asset_get_index("Font1") != -1) draw_set_font(Font1);
    draw_set_halign(fa_center);
    draw_set_color(c_yellow);
    draw_text(x, bbox_top - 20, "[E] Falar");
    draw_set_halign(fa_left); // Reseta
}