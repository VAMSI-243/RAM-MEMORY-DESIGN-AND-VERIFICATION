# RAM Memory Design and Verification Using SystemVerilog

## Overview
This project focuses on the design of a parameterized Random Access Memory (RAM) using Verilog/SystemVerilog and its functional verification through SystemVerilog testbench techniques. It supports independent read and write operations using address, data, and control signals.

The verification environment uses transaction generation, BFM, monitoring, scoreboard checking, SystemVerilog Assertions (SVA), and functional coverage to validate memory operations and data integrity.

## Key Features

- 32 memory locations, each 8 bits wide.
- 5-bit address and 8-bit data interface.
- Synchronous active-high reset.
- Read and write operations using `wr_rd`.
- Valid-ready handshake mechanism.
- Randomized transaction generation.
- Class-based SystemVerilog testbench.
- Scoreboard-based data checking.
- SystemVerilog Assertions (SVA).
- Functional coverage and QuestaSim UCDB reports.

## ports size

| Signal | Direction | Width | Description |
|---|---|---:|---|
| `clk` | Input | 1 | Clock |
| `rst` | Input | 1 | Synchronous active-high reset |
| `addr` | Input | 5 | Memory address |
| `wdata` | Input | 8 | Write data |
| `rdata` | Output | 8 | Read data |
| `valid` | Input | 1 | Transaction valid |
| `ready` | Output | 1 | Memory ready |
| `wr_rd` | Input | 1 | Read/write selection |

Operation 

| `wr_rd` | Operation |
|---|---|
| `1'b1` | Write |
| `1'b0` | Read |

**Memory capacity:** 32 × 8 = 256 bits  
**Address range:** 0–31

## Verification Architecture

The testbench follows a modular architecture:

| Component | Responsibility |
|---|---|
| `mem_gen` | Generates transactions |
| `mem_bfm` | Drives DUT signals |
| `mem_mon` | Monitors transactions |
| `mem_scb` | Checks expected and actual data |
| `mem_cov` | Collects functional coverage |
| `mem_agent` | Integrates generator, BFM, monitor and coverage |
| `mem_env` | Integrates agent and scoreboard |
| `common` | Maintains shared mailboxes and test information |
| `mem_intrf` | Connects DUT and testbench |

**Communication:** SystemVerilog mailboxes are used for transaction transfer:

- `mbox`: Generator → BFM
- `mbox_mon_cov`: Monitor → Coverage
- `mbox_mon_sbd`: Monitor → Scoreboard

## Assertions and Functional Coverage

Six concurrent assertion scenarios are implemented to check:

- Reset behavior.
- Unknown values on important signals.
- Valid-ready behavior.
- Write address and data validity.
- Read address and data validity.
- Write operation handshake.

Functional coverage tracks read/write operations and memory address access.

```systemverilog
WR_RD: coverpoint tx.wr_rd {
    bins WRITE = {1'b1};
    bins READ  = {1'b0};
}

ADDRESS:coverpoint tx.addr{
			bins addr0={5'b00000};
			bins addr1={5'b00001};   
			bins addr2={5'b00010};   
			bins addr3={5'b00011};
			bins addr4={5'b00100};
			bins addr5={5'b00101};
			bins addr6={5'b00110};
			bins addr7={5'b00111};
			bins addr8={5'b01000};
			bins addr9={5'b01001};
			bins addr10={5'b01010};
			bins addr11={5'b01011};
			bins addr12={5'b01100};
			bins addr13={5'b01101};
			bins addr14={5'b01110};
			bins addr15={5'b01111};
			bins addr16={5'b10000};
			bins addr17={5'b10001};
			bins addr18={5'b10010};
			bins addr19={5'b10011};
			bins addr20={5'b10100};
			bins addr21={5'b10101};
			bins addr22={5'b10110};
			bins addr23={5'b10111};
			bins addr24={5'b11000};
			bins addr25={5'b11001};
			bins addr26={5'b11010};
			bins addr27={5'b11011};
			bins addr28={5'b11100};
			bins addr29={5'b11101};
			bins addr30={5'b11110};
			bins addr31={5'b11111};
		}

```

## Test Scenarios

| Test | Description |
|---|---|
| `1W` | Single write |
| `5W` | Five writes |
| `1W_1R` | One write followed by one read |
| `5W_5R` | Five writes followed by five reads |
| `NW_NR` | N writes followed by N reads |
| `Unknown` | Default generator scenario |

### Scoreboard

An associative array stores expected memory data:

```systemverilog
int asso[*];
```

The scoreboard updates expected data during writes and compares read data against the stored values. It also tracks matching and mismatching transactions.

## Project Structure

```text
RAM-Memory-Design-and-Verification/
├── 01_RTL/
│   └── mem.sv
├── 02_TESTBENCH/
│   ├── common_cclass.sv
│   ├── mem_interface.sv
│   ├── mem_gen.sv
│   ├── mem_bfm.sv/
│   ├── mem_mon.sv/
│   ├── mem_sbd.sv/
│   ├── mem_cov.sv/
│   ├── mem_agent.sv/
│   ├── mem_env.sv/
│   └── tb.sv/
├── 03_ASSERTIONS/
│   └── mem_assert.sv
├── 04_SIMULATION/
│   ├── cov_run.do
│   └── memory.do
├── 05_COVERAGE_REPORTS/
│   ├── 1W.ucdb
│   ├── 5W.ucdb
│   ├── 1W_1R.ucdb
│   ├── 5W_5R.ucdb
│   ├── NW_NR.ucdb
│   ├── Unknown.ucdb
│   └── final.ucdb
└── README.md
```

## Tools and Technologies

- **HDL:** Verilog
- **Verification:** SystemVerilog
- **Simulation:** QuestaSim
- **Testbench:** Class-based SystemVerilog
- **Communication:** Mailboxes
- **Assertions:** SVA
- **Coverage:** Functional and Code Coverage
- **Reports:** UCDB
- **Automation:** QuestaSim DO Scripts

## Simulation Results

### Coverage Reports

<img width="835" height="792" alt="coverage1" src="https://github.com/user-attachments/assets/f78027e5-a238-46cc-a119-622e0390a1c8" />
<img width="1046" height="814" alt="image" src="https://github.com/user-attachments/assets/6c1652a4-cfe4-469f-bc6e-6226a1ea366a" />
<img width="1013" height="390" alt="image" src="https://github.com/user-attachments/assets/b5d75b97-8832-471e-9689-47413adc0f4c" />



### Additional Coverage Reports

**Branch Coverage**

<img width="1029" height="615" alt="image" src="https://github.com/user-attachments/assets/39f5651c-a1bf-4ae7-8d39-35bd13437d6d" />


**Conditional Coverage**

<img width="1003" height="773" alt="image" src="https://github.com/user-attachments/assets/347f3816-5edb-4a2d-a4fc-23d909a460c3" />
<img width="1003" height="339" alt="image" src="https://github.com/user-attachments/assets/2384d425-b64a-4ee8-a518-dab2af57332b" />

**Toggle Coverage**

<img width="1053" height="821" alt="image" src="https://github.com/user-attachments/assets/76cb726d-a12e-4e6f-81b3-4b2d5297bae0" />

**Statement Coverage**

<img width="1043" height="839" alt="image" src="https://github.com/user-attachments/assets/337ef1f1-0dc1-48aa-a0d9-76ba5e7fef82" />

**Assertion Report**

<img width="998" height="291" alt="image" src="https://github.com/user-attachments/assets/d99e2337-8884-4120-a628-44a5471e132f" />

**Code Coverage**

<img width="1279" height="893" alt="code coverage" src="https://github.com/user-attachments/assets/a4913288-2685-4f8f-bf6b-f55319484396" />



## Conclusion

This project demonstrates the design and verification of synchronous RAM using Verilog and SystemVerilog. It provides practical experience with modular testbench development, randomized testing, scoreboard-based checking, assertions, and coverage-driven verification using QuestaSim.
