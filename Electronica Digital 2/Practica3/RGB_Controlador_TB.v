module RGB_Controlador_TB();
    reg clk;
    reg [2:0]OP;
    wire [2:0]LED_RGB;
    
    parameter PERIOD          = 20;
    parameter real DUTY_CYCLE = 0.5;
    parameter OFFSET          = 0;
    
    initial  begin  
        #OFFSET;
        forever
       begin
         clk = 1'b0;
         #(PERIOD-(PERIOD*DUTY_CYCLE)) clk = 1'b1;
         #(PERIOD*DUTY_CYCLE);
       end
   end

    RGB_Controlador uut(.clk(clk),.OP(OP),.LED_RGB(LED_RGB));

    initial begin
        OP=3'b000;
        #20;
        OP=3'b100;
        #20;
        OP=3'b010;
        #20;
        OP=3'b010;
        #20;
        OP=3'b001;
        #20;
        OP=3'b110;
        #20;
        OP=3'b011;
        #20;
        OP=3'b101;
        #20;
        OP=3'b111;
        #20;
        OP=3'b000;
        #20;
        #100;
        $finish;
    end

    initial begin: TEST_CASE
     $dumpfile("RGB_Controlador_TB.vcd");
     $dumpvars(-1, uut);
   end
    
endmodule