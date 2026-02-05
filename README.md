# LDPC_encoder
Low Density Parity Check algorithm is prominently used in 5G NR (data channels), Wi-Fi (802.11n/ac/ax), satellite communication (DVB-S2), and flash-memory storage

---

## Implemented Versions

### 1. Minimal 4×8 LDPC Encoder
- **Base graph:** 4 message nodes, 4 parity nodes
- **Purpose:** Algorithm understanding and RTL bring-up
- **Parity generation:** Iterative (P1 → P2 → P3 → P4)
- **Control:** Clocked FSM
- **Zc:** Configurable
- **Status:** Functional, simulated

---

### 2. Wi-Fi–Style Encoder (In Progress)
- Uses base-graph text format with `-1` entries
- Base graph imported via Python-generated SystemVerilog package
- Focus on scalability beyond toy examples
- **Note:** Semantics differ from 5G NR and are explicitly acknowledged

---

### 3. 5G NR Encoder (Planned)
- Target standard: **3GPP TS 38.212**
- Base Graph 1 / Base Graph 2
- No `-1` entries (as per NR specification)
- Clean separation of algorithm and control logic

---

### 4. AXI-Stream Encoder (Planned)
- Streaming interface
- Throughput-oriented architecture
- Suitable for system-level integration

---

## Architecture Overview

- **Design style:** Clocked, FSM-based
- **Encoding method:** Iterative parity computation
- **Data handling:** Base graph driven via SV package
- **Pipeline:** ❌ Not pipelined (sequential parity generation)
- **Parallelism:** Limited, version-dependent

This design prioritizes **clarity and correctness** over raw throughput in early versions.

---

## Base Graph Handling

- Base graphs are stored as **text files**
- A Python script converts them into a **SystemVerilog package**
- RTL modules consume the package without modification

This mirrors **real-world data-driven RTL design practices**.

---

## Verification

- **Testbench:** SystemVerilog
- **Golden reference:** MATLAB
- **Verification method:** Waveform-based comparison (current)

> ⚠️ Self-checking testbenches and scoreboards are **planned but not yet implemented**.

---

## Toolchain

- **HDL:** SystemVerilog
- **Simulator:** Vivado Simulator
- **Reference model:** MATLAB
- **Synthesis:** Not performed yet

---

## Limitations (Current)

- No synthesis or timing reports
- No self-checking testbench
- No rate matching or puncturing
- Limited throughput (sequential design)
- AXI-stream and NR versions still under development

---

## Intended Audience

- VLSI / FPGA engineers
- Communication systems learners
- Interviewers evaluating RTL design depth
- Engineers interested in algorithm-to-hardware translation

---

## Future Work

- Add self-checking testbench with automatic pass/fail
- Synthesis results (LUTs, FFs, latency)
- True pipelined architecture
- Full 5G NR compliance
- AXI-stream integration

---

## License

License not yet selected.

---

## Author’s Intent

This repository demonstrates the ability to:
- Understand LDPC encoding at algorithmic level
- Translate specifications into clean RTL
- Build scalable, data-driven hardware designs
- Evolve from educational models to real-world architectures
