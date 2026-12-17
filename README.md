# B747-100 MBSE: Longitudinal Stability Model in SysML

![SysML](https://img.shields.io/badge/SysML-1.5-0B3D91) ![Method](https://img.shields.io/badge/Method-MagicGrid-blue) ![Tool](https://img.shields.io/badge/Sparx%20EA-17.2-lightgrey) ![MATLAB](https://img.shields.io/badge/MATLAB-R2024b-orange)

A Model-Based Systems Engineering (MBSE) model of the Boeing 747-100's longitudinal dynamics, built in SysML 1.5 with the MagicGrid method in Sparx Enterprise Architect 17.2. Requirements sit at the centre of the model: each one is derived from a stakeholder need, refined into a measurable quantity, computed by a parametric model, and verified by a test case with a recorded verdict.

The model was checked against Etkin and Reid, *Dynamics of Flight: Stability and Control*, Chapter 6, at **Mach 0.8 and 40,000 ft**.

> **Headline result:** the model reproduces the textbook phugoid and short-period roots to within **0.015%**, and its traceability exposed a handling-quality requirement the aircraft does not meet.

![Logical architecture (block definition diagram)](diagrams/MBSE_1_Logical_Architecture_BDD.png)

## What was built

| MagicGrid area | Contents |
| --- | --- |
| Problem domain, black box | Stakeholder needs, system context, use cases, measures of effectiveness (MoEs) |
| Problem domain, white box | Function decomposition and conceptual subsystems |
| System requirements | Eight requirements, SR-01 to SR-08, each derived from a stakeholder need and refined to an MoE |
| Logical architecture | Aircraft system with five subsystems (Aerodynamics, Propulsion, Mass Properties, Flight Control, Flight Mechanics), ten interface blocks, twelve typed flow properties and an internal block diagram |
| Parametric model | Nine constraint blocks and eleven constraint properties, simulated in EA and with the MATLAB R2024b solver |
| System behaviour | Flight envelope state machine with five regimes and seven guarded transitions |
| Verification | Nine test cases, each linked to a requirement with a Verify relationship and a recorded verdict |

## Repository structure

```
model/
  Fixed_wing_Flight_mechanics_model.qea   Enterprise Architect model (375 elements, 23 diagrams)
scripts/
  b747_longitudinal_check.m    Eigenvalues of the Etkin system matrix and the SR-07 match error
  b747_phase_a_verdicts.m      Computes every test case and prints PASS / FAIL verdicts
  b747_moe_baseline.csv        Baseline values of the measures of effectiveness
  SR_System_Requirements.csv   The eight system requirements, ready to import into EA
diagrams/               Key SysML diagrams exported as PNG
docs/
  magicgrid-steps/      Written step documents, from the model charter to verification
  ea-model-reports/     Reports generated from the EA model, organised by MagicGrid package
```

## Key diagrams

**System context: B747 in cruise flight**

![Cruise context IBD](diagrams/MBSE_0_Cruise_Context_IBD.png)

**Internal block diagram of the aircraft system**

![Aircraft system IBD](diagrams/MBSE_2_Aircraft_System_IBD.png)

**Parametric diagram: stability derivatives to measures of effectiveness**

![Parametric MoEs](diagrams/MBSE_3_Parametric_MoEs.png)

**Flight envelope state machine**

![Flight envelope state machine](diagrams/MBSE_4_Flight_Envelope_State_Machine.png)

## Results: verification at Mach 0.8, 40,000 ft

| Requirement | Criterion | Computed | Verdict |
| --- | --- | --- | --- |
| SR-01 Pitch stiffness | Cmα < 0 | −1.023 | ✅ Pass |
| SR-02 Static margin | Kn ≥ 0.05 | 0.208 | ✅ Pass |
| SR-03 Trim elevator | Within deflection limits | No elevator data at M = 0.8 | ⚪ Not evaluated |
| SR-04 Short-period damping | 0.30 ≤ ζ ≤ 2.00 | 0.3865 | ✅ Pass |
| SR-04 Short-period frequency | Inside the Satisfactory region of Etkin Fig 1.5 | ωn = 0.96 rad/s | ❌ Fail |
| SR-05 Phugoid damping | ζ ≥ 0.04 | 0.0489 | ✅ Pass |
| SR-06, SR-08 | By inspection | n/a | ✅ Pass |
| SR-07 Eigenvalue match | Root error ≤ 1% | 0.0147% | ✅ Pass |

| Mode | Textbook roots (Etkin) | Model match |
| --- | --- | --- |
| Phugoid | −0.003289 ± 0.06723i | within 0.015% |
| Short period | −0.3719 ± 0.8875i | within 0.015% |

### Key finding

The SR-04 frequency check fails. The Etkin Fig 1.5 handling-quality contours come from pilot-opinion studies, mostly on fighter aircraft, while a large transport has a short-period frequency near 1 rad/s, below the Satisfactory region. The requirement was kept as agreed and the failure recorded, instead of moving the limit to make the aircraft pass. A failed verdict traces straight back to its requirement, the stakeholder need behind it, and the cause.

## How to explore the model

1. Install Sparx Enterprise Architect (version 17 or later; the trial edition works).
2. Open `model/Fixed_wing_Flight_mechanics_model.qea`.
3. In the Browser window, start from the **Problem Domain** package and follow the MagicGrid packages through to **Verification**.
4. For the demo path, open the *MoE Satisfy* diagram, run the *Static Margin* simulation (it returns 0.208), then open the *Verification Trace* diagram.

## Rerun the numbers without EA

Open MATLAB in the `scripts` folder and run:

```matlab
b747_phase_a_verdicts
```

Expected output:

```
TC-01 SR-01 Cm_alpha = -1.0230             PASS
TC-02 SR-02 Kn = 0.2079                   PASS
TC-03 SR-03                              Not evaluated
TC-04 SR-04 zeta_sp = 0.3865              PASS
TC-05 SR-04 zeta 0.3865, wn 0.9623 rad/s    FAIL
TC-06 SR-05 zeta_ph = 0.0489              PASS
TC-08 SR-07 worst error = 0.0147 %        PASS
```

`b747_longitudinal_check` prints the phugoid and short-period roots with their damping, frequency and match error against Etkin. The values in `b747_moe_baseline.csv` are the same numbers at full precision.

## Scope and limits

- Longitudinal modes only, at one flight condition, using a small-disturbance linear model
- SR-03 is not evaluated because the reference has no elevator data at Mach 0.8
- Flight envelope guard thresholds (stall angle, speeds, thrust) are defined structurally but not yet given values
- The Fig 1.5 region boundaries were read by eye, so that verdict is repeatable but approximate
- Diagrams were produced with the EA trial edition and carry its watermark
- **Next phase:** lateral-directional modes and a Simulink co-simulation

## Reference

B. Etkin and L. D. Reid, *Dynamics of Flight: Stability and Control*, 3rd ed., Wiley, 1996. Chapter 6, Tables 6.1 and 6.2.

## Author

**Moram Divyagnan** · [LinkedIn](http://www.linkedin.com/in/divyagnan-moram)
