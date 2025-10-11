module subtratorcompleto (A, B, cin, s, cout);
input A, B, cin;
output s, cout;

assign s = (A^B)^cin; //  (A ⊕ B) ⊕ Cin;
assign cout = (~A&B) | (B&cin) | (~A&cin); //  (~A ∧ B) ∨ (B ∧ Cin) ∨ (~A ∧ Cin);
endmodule