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
<img width="1031" height="821" alt="cov2" src="https://github.com/user-attachments/assets/e016947d-b57e-47fc-9f77-512b6047f16f" />
<img width="984" height="385" alt="cov3" src="https://github.com/user-attachments/assets/edf543db-853d-4f7a-a9ea-229dc5a14e12" />


### Additional Coverage Reports

**Branch Coverage**

<img width="965" height="607" alt="branch cov" src="https://github.com/user-attachments/assets/2f72aa2a-ea5e-47bb-958c-029a430d4c10" />

**Conditional Coverage**

<img width="977" height="812" alt="condition1" src="https://github.com/user-attachments/assets/ecbbbe5f-8ecf-486c-b095-8da2176207f4" />
<img width="883" height="314" alt="condition2" src="https://github.com/user-attachments/assets/fa89f2a2-f7e5-46db-b264-3a5666501dbf" />

**Toggle Coverage**

<img width="975" height="826" alt="image" src="https://github.com/user-attachments/assets/e61e947b-fe01-46b1-a539-94ad09dc9031" />

**Statement Coverage**

<img width="1188" height="809" alt="image" src="https://github.com/user-attachments/assets/665f9b56-c247-49dc-ad50-c693f2b7c1fe" />
<img width="1065" height="226" alt="image" src="https://github.com/user-attachments/assets/cee6c93e-c20c-4c6e-a9d8-cf4f2c7e29bd" />

**Code Coverage**

<img width="1279" height="893" alt="code coverage" src="https://github.com/user-attachments/assets/a4913288-2685-4f8f-bf6b-f55319484396" />

**Assertion Report**
<img width="936" height="282" alt="cov4" src="https://github.com/user-attachments/assets/0deb136a-feea-4fc2-ad81-33df50c9076a" />

## Conclusion

This project demonstrates the design and verification of synchronous RAM using Verilog and SystemVerilog. It provides practical experience with modular testbench development, randomized testing, scoreboard-based checking, assertions, and coverage-driven verification using QuestaSim.
