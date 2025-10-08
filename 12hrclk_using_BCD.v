module top_module(
    input clk,
    input reset,
    input ena,
    output pm,
    output [7:0] hh,
    output [7:0] mm,
    output [7:0] ss); 
    
    wire [3:0] h1,h2,m1,m2,s1,s2;
    wire en1,en2,en3,en4,en5;
    
    assign en1 = (ena && s1 == 9);
    assign en2 = (en1 && s2 == 5);
    assign en3 = (en2 && m1 == 9);
    assign en4 = (en3 && m2 == 5);
    
    wire pm_toggle_ena = (hh == 8'h11) && en4;
always @(posedge clk) begin
    if (reset)
        pm <= 1'b0;
    else if (pm_toggle_ena)
        pm <= ~pm;
end    
    BCD #(.cnt(4'd9)) bcd1(clk,reset,ena,s1);
    BCD #(.cnt(4'd5)) bcd2(clk,reset,en1,s2);
    BCD #(.cnt(4'd9)) bcd3(clk,reset,en2,m1);
    BCD #(.cnt(4'd5)) bcd4(clk,reset,en3,m2);
    counter12 cnt_hrs(clk,reset,en4,hh);
    
    assign {ss,mm} = {s2, s1,m2, m1};  
endmodule

module counter12 (
    input clk,
    input reset,
    input enable,
    output reg [7:0] s);
    
    always @(posedge clk) begin
        if (reset) begin
            s <= 8'h12; 
        end
        else if (enable) begin
            if (s == 8'h12) begin
                s <= 8'h01;
            end
            else if (s == 8'h09) begin
                s <= 8'h10;
            end
            else begin
                s <= s + 1'h1; 
            end
        end
    end
endmodule

module BCD #(parameter cnt = 4'd9)(
    input clk,
    input reset,
    input en,
    output reg [3:0] q);

    always @(posedge clk) begin
        if (reset) begin
            q <= 4'b0; 
        end
        else if (en) begin 
            if (q == cnt) begin
                q <= 4'b0; 
            end
            else begin
                q <= q + 4'b1;
            end end end 
endmodule
