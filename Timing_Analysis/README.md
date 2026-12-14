# Timing analysis

Timing was examined at the pre-CTS, post-CTS, post-route and final sign-off stages. The values below are taken from the corresponding Cadence reports. The post-route and final sign-off results are separate reports/runs and should not be read as one continuous optimisation sequence.

| Stage/report | Setup WNS | Hold WNS | Observation |
|---|---:|---:|---|
| Genus displayed setup path | +1.550 ns | — | Displayed path marked MET |
| Pre-CTS | -3.565 ns | -0.076 ns | 749 setup and 1,024 hold violations in the overall view |
| Optimised pre-CTS summary | +0.020 ns | — | Zero violations in the displayed summary |
| Post-CTS hold summary | — | +0.037 ns | Zero hold violations in the displayed summary |
| Post-route | -0.077 ns | +0.040 ns | 64 setup violations; zero hold violations |
| Final sign-off report | -0.004 ns | +0.040 ns | 34 overall setup violations; zero hold violations |

The final sign-off report also records setup TNS of -0.081 ns. Its register-to-register path group has a setup WNS of +0.668 ns with zero violations. Hold timing passes in the final sign-off report, but overall setup timing is not fully closed.

## Timing and connectivity screenshots

### Pre-CTS

![Pre-CTS setup](Screenshots/prectsSETUP.png)

![Pre-CTS hold](Screenshots/prectsHOLD.png)

### Post-CTS

![Post-CTS setup summary](Screenshots/setupafterprects.png)

![Post-CTS hold](Screenshots/holdaftercts.png)

### Post-route

![Post-route setup](Screenshots/postroutesetup.png)

![Post-route hold](Screenshots/postroutehold.png)

### Final sign-off and connectivity

![Final sign-off timing](Screenshots/signoff%20timing.png)

![Connectivity verification](Screenshots/connectivityverify.png)

The clock constraint used for the 100 MHz target is in [Constraints/constraints.sdc](../Constraints/constraints.sdc).
