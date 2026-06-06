puts "Syntesizing"
exec iverilog -g2005-sv -o tb.vcd 2025/Day1/Part1/tb.sv 2025/Day1/Part1/top_module.sv 2>@1

puts "Running simulation"
exec vvp tb.vcd 

puts "Creating wave"
exec gtkwave tb.vcd