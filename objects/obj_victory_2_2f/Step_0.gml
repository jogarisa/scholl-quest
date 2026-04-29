// Se a porta foi ativada (está visível e com velocidade)
if (visible && image_speed > 0) {
    
    // Verifica se a animação chegou no último frame
    // image_number é o total de frames do seu sprite
    if (image_index >= image_number - 1) {
        image_speed = 0;            // Para a animação
        image_index = image_number - 1; // Trava exatamente no último frame (porta aberta)
    }
}