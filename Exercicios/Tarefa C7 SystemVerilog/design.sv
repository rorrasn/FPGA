// Code your design here
module somador_subtrator (
    input a, b, m, te,        
    output s, ts
);

  assign s = (te^a^b);
  assign ts = (b&te) | (m^a) & (b|te);
  
endmodule
