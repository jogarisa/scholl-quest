// --- EVENTO CREATE (Runner) ---
hsp = 8;             
hsp_max = 128;        
aceleracao = 0.03;  
knockback_multi = -0.4; 

// --- CONFIGURAÇÃO DE ANIMAÇÃO (Ajuste aqui!) ---
vel_estagio1 = 2;   // A partir daqui começa a corrida LENTA (spr_player_run_slow)
vel_estagio2 = 13;  //LULA A partir daqui começa a corrida NORMAL (spr_player_run)
vel_estagio3 = 22;  //BOLSONARO A partir daqui começa a corrida RÁPIDA (spr_player_run_fast)

wall_hits = 0;       
max_hits = 12;       
is_dead = false;     
has_won = false;     
moedas = 0;          
tempo_restante = 60 * 30; 

vsp = 0;             
grv = 0.6;           
jump_spd = -12;      
fast_fall_force = 1.5; 

cam = view_camera[0]; 
cam_w_original = camera_get_view_width(cam); 
cam_h_original = camera_get_view_height(cam);
cam_zoom_force = 15;   
cam_shake_force = 1; 
cam_tilt_force = 0.2;   

// Partículas
part_sys = part_system_create();
part_trail = part_type_create();
part_type_shape(part_trail, pt_shape_line); 
part_type_size(part_trail, 0.5, 1.5, -0.05, 0); 
part_type_color1(part_trail, c_white); 
part_type_alpha2(part_trail, 0.8, 0); 
part_type_speed(part_trail, 4, 8, 0, 0); 
part_type_direction(part_trail, 170, 190, 0, 0); 
part_type_life(part_trail, 10, 20); 

is_fast_falling = false; 
flash_timer = 0;         
cam_shake_impact = 0;    
jump_buffer = 0;         

if (global.tutorial_habilitado && !global.tutorial_visto) {
    tutorial_ativo = true;
} else {
    tutorial_ativo = false;
}