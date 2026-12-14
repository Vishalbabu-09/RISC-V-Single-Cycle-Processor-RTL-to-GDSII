# Logic synthesis

Logic synthesis and technology mapping were performed in Cadence Genus for the 90 nm GPDK design.

## Reported synthesis results

| Metric | Result |
|---|---:|
| Mapped cell count | 3,388 |
| Cell area | 38,486.850 (library-reported units) |
| Total power | 3.37072 mW |
| Displayed setup-path slack | +1.550 ns |

## Synthesis evidence

![Generic synthesis](generic%20synthesis.png)

![Synthesis mapping](synthesis%20map.png)

![Mapped RISC-V netlist](RISCV_netlist.png)

![Top-level netlist](top_netlist.png)

### Area, power and timing

![Area report](presyn_area.png)

![Power report](presyn_power.png)

![Timing report](presyn_timing.png)

### Analysis setup

![MMMC setup](After%20MMMC.png)

The remaining screenshots in this folder record the synthesis scripts and related tool setup.
