# Timing analysis

Timing values are stage- and report-specific; do not present them as one continuous optimisation sequence.

| Stage/report | Setup WNS | Hold WNS | Observation |
|---|---:|---:|---|
| Genus displayed setup path | +1.550 ns | — | Displayed path marked MET |
| Pre-CTS | -3.565 ns | -0.076 ns | 749 setup and 1,024 hold violations in overall view |
| Optimised pre-CTS summary | +0.020 ns | — | Zero violations in displayed summary |
| Post-CTS hold summary | — | +0.037 ns | Zero hold violations in displayed summary |
| Post-route | -0.077 ns | +0.040 ns | 64 setup violations; zero hold violations |
| Separate final sign-off report | -0.004 ns | +0.040 ns | 34 overall setup violations; zero hold violations |

The final sign-off report also records setup TNS = -0.081 ns and register-to-register setup WNS = +0.668 ns with zero violations. Overall setup timing is not fully closed. The report treats post-route and final sign-off values as separate runs.
