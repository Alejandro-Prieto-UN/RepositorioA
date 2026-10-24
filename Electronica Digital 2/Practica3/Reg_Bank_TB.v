module Reg_Bank_TB();

    reg BTN0;
    reg BTN1;
    reg clk;
    reg [3:0]Sw;
    wire [3:0]R0;
    wire [3:0]R1;
    wire [3:0]R2;
    wire [3:0]R3;
    wire [3:0]LED;
    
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

    Reg_Bank uut(.BTN0(BTN0),.BTN1(BTN1),.clk(clk),.Sw(Sw),.R0(R0),.R1(R1),.R2(R2),.R3(R3),.LED(LED));

    initial begin
        BTN0=1'b0;
        BTN1=1'b0;
        Sw=4'b0011;
        #20;
        BTN0=1'b1;
        BTN1=1'b1;
        #20;
        BTN0=1'b0;
        BTN1=1'b0;
        #20;
        BTN0=1'b1;
        BTN1=1'b1;
        #20;
        BTN0=1'b0;
        BTN1=1'b0;
        #20;
        BTN0=1'b1;
        BTN1=1'b1;
        #20;
        BTN0=1'b0;
        BTN1=1'b0;
        #20;
        BTN0=1'b1;
        BTN1=1'b1;
        #20;
        #100;
        $finish;
    end

    initial begin: TEST_CASE
     $dumpfile("Reg_Bank_TB.vcd");
     $dumpvars(-1, uut);
   end
    
endmodule