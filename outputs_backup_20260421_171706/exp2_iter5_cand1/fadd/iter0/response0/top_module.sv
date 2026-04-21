module top_module (
	input a,
	input b,
	input cin,
	output cout,
	output sum
);
    // Sum is the XOR of a, b, and cin
    assign sum = a ^ b ^ cin;
    
    // Cout is the OR of (a AND b), (b AND cin), and (a AND cin)
    assign cout = (a & b) | (b & cin) | (a & cin);
endmodule
