module Reg_Bank (
    input BTN0,
    input BTN1,
    input clk,
    input [3:0]Sw,
    output reg [3:0]R0,
    output reg [3:0]R1,
    output reg [3:0]R2,
    output reg [3:0]R3,
    output reg [3:0]LED
);
    reg [1:0]i=2'd0;
    reg btn0_prev = 1'b0;

always @(negedge clk) begin

    btn0_prev <= BTN0;

    if (BTN0 == 1'b1 && btn0_prev == 1'b0) begin
             i <= i + 1'b1;  
    end

    if(i==2'd0 && BTN1==1)begin
        R0<=Sw;
        LED<=4'b0001;
    end else if(i==2'd1 && BTN1==1) begin
        R1<=Sw;
        LED<=4'b0010;
    end else if(i==2'd2 && BTN1==1) begin
        R2<=Sw;
        LED<=4'b0100;
    end else if(i==2'd3 && BTN1==1) begin
        R3<=Sw;
        LED<=4'b1000;
    end else begin
        LED<=4'b0000; 
    end
end
    
endmodule