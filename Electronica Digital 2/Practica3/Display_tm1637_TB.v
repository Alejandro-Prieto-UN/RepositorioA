module Display_tm1637_TB ();
    reg clk;
    reg BTN3;
    reg [3:0]Result;
    wire [7:0] byte_unidades;
    wire [7:0] byte_decenas;
    wire clk_display;
    wire DIO;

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
   
   Display_tm1637 uut(.clk(clk),.BTN3(BTN3),.Result(Result),.byte_unidades(byte_unidades),.byte_decenas(byte_decenas),.clk_display(clk_display),.DIO(DIO));

    initial begin
        BTN3=1'b1;
        Result=4'd12;
        #1000000;
        #1000000;
        $finish;
    end

       
    initial begin: TEST_CASE
     $dumpfile("Display_tm1637_TB.vcd");
     $dumpvars(-1, uut);
   end
    
endmodule