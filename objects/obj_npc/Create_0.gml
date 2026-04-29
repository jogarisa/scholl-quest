// --- CONFIGURAÇÃO DE TEXTOS ---
texto_pergunta = "soft water hard stone hits so much that it?";
texto_vitoria  = "Correct! It pierces.";
texto_derrota  = "Wrong... Pay more attention next time!";

texto_completo = texto_pergunta;
texto_atual = "";

// --- VELOCIDADE E TIMING ---
caractere_index  = 0;
velocidade_texto = 0.2; // Velocidade da "digitação"

tempo_espera_feedback = 45; // Quanto tempo (em frames) a mensagem final fica na tela (90 = 1.5 seg a 60fps)
timer_feedback = 0;

// --- SISTEMA DE ESCOLHAS ---
opcoes = ["A pierces", "B explodes", "C It disappears along with all universal civilization"]; 
opcao_correta = 0; 
opcao_selecionada = 0; 

// --- ESTADO DO DIÁLOGO ---
// 0: Parado, 1: Digitando, 2: Aguardando Escolha, 3: Aguardando fechar (Feedback)
estado_dialogo = 0;

// --- CONFIGURAÇÃO VISUAL ---
sprite_parado  = spr_npc; 
sprite_falando = spr_npc_talk;
sprite_index   = spr_npc;

// --- SEGURANÇA MOUSE ---
mx_anterior = device_mouse_x_to_gui(0);
my_anterior = device_mouse_y_to_gui(0);