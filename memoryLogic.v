

// 1. The Single Bit D-Latch (The smallest unit of memory)
module d_latch(
    input D, E,
    output reg Q,
    output NotQ
);
    always @(D, E) begin
        if (E) begin
            Q <= D; // Update only when Enable (E) is high
        end
    end
    assign NotQ = ~Q;
endmodule

// 2. The 8-Bit Byte Memory (A collection of 8 latches)
module byte_memory(
    input [7:0] data,
    input store,
    output reg [7:0] memory
);
    // This creates an 8-bit wide register that only 
    // updates its value when 'store' is pulsed high.
    always @(data, store) begin
        if (store) begin
            memory <= data;
        end
    end
endmodule

// 3. The 4-Byte Memory System (The controller/manager)
module memory_system(
    input [7:0] data,
    input store,
    input [1:0] addr,
    output [7:0] memory
);
    // Internal wires to connect the sub-modules
    wire [7:0] out0, out1, out2, out3;
    reg s0, s1, s2, s3;

    // --- The Demultiplexer (Routing the 'store' signal) ---
    always @(*) begin
        // Set all to 0 by default so we don't overwrite the wrong byte
        {s3, s2, s1, s0} = 4'b0000; 
        case(addr)
            2'b00: s0 = store;
            2'b01: s1 = store;
            2'b10: s2 = store;
            2'b11: s3 = store;
        endcase
    end

    // --- Instantiate the 4 Bytes of Memory ---
    byte_memory byte0(.data(data), .store(s0), .memory(out0));
    byte_memory byte1(.data(data), .store(s1), .memory(out1));
    byte_memory byte2(.data(data), .store(s2), .memory(out2));
    byte_memory byte3(.data(data), .store(s3), .memory(out3));

    // --- The Multiplexer (Selecting which byte to show) ---
    assign memory = (addr == 2'b00) ? out0 :
                    (addr == 2'b01) ? out1 :
                    (addr == 2'b10) ? out2 : out3;

endmodule
