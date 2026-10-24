module Top (
    input BTN0,
    input BTN1,
    input BTN2,
    input BTN3,
    input clk,
    input [3:0]Sw,
    output [3:0]LED,
    output [2:0]LED_RGB,
    output clk_display,
    output DIO
);

    wire [7:0] byte_unidades;
    wire [7:0] byte_decenas;
    wire [3:0] Result;
    wire [3:0]OP;
    wire [3:0]R0;
    wire [3:0]R1;
    wire [3:0]R2;
    wire [3:0]R3;
    wire [3:0]A;  
    wire [3:0]B;

    Reg_Bank u_Reg_Bank (.BTN0(BTN0),.BTN1(BTN1),.clk(clk),.Sw(Sw),.R0(R0),.R1(R1),.R2(R2),.R3(R3),.LED(LED));
    
    Comb_Selector u_Comb_Selector (.clk(clk),.R0(R0),.R1(R1),.R2(R2),.R3(R3),.BTN2(BTN2),.A(A),.B(B));
    
    ALU u_ALU (.A(A),.B(B),.Sw(Sw),.OP(OP));
    
    Display_tm1637 U_Display_tm1637 (.clk(clk),.BTN3(BTN3),.Result(OP),.byte_unidades(byte_unidades),.byte_decenas(byte_decenas),.clk_display(clk_display),.DIO(DIO));

    RGB_Controlador u_RGB_Controlador (.clk(clk),.OP(Sw[2:0]),.LED_RGB(LED_RGB));
    
endmodule