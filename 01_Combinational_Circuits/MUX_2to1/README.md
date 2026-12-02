\# 2:1 Multiplexer (MUX) — Verilog HDL



\## Overview



This project implements a \*\*2:1 Multiplexer (MUX)\*\* using Verilog HDL. The design is developed and simulated using AMD Xilinx Vivado.



A multiplexer is a combinational circuit that selects one of two input signals based on a select signal and forwards the selected input to the output.



\## Circuit Function



The circuit has three inputs:



\- `a` — Data input 0

\- `b` — Data input 1

\- `s` — Select signal



And one output:



\- `y` — Selected output



\### Boolean Expression



\\\[

Y = \\overline{S}A + SB

\\]



\### Truth Table



| A | B | S | Y |

|---|---|---|---|

| 0 | 0 | 0 | 0 |

| 0 | 1 | 0 | 0 |

| 1 | 0 | 0 | 1 |

| 1 | 1 | 0 | 1 |

| 0 | 0 | 1 | 0 |

| 0 | 1 | 1 | 1 |

| 1 | 0 | 1 | 0 |

| 1 | 1 | 1 | 1 |



\## RTL Implementation



```verilog

module mux\_2to1(

&#x20;   input a, b, s,

&#x20;   output wire y

);



assign y = s ? b : a;



endmodule

