// --- EVENTO STEP (Transição) ---
// Muda a transparência dependendo se está escurecendo ou clareando
alpha += fade_speed * state;

// Quando a tela ficar 100% preta (alpha >= 1)
if (state == 1 && alpha >= 1) {
    room_goto(target_room); // Vai para a nova fase/menu
    state = -1;             // Começa a clarear!
}

// Quando a tela voltar a ficar 100% transparente (alpha <= 0) na nova Room
if (state == -1 && alpha <= 0) {
    instance_destroy(); // Destrói o objeto de transição, pois o loading acabou!
}