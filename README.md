# UART Transmitter and Receiver using Verilog HDL

A beginner-level RTL design of a UART (Universal Asynchronous Receiver/Transmitter) using Verilog HDL. This project implements separate transmitter and receiver modules with a loopback testbench for functional verification.

## Project Overview

UART is an asynchronous serial communication protocol used to exchange data between digital devices.

This project demonstrates an 8-bit UART transmitter and receiver using the 8N1 frame format. The transmitter converts parallel data into serial data, and the receiver reconstructs the received serial data into an 8-bit parallel output.

## Features

- 8-bit UART transmitter
- 8-bit UART receiver
- FSM-based RTL implementation
- Configurable clock cycles per bit
- 8N1 frame format
- LSB-first data transmission
- Receiver data-valid indication
- Loopback testbench
- VCD waveform generation

## UART Frame Format

The project uses the 8N1 UART frame format.

| Field | Description |
|---|---|
| Start bit | 1 bit (logic 0) |
| Data bits | 8 bits, LSB first |
| Parity bit | None |
| Stop bit | 1 bit (logic 1) |

## Design Modules

### 1. UART Transmitter (`uart_tx.v`)

Converts 8-bit parallel input data into a serial data stream.

### 2. UART Receiver (`uart_rx.v`)

Receives serial data and reconstructs the original 8-bit parallel data.

### 3. Testbench (`uart_tb.v`)

Connects the transmitter output directly to the receiver input in a loopback configuration and checks the received data.

## Project Structure

```text
uart-verilog-project/
├── rtl/
│   ├── uart_tx.v
│   └── uart_rx.v
├── testbench/
│   └── uart_tb.v
├── simulation/
│   ├── README.md
│   └── uart_waveform.jpeg
├── README.md
└── LICENSE
```

## Simulation and Verification

The design is simulated using Icarus Verilog through EDA Playground.

The testbench uses the following data values:

| Test Case | Transmitted Data | Expected Received Data |
|---|---|---|
| 1 | `8'hA5` | `8'hA5` |
| 2 | `8'h3C` | `8'h3C` |
| 3 | `8'h00` | `8'h00` |
| 4 | `8'hFF` | `8'hFF` |

The simulation waveform is generated in VCD format and can be inspected using EPWave.

## Simulation Waveform

See the [Simulation Documentation](simulation/README.md) for the simulation setup and waveform.

## Tools and Technologies

- Verilog HDL
- EDA Playground
- Icarus Verilog
- EPWave
- GitHub

## Learning Outcomes

- Understanding UART serial communication
- Learning RTL design using Verilog HDL
- Understanding finite state machines
- Writing Verilog testbenches
- Performing functional simulation
- Inspecting digital waveforms

## Future Improvements

- Add receiver input synchronization
- Implement parity-bit support
- Add framing error detection
- Improve receiver sampling robustness
- Explore FPGA implementation

## Author

**Sachin Chandra**

B.Tech – Electronics Engineering (VLSI Design & Technology)

GitHub: [sachinC6](https://github.com/sachinC6)

Previous Project: [4-bit Verilog ALU](https://github.com/sachinC6/4-bit-verilog-alu)
