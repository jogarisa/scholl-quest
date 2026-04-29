// --- EVENTO DRAW (Runner) ---

if (flash_timer > 0) {
    flash_timer -= 1; 
    
    gpu_set_fog(true, c_white, 0, 0);
    draw_self(); 
    gpu_set_fog(false, c_white, 0, 0); 
    
} else {
    draw_self(); 
}