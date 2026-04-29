draw_set_font(Font1); // <--- A FONTE AQUI TAMBÉM!

draw_set_color(c_white);
draw_set_halign(fa_center); 

var meio_x = display_get_gui_width() / 2;

draw_text(meio_x, pos_y, texto);

draw_set_color(c_yellow);
draw_text(meio_x, 30, "Aperte ESC para voltar");

draw_set_halign(fa_left);