module Comb_Selector_TB();

    reg clk;
    reg[3:0]R0;
    reg[3:0]R1;
    reg[3:0]R2;
    reg[3:0]R3;
    reg BTN2;
    wire[3:0]A;
    wire[3:0]B;
    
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

    Comb_Selector uut(.clk(clk),.R0(R0),.R1(R1),.R2(R2),.R3(R3),.BTN2(BTN2),.A(A),.B(B));

    initial begin
        R0=4'b1010;
        R1=4'b0011;
        R2=4'b1101;
        R3=4'b0101;
        #20;
        BTN2 = 1'b1;
        #20;
        BTN2 = 1'b0;
        #20;
        BTN2 = 1'b1;
        #20;
        BTN2 = 1'b0;
        #20;
        BTN2 = 1'b1;
        #20;
        BTN2 = 1'b0;
        #20;
        BTN2 = 1'b1;
        #20;
        BTN2 = 1'b0;
        #20;
        BTN2 = 1'b1;
        #20;
        BTN2 = 1'b0;
        #20;
        BTN2 = 1'b1;
        #20;
        BTN2 = 1'b0;
        #20;
        BTN2 = 1'b1;
        #20
        BTN2 = 1'b0;
        #20;
        BTN2 = 1'b1;
        #20;
        BTN2 = 1'b0;
        #20;
        BTN2 = 1'b1;
        #20;
        BTN2 = 1'b0;
        #20;
        BTN2 = 1'b1;
        #20;
        BTN2 = 1'b0;
        #20;
        BTN2 = 1'b1;
        #20;
        BTN2 = 1'b0;
        #20;
        BTN2 = 1'b1;
        #20;
        BTN2 = 1'b0;
        #20;
        BTN2 = 1'b1;
        #100;
        $finish;
    end

    initial begin: TEST_CASE
     $dumpfile("Comb_Selector_TB.vcd");
     $dumpvars(-1, uut);
   end
    
endmodule