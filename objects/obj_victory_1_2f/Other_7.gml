if (visible == true && !pode_entrar) {
    image_speed = 0;                  // Para a animação
    image_index = image_number - 1;   // Trava no último frame
    pode_entrar = true;               // Libera a passagem para o player!
}