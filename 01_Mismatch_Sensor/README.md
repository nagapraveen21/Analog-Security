# Project 1: Silicon Mismatch Characterization & Pelgrom’s Law Validation in SKY130

## Overview
In hardware security, **Physically Unclonable Functions (PUFs)** generate cryptographic keys on the fly by exploiting uncontrollable atomic manufacturing variations, such as Random Dopant Fluctuations (RDF), inside CMOS transistors rather than storing secret keys in non-volatile memory.

This project implements a differential sub-threshold mismatch sensor in the open-source **SkyWater 130nm (SKY130)** PDK to quantify process-induced threshold voltage mismatch ($\Delta V_{th}$) and experimentally verify **Pelgrom’s Law** across transistor gate-area scaling.

---

## Circuit Architecture & Physics
The testbench consists of two identically sized diode-connected NMOS transistors (`sky130_fd_pr__nfet_01v8`) biased in weak inversion ($I_{bias} = 100\text{ nA}$) from a 1.8 V supply.

![Circuit Schematic](images/schematic.svg)

In weak inversion, the drain current of a MOSFET is governed by:

$$I_D = I_0 \left(\frac{W}{L}\right) \exp\left(\frac{V_{GS} - V_{th}}{n V_T}\right)$$

Because both devices are diode-connected ($V_{GS} = V_{DS} = V_{out}$) and biased with equal currents ($I_1 = I_2 = 100\text{ nA}$), common-mode terms cancel out when taking the differential output voltage:

$$\Delta V = V_{out1} - V_{out2} \approx V_{th1} - V_{th2} = \Delta V_{th}$$

According to **Pelgrom’s Law**, the standard deviation of this mismatch scales inversely with the square root of the active transistor gate area:

$$\sigma(\Delta V_{th}) = \frac{A_{Vth}}{\sqrt{W \cdot L}}$$

---

## Simulation Methodology
* **Schematic Capture:** Xschem (`mismatch_sensor.sch`)
* **Circuit Simulator:** NGSPICE (`ngbehavior=hsa` compatibility mode)
* **Process Design Kit:** SkyWater 130nm (`sky130A`, Monte Carlo mismatch corner `mc_mm_switch=1`, process corner `mc_pr_switch=0`)
* **Statistical Analysis:** MATLAB (`analyze_mismatch.m`)
* **Sample Size:** $N = 500$ Monte Carlo iterations per sizing configuration to mimic 500 fabricated dies.

---

## Experimental Results

Two transistor sizing configurations were evaluated to test a **16x increase in active gate area** while keeping channel length constant ($L = 0.15\text{ }\mu\text{m}$):

| Configuration | Transistor Sizing | Active Gate Area ($W \cdot L$) | Mean Offset ($\mu$) | Mismatch Std Dev ($\sigma$) | Bit-1 Bias ($\Delta V > 0$) |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Run 1 (Minimum Size)** | $W = 0.42\text{ }\mu\text{m}, L = 0.15\text{ }\mu\text{m}, mult = 1$ | $0.063\text{ }\mu\text{m}^2$ | $-1.974\text{ mV}$ | **39.881 mV** | 47.60% |
| **Run 2 (16x Area Scaled)** | $W = 1.68\text{ }\mu\text{m}, L = 0.15\text{ }\mu\text{m}, mult = 4$ | $1.008\text{ }\mu\text{m}^2$ | $+0.580\text{ mV}$ | **10.935 mV** | 51.80% |

### Mismatch Distributions

| Minimum Size ($0.063\text{ }\mu\text{m}^2$) | 16x Area Scaled ($1.008\text{ }\mu\text{m}^2$) |
| :---: | :---: |
| ![Minimum Size Histogram](images/mismatch_W042_L015.png) | ![16x Scaled Histogram](images/mismatch_W168_L015_m4.png) |

### Key Observations
1. **Unbiased Entropy Source:** Both runs exhibit near-zero mean offset ($\mu \approx 0\text{ mV}$) and a Bit-1 uniformity close to the ideal 50%, confirming the absence of systematic circuit bias.
2. **Pelgrom’s Law Scaling:** Increasing active gate area by **16x** reduced the mismatch standard deviation by **3.65x** ($39.881\text{ mV} \rightarrow 10.935\text{ mV}$), aligning closely with the theoretical $\sqrt{16} = 4.0\text{x}$ reduction (with minor deviation attributable to weak-inversion current-factor mismatch $\Delta\beta/\beta$ and finite sample size $N = 500$).
3. **Design Trade-off for PUFs:** While precision analog blocks scale up area to suppress offset, PUF entropy cells deliberately employ minimum-area devices to maximize $\sigma(\Delta V)$ and improve bit stability against thermal noise.

---

## Repository Structure
```text
01_mismatch_sensor/
├── xschem/
│   └── mismatch_sensor.sch        # Xschem schematic with SKY130 MC control loop
├── matlab/
│   ├── analyze_mismatch.m         # Statistical analysis & Gaussian fitting script
│   ├── mc_results.txt             # 500-run Monte Carlo output (W=0.42u, L=0.15u)
│   └── mc_results_16x.txt         # 500-run Monte Carlo output (W=1.68u, L=0.15u, mult=4)
├── images/
│   ├── schematic.svg              # Vector circuit schematic export
│   ├── mismatch_W042_L015.png     # Histogram for minimum-size pair
│   └── mismatch_W168_L015_m4.png  # Histogram for 16x area-scaled pair
└── README.md
```

---

## How to Reproduce
1. Open `xschem/mismatch_sensor.sch` inside an environment with `sky130A` and `ngspice` configured (e.g., `IIC-OSIC-TOOLS`).
2. Ensure `.spiceinit` contains:
   ```spice
   set ngbehavior=hsa
   ```
3. Generate the netlist and run the simulation to output `mc_results.txt` ($500$ Monte Carlo iterations).
4. Run `matlab/analyze_mismatch.m` in MATLAB to compute $\mu$, $\sigma$, Bit-1 uniformity, and plot the Gaussian distribution.
