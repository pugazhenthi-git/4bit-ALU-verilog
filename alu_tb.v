module alu_tb;
reg[3:0]A;
reg[3:0]B;
reg[2:0]OP;

wire[3:0]Result;
wire Carry;

alu uut(
    .A(A),
    .B(B),
    .OP(OP),
    .Result(Result),
    .Carry(Carry)
);
initial begin
 $dumpfile("alu.vcd");
 $dumpvars(0,alu_tb);

 A=4'b0101;
 B=4'b0011;
 OP=3'b000;#10;
 OP=3'b001;#10;
 OP=3'b010;#10;
 OP=3'b011;#10;
 OP=3'b100;#10;
 OP=3'b101;#10;
 OP=3'b110;#10;
 OP=3'b111;#10;

 $finish;
 end
 endmodule