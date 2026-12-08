# UART Simulation Documentation

## Simulation Environment

The UART transmitter and receiver are tested using:

- **EDA Playground** – Online Verilog simulation platform
- **Icarus Verilog** – Verilog simulator
- **EPWave** – Waveform viewer

## Testbench Description

The testbench connects the UART transmitter output directly to the UART receiver input in a loopback configuration.

The simulation verifies the transmission and reception of four 8-bit data values:

| Test Case | Transmitted Data | Expected Received Data |
|---|---|---|
| 1 | `8'hA5` | `8'hA5` |
| 2 | `8'h3C` | `8'h3C` |
| 3 | `8'h00` | `8'h00` |
| 4 | `8'hFF` | `8'hFF` |

## UART Configuration

- Data bits: 8
- Start bits: 1
- Stop bits: 1
- Parity: None
- Frame format: 8N1
- Clock cycles per bit: 4 (simulation setting)

## Waveform Generation

The testbench includes waveform generation using:

```verilog
$dumpfile("uart.vcd");
$dumpvars(0, uart_tb);
```

The generated `uart.vcd` file can be viewed using EPWave to observe the serial transmission and reception signals.

## Simulation Results

Simulation results will be added after successful execution and verification of all test cases.

A waveform screenshot will also be included after successful simulation.

## Simulation Waveform

![UART Simulation Waveform](uart_waveform.jpeg)
