# 🎲 Verilog Digital Dice

A simple **Digital Dice** implemented using Verilog HDL.

The project generates a random-looking dice value between **1 and 6** whenever the `roll` input is activated.

## 📌 Features

* Verilog HDL implementation
* Dice values from 1 to 6
* Clock-based operation
* Reset input
* Roll input
* Simulation testbench included
* Suitable for FPGA implementation
* Easy-to-understand RTL design

## 📁 Project Structure

```text
digital-dice-verilog/
│
├── README.md
│
├── src/
│   └── digital_dice.v
│
├── simulation/
│   └── digital_dice_tb.v
│
└── output/
    └── expected_output.txt
```

## 🔌 Inputs and Outputs

| Signal  | Direction |  Width | Description                 |
| ------- | --------- | -----: | --------------------------- |
| `clk`   | Input     |  1 bit | System clock                |
| `reset` | Input     |  1 bit | Active-high reset           |
| `roll`  | Input     |  1 bit | Dice roll button            |
| `dice`  | Output    | 3 bits | Dice value from 1 to 6      |
| `valid` | Output    |  1 bit | Indicates a new dice result |

## ⚙️ Working Principle

A continuously running 16-bit counter is used to generate a changing value.

When the `roll` signal is activated, the counter value is converted into a number between 1 and 6.

The generated value is stored in the `dice` output.

The `valid` signal becomes HIGH for one clock cycle to indicate that a new dice value has been generated.

### Dice Output

```text
dice = 001  → 1
dice = 010  → 2
dice = 011  → 3
dice = 100  → 4
dice = 101  → 5
dice = 110  → 6
```

## 🧪 Simulation

The testbench:

1. Generates a 10 ns clock.
2. Applies reset.
3. Activates the roll button.
4. Generates multiple dice results.
5. Displays the dice value in the simulator console.

### Example Simulation Output

```text
Time = 55 ns  : Dice Value = 2
Time = 95 ns  : Dice Value = 6
Time = 135 ns : Dice Value = 4
Time = 175 ns : Dice Value = 1
Time = 215 ns : Dice Value = 5
Time = 255 ns : Dice Value = 3
```

The exact sequence can vary depending on the simulation timing.

## 💻 Tools

This project can be simulated using:

* ModelSim
* QuestaSim
* Vivado Simulator
* Icarus Verilog
* Verilator

## 🚀 Running with Icarus Verilog

Compile:

```bash
iverilog -o dice_sim src/digital_dice.v simulation/digital_dice_tb.v
```

Run:

```bash
vvp dice_sim
```

## 📊 Expected Result

During simulation, every time the `roll` input is activated, the `dice` output should contain a value from:

```text
1, 2, 3, 4, 5, or 6
```

The `valid` output should become HIGH when a new result is generated.

## 🔧 FPGA Implementation

For an FPGA implementation:

```text
clk   → FPGA clock
reset → Push button
roll  → Push button
dice  → LEDs / 7-segment display
valid → Optional LED
```

For a physical FPGA board, the push-button input should preferably be synchronized and debounced.

## 📜 License

This project is open-source and can be used for educational purposes.

## 👨‍💻 Author

Created as a Verilog HDL digital design project.
