module ALU (
    input [3:0]A,
    input [3:0]B,
    input [2:0]Sw,
    output reg[3:0]OP
);

    always @(*) begin
        
        if (Sw==3'b000)begin
            OP=A+B;
        end else if (Sw==3'b001)begin
            OP=A-B;
        end else if (Sw==3'b010)begin
            OP=A&B;
        end else if (Sw==3'b011)begin
            OP=A|B;
        end else if (Sw==3'b100)begin
            OP=A^B;
        end else if (Sw==3'b101)begin
            OP=(A^B)+1;
        end  else if (Sw==3'b110)begin
            OP=~(A|B);
        end  else if (Sw==3'b111)begin
            OP=~(A&B);
        end else begin
            OP=4'b0000;
        end
    end
endmodule