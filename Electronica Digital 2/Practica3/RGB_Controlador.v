module RGB_Controlador (
    input clk,
    input [2:0]OP,
    output reg [2:0]LED_RGB
);
    always @(negedge clk) begin
        
        if (OP==3'b000)begin
            LED_RGB<=3'b100;
        end else if (OP==3'b001)begin
            LED_RGB<=3'b010;
        end else if (OP==3'b010)begin
            LED_RGB<=3'b001;
        end else if (OP==3'b011)begin
            LED_RGB<=3'b110;
        end else if (OP==3'b100)begin
            LED_RGB<=3'b011;
        end else if (OP==3'b101)begin
            LED_RGB<=3'b101;
        end  else if (OP==3'b110)begin
            LED_RGB<=3'b111;
        end  else if (OP==3'b111)begin
            LED_RGB<=3'b001;
        end else begin
            LED_RGB<=3'b000;
        end
    end

endmodule