module Display_tm1637 (
    input clk,
    input BTN3,
    input [3:0] Result,
    output reg [7:0] byte_unidades,
    output reg [7:0] byte_decenas,
    output clk_display, 
    output reg DIO     
);

    reg decena_val;
    reg [3:0] unidad_val;

    always @(*) begin
        if (Result >= 4'd10) begin
            decena_val = 1'b1;         
            unidad_val = Result - 4'd10; 
        end else begin
            decena_val = 1'b0;       
            unidad_val = Result;        
        end
        
        if (unidad_val == 4'd0) begin
            byte_unidades = 8'b0011_1111;
        end else if (unidad_val == 4'd1) begin
            byte_unidades = 8'b0000_0110;
        end else if (unidad_val == 4'd2) begin
            byte_unidades = 8'b0101_1011;
        end else if (unidad_val == 4'd3) begin
            byte_unidades = 8'b0010_1111;
        end else if (unidad_val == 4'd4) begin
            byte_unidades = 8'b0110_0110;
        end else if (unidad_val == 4'd5) begin
            byte_unidades = 8'b0110_1110;
        end else if (unidad_val == 4'd6) begin
            byte_unidades = 8'b0110_1101;
        end else if (unidad_val == 4'd7) begin
            byte_unidades = 8'b0000_0111;
        end else if (unidad_val == 4'd8) begin
            byte_unidades = 8'b0111_1111; 
        end else if (unidad_val == 4'd9) begin
            byte_unidades = 8'b0110_0111;
        end else begin
            byte_unidades = 8'b0000_0000;
        end
        
        if (decena_val == 1'b1) begin
            byte_decenas = 8'b0000_0110;
        end else begin
            byte_decenas = 8'b0000_0000; 
        end
    end

    reg [11:0] i = 12'd0;
    reg slow_clk = 1'b0;

    always @(posedge clk) begin
        if (i == 12'd624) begin 
            i <= 12'd0;
            slow_clk <= ~slow_clk;
        end else begin
            i <= i + 1'b1;
        end
    end

    assign clk_display = slow_clk;

    reg [1:0] estado = 2'd0;
    reg [2:0] k = 3'd0;         
    reg [1:0] cmd_index = 2'd0;  
    reg [1:0] byte_index = 2'd0; 
    reg [7:0] byte_a_enviar;

    localparam START     = 2'd0;
    localparam SEND_BYTE = 2'd1;
    localparam ACK       = 2'd2;
    localparam STOP      = 2'd3;

    always @(posedge slow_clk) begin
        case (estado)
            START: begin
                DIO <= 1'b0; 
                case (cmd_index)
                    2'd0: byte_a_enviar <= 8'h40; 
                    2'd1: byte_a_enviar <= 8'hC0; 
                    2'd2: byte_a_enviar <= 8'h88;
                    default: byte_a_enviar <= 8'h40;
                endcase

                estado <= SEND_BYTE;
            end

            SEND_BYTE: begin
                DIO <= byte_a_enviar[k];

                if (k < 3'd7) begin
                    k <= k + 1'b1; 
                end else begin
                    k <= 3'd0; 
                    if (cmd_index == 2'd1) begin
                        if (byte_index == 2'd0) begin
                            byte_a_enviar <= byte_decenas;  
                            byte_index <= 2'd1;
                            estado <= SEND_BYTE;        
                        end else if (byte_index == 2'd1) begin
                            byte_a_enviar <= byte_unidades;
                            byte_index <= 2'd2;
                            estado <= SEND_BYTE;           
                        end else begin
                            byte_index <= 2'd0;
                            estado <= ACK;               
                        end
                    end else begin
                        estado <= ACK; 
                    end
                end
            end
    
            ACK: begin
                DIO <= 1'b0;
                estado <= STOP;
            end

            STOP: begin
               if (cmd_index < 2'd2) begin
                    cmd_index <= cmd_index + 1'b1;
                end else begin
                    cmd_index <= 2'd0; 
                end

                estado <= START;
            end
        endcase
    end
        
endmodule