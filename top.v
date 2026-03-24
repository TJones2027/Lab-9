module top(
    input [15:0] sw,   // 16 Switches
    input btnC,        // Center Button
    output [15:0] led  // 16 LEDs
);
    // Part 1: Connect a single D-Latch to the first few IOs
    d_latch part1(
        .D(sw[0]),
        .E(btnC),
        .Q(led[0]),
        .NotQ(led[1])
    );

    // Part 2: Connect the 4-byte system to the rest of the IOs
    memory_system part2(
        .data(sw[15:8]),   // Top 8 switches for data input
        .addr(sw[7:6]),     // Switches 7 and 6 for address
        .store(btnC),       // Center button to save
        .memory(led[15:8])  // Top 8 LEDs to show stored data
    );
endmodule
