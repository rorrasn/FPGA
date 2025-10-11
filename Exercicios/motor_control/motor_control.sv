module motor_control (
    // Entradas do sistema
    input  wire        clk,
    input  wire        i_start,
    input  wire        i_stop,
    input  wire        i_reset,
    input  wire        i_test_mode,

    // Saídas do sistema
    output logic       o_motor1,
    output logic       o_motor2,
    output logic       o_timer_active,
    output logic       o_in_cycle,
    output logic       o_heartbeat
);

    // Parâmetros de frequência e contagem
    localparam CLOCK_FREQ = 25_000_000; //conta 1segundo 
    localparam int COUNT_30  = CLOCK_FREQ * 30; //conta 30segundo 
    localparam int COUNT_3   = CLOCK_FREQ * 3; //conta 3segundo 
    localparam int COUNT_1HZ_TOGGLE = CLOCK_FREQ / 2; //conta 0,5segundo 
    localparam int COUNT_2HZ_TOGGLE = CLOCK_FREQ / 4; //conta 0,25segundo 

    // Definição dos estados da FSM
    typedef enum logic [1:0] {
        STOPPED = 2'b00,
        M1_ON,
        M2_ON
    } state_t;

    state_t state_reg, next_state;

    // Sinais internos e contadores
    logic [$clog2(COUNT_30)-1:0]         main_timer_cnt;
    logic [$clog2(COUNT_1HZ_TOGGLE)-1:0]  blinker_1hz_cnt;
    logic [$clog2(COUNT_2HZ_TOGGLE)-1:0]  heartbeat_cnt;
    logic main_timer_done;
    logic blink_1hz_toggle, heartbeat_toggle;
    logic timer_is_active; // <-- DECLARADO AQUI FORA
    logic [$clog2(COUNT_30)-1:0] timer_limit; // <-- DECLARADO AQUI FORA

    // Bloco Sequencial (Registradores)
    // Registrador de estado
    always_ff @(posedge clk or posedge i_reset) begin
        if (i_reset) state_reg <= STOPPED;
        else         state_reg <= next_state;
    end

    // Contadores e toggles
    always_ff @(posedge clk or posedge i_reset) begin
        if (i_reset) begin
            main_timer_cnt   <= '0;
            blinker_1hz_cnt  <= '0;
            heartbeat_cnt    <= '0;
            blink_1hz_toggle <= 1'b0;
            heartbeat_toggle <= 1'b0;
        end else begin
            // Heartbeat (sempre ativo)
            if (heartbeat_cnt == COUNT_2HZ_TOGGLE - 1) begin
                heartbeat_cnt    <= '0;
                heartbeat_toggle <= ~heartbeat_toggle;
            end else begin
                heartbeat_cnt    <= heartbeat_cnt + 1;
            end

            // Blinker 1 Hz (sempre ativo)
            if (blinker_1hz_cnt == COUNT_1HZ_TOGGLE - 1) begin
                blinker_1hz_cnt  <= '0;
                blink_1hz_toggle <= ~blink_1hz_toggle;
            end else begin
                blinker_1hz_cnt  <= blinker_1hz_cnt + 1;
            end

            // Temporizador principal
            if (!timer_is_active) begin
                main_timer_cnt <= '0;
            end else if (main_timer_cnt == timer_limit) begin
                main_timer_cnt <= '0;
            end else begin
                main_timer_cnt <= main_timer_cnt + 1;
            end
        end
    end
    
    // Responsável por TODA a lógica de próximo estado e saídas
    always_comb begin
        // Valores padrão para evitar latches
        next_state     = state_reg;
        o_motor1       = 1'b0;
        o_motor2       = 1'b0;
        o_in_cycle     = 1'b0;
        o_timer_active = 1'b0;

        // Lógica combinacional que antes estava no always_ff
        timer_is_active = (state_reg == M1_ON) || (state_reg == M2_ON);
        timer_limit     = i_test_mode ? (COUNT_3 - 1) : (COUNT_30 - 1);
        main_timer_done = (main_timer_cnt == timer_limit);

        // Lógica de transição de estados
        case (state_reg)
            STOPPED: begin
                if (i_start) begin
                    next_state = M1_ON;
                end
            end

            M1_ON: begin
                o_motor1       = 1'b1;
                o_in_cycle     = 1'b1;
                o_timer_active = blink_1hz_toggle;
                if (i_stop) begin
                    next_state = STOPPED;
                end else if (main_timer_done) begin
                    next_state = M2_ON;
                end
            end

            M2_ON: begin
                o_motor2       = 1'b1;
                o_in_cycle     = 1'b1;
                o_timer_active = blink_1hz_toggle;
                if (i_stop) begin
                    next_state = STOPPED;
                end else if (main_timer_done) begin
                    next_state = M1_ON;
                end
            end
            
            default: begin
                next_state = STOPPED;
            end
        endcase

        o_heartbeat = heartbeat_toggle;
    end

endmodule