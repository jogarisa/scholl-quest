// --- EVENTO STEP ---

// Destrói o obstáculo quando a câmera/jogador já passou muito por ele (1000 pixels para trás).
// Isso é super importante para limpar a memória e o jogo não travar!
if (x < obj_player.x - 1000) {
    instance_destroy();
}