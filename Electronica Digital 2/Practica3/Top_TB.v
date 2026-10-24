module Top_TB ();

    reg BTN0;
    reg BTN1;
    reg BTN2;
    reg BTN3;
    reg clk;
    reg [3:0]Sw;
    wire [3:0]LED;
    wire [2:0]LED_RGB;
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

    Top uut(.BTN0(BTN0),.BTN1(BTN1),.BTN2(BTN2),.BTN3(BTN3),.clk(clk),.Sw(Sw),.LED(LED),.LED_RGB(LED_RGB),.clk_display(clk_display),.DIO(DIO));

    initial begin

        BTN0 = 1'b0;
        BTN1 = 1'b0;
        BTN2 = 1'b0;
        BTN3 = 1'b0;
        Sw   = 4'b0000;
        #100;

        Sw = 4'b1010;
        #40; BTN1 = 1'b1; #40; BTN1 = 1'b0; #40; // Escribe en R0

        // Pasar a R1 y cargar R1 = 3 (4'b0011)
        #40; BTN0 = 1'b1; #40; BTN0 = 1'b0; #40; // Avanza a R1
        Sw = 4'b0011;
        #40; BTN1 = 1'b1; #40; BTN1 = 1'b0; #40; // Escribe en R1

        // Pasar a R2 y cargar R2 = 5 (4'b0101)
        #40; BTN0 = 1'b1; #40; BTN0 = 1'b0; #40; // Avanza a R2
        Sw = 4'b0101;
        #40; BTN1 = 1'b1; #40; BTN1 = 1'b0; #40; // Escribe en R2

        #40; BTN2 = 1'b1; #40; BTN2 = 1'b0; #40;

        // Probar Operación SUMA en ALU (Sw[2:0] = 000) -> Color Rojo
        Sw = 4'b0000;
        #100000; // Tiempo para observar el refresco en TM1637

        // Probar Operación RESTA en ALU (Sw[2:0] = 001) -> Color Verde
        Sw = 4'b0001;
        #100000;

        // Probar Operación XOR en ALU (Sw[2:0] = 100) -> Color Cian
        Sw = 4'b0100;
        #100000;

        // Finalizar la simulación
        #500000;
        $finish;
    end
    
    
    initial begin: TEST_CASE
     $dumpfile("Top_TB.vcd");
     $dumpvars(-1, uut);
   end

endmodule