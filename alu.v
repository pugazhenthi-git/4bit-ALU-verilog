module alu (
    input [3:0] A,
    input [3:0] B,
    input [2:0] OP,
    output reg [3:0] Result,
    output reg Carry
);

always @(*)begin
Carry=0;
case(OP)
3'b000:begin
{Carry,Result}=A+B;
end
3'b001:begin
{Carry,Result}=A-B;
end
3'b010:begin
{Carry,Result}=A&B;
end
3'b011:begin
{Carry,Result}=A|B;
end
3'b100:begin
{Carry,Result}=A^B;
end
3'b101:begin
{Carry,Result}=~A;
end
3'b110:begin
{Carry,Result}=A<<1;
end
3'b111:begin
{Carry,Result}=A>>1;
end

endcase
end
endmodule