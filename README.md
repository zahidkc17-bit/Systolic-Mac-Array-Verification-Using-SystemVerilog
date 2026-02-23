# Parameterized Weight Stationary Systolic MAC Array

## 📌 Project Overview
This repository contains the RTL design (Verilog) and a complete Object-Oriented Verification Environment (SystemVerilog) for a Parameterized 4x4 Weight Stationary Systolic Array. The architecture is optimized for high-throughput matrix multiplication operations, a core component in modern AI/ML hardware accelerators.

## 🛠️ Hardware Architecture (RTL)
* Design Pattern: Weight Stationary Systolic Array
* Processing Element (PE): Custom 2-stage pipelined architecture with column accumulators.
* Datapath: Handles 8-bit signed inputs with 20-bit accumulators to prevent overflow during maximum saturation.
* Performance Metrics: * Pipeline Latency: 13 clock cycles

### 🔬 Architectural Exploration: Output Stationary PE
Before scaling to the full Weight Stationary array, a standalone Output Stationary Processing Element was designed and verified. 
* Purpose: To evaluate trade-offs in systolic dataflows and verify component-level arithmetic constraints.
* Included Files: The repository contains SV testbench specifically targeting this single Output Stationary PE to demonstrate fundamental MAC (Multiply-Accumulate) verification independent of the array routing logic.

## 🔍 Verification Environment (SystemVerilog OOP)
The design is verified using a robust, class-based SystemVerilog testbench built from scratch, mimicking standard UVM architectural phases.

### Testbench Components:
* Transaction Class: Defines the randomized data items (inputs/weights).
* Generator & Driver: Utilizes Constrained Random Generation to dynamically calculate parameterized boundary limits, aggressively stressing the 20-bit accumulators.
* Monitor & Scoreboard: Captures cycle-accurate pipeline outputs and performs automated checking against a golden reference model.

### Functional Coverage
Achieved 100% Functional Coverage through a comprehensive Covergroup model:
* Custom Bins: Engineered to capture critical corner-case data (absolute maximum/minimum boundaries, zero injections).

## 💻 Tools & Technologies
* RTL Design: Verilog
* Verification: SystemVerilog (OOP, Assertions, Functional Coverage, Constrained Randoms)
* Simulation/Waveforms: Mentor Graphics QuestaSim / ModelSim

## 🚀 How to Run Simulation
1. Clone the repository: git clone https://github.com/yourusername/Systolic-MAC-Array-Verification.git
2. Compile the design and testbench files in QuestaSim/ModelSim.(SV verification files of weight stationary MAC array will have name starting with mac)
3. Run the simulation using mac_top.sv as the top-level module.
4. View the generated transcript for Scoreboard Pass/Fail metrics and Coverage reports.

---
*Designed and Verified by Muhammed Zahid K C*
