# UVM-Based-Memory-Verification
UVM-based verification of a parameterized single-port synchronous memory using SystemVerilog.

# UVM-Based Memory Verification

## Project Overview

This project focuses on the RTL design and functional verification of a parameterized single-port synchronous memory using Verilog HDL and SystemVerilog with the UVM (Universal Verification Methodology).

A UVM-based verification environment was developed to validate memory read and write operations through constrained-random stimulus, transaction monitoring, scoreboard-based checking, and functional coverage.

## Design Features

- Parameterized single-port synchronous memory.
- Supports read and write operations.
- SystemVerilog interface for DUT and testbench communication.
- UVM-based verification environment.

## UVM Testbench Architecture

The verification environment consists of the following components:

- **Sequence Item:** Defines memory read and write transactions.
- **Sequence:** Generates memory transactions.
- **Sequencer:** Controls transaction flow to the driver.
- **Driver:** Drives transactions to the DUT through the virtual interface.
- **Monitor:** Observes DUT interface activity and publishes transactions.
- **Agent:** Groups the sequencer, driver, and monitor.
- **Scoreboard:** Compares DUT responses against the reference model.
- **Coverage:** Measures functional coverage of read/write operations and address scenarios.
- **Environment:** Integrates the agent, scoreboard, and coverage components.
- **Test:** Configures and executes the verification environment.

## Verification Approach

- Developed constrained-random read and write transactions.
- Verified memory functionality using a reference model.
- Checked read data using the UVM scoreboard.
- Collected functional coverage for read/write operations and memory addresses.
- Analyzed simulation results and debugged functional issues.

## Simulation Results

| Metric | Result |
|---|---:|
| Functional Coverage | 100% |
| Scoreboard Matches | 10 |
| Scoreboard Mismatches | 0 |
| Test Status | PASS |

The verification test completed with 10 successful scoreboard matches and zero mismatches. The functional coverage report reached 100%.

## Tools and Technologies

- **HDL:** Verilog
- **Verification Language:** SystemVerilog
- **Methodology:** UVM 1.2
- **Simulation Tools:** QuestaSim / ModelSim
- **EDA Tools:** Synopsys

## Key Learning Outcomes

- Practical understanding of UVM testbench architecture.
- Experience with transaction-based verification.
- Implementation of a reference-model-based scoreboard.
- Functional coverage collection and analysis.
- Debugging and simulation-based verification.

## Author

**Architha Kanchanapally**

[GitHub](https://github.com/Archithakanchanapally08)  
[LinkedIn](https://www.linkedin.com/in/archithakanchanapally/)
