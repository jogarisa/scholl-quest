if (!other.has_won) {
    other.has_won = true;
    other.x = x - 20; // Trava o player um pouco antes da porta
    image_speed = 1; 
    alarm[0] = 90; 
}