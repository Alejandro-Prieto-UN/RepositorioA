module Comb_Selector (
    input clk,
    input[3:0]R0,
    input[3:0]R1,
    input[3:0]R2,
    input[3:0]R3,
    input BTN2,
    output reg[3:0]A,
    output reg[3:0]B
);

reg [3:0]i=4'd0;
reg btn_prev=1'd0;

always @(negedge clk) begin
    btn_prev<=BTN2;
    if (BTN2==1'b1 & btn_prev==1'b0)begin
        if (i==4'd11)begin
            i<=4'd0;
        end else begin
            i<=i+1'b1;
        end
    end 
end

always @(*) begin

    if(i==4'd0)begin
        A=R0;
        B=R1;
    end else if(i==4'd1)begin
        A=R0;
        B=R2;
    end else if(i==4'd2) begin
        A=R0;
        B=R3;
    end else if(i==4'd3) begin
        A=R1;
        B=R0;
    end else if(i==4'd4) begin
        A=R1;
        B=R2;
    end else if(i==4'd5) begin
        A=R1;
        B=R3;
    end else if(i==4'd6) begin
        A=R2;
        B=R0;
    end else if(i==4'd7) begin
        A=R2;
        B=R1; 
    end else if(i==4'd8) begin
        A=R2;
        B=R3;
    end else if(i==4'd9) begin
        A=R3;
        B=R0;
    end else if(i==4'd10) begin
        A=R3;
        B=R1; 
    end else if(i==4'd11) begin
        A=R3;
        B=R2;
    end else begin
        A=R0;
        B=R1;
    end
end
endmodule