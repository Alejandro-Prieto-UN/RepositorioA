module ALU_TB();

    reg [3:0]A;
    reg [3:0]B;
    reg [3:0]Sw;
    wire [3:0]OP;

    ALU uut(.A(A),.B(B),.Sw(Sw),.OP(OP));

    initial begin
        A=4'b1010;
        B=4'b0011;
        Sw = 3'b000;
        #20;
        Sw = 3'b001;
        #20;
        Sw = 3'b010;
        #20;
        Sw = 3'b011;
        #20;
        Sw = 3'b100;
        #20;
        Sw = 3'b101;
        #20;
        Sw = 3'b110;
        #20
        Sw = 3'b111;
        #20
        #100;
        $finish;
    end

    initial begin: TEST_CASE
     $dumpfile("ALU_TB.vcd");
     $dumpvars(-1, uut);
   end
    
endmodule