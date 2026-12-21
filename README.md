# Quantum-Earth-Timeline-Calculator
Quantum Probabilistic Analysis of Planetary Habitability &amp; Extinction Events

This project combines physics, mathematics, and simulation. Structure analysis for scientific and realistic development.
Reliability Assessment
Level of reliability: Moderate-low for accurate predictions, but high educational and demonstrative value
Critical Factors:

Complexity of chaotic systems: Geological and astronomical events are difficult to predict in the long term
Lack of precise data: Many parameters would require continuous observations
Probabilistic nature: The result will be a statistical estimate, not a precise date

The project can be very valuable as:

Educational tool on planetary vulnerability
Simulation of "what-if" scenarios
Demonstration of complex probabilistic calculations

Factors to Consider

1. Geological Factors :

- Tectonic movement (supervolcano risk: Yellowstone, Campi Flegrei)
- Magnetic reversal (ongoing, could complete in 1,000-2,000 years)
- Global seismic activity

2. Astronomical Factors

- Asteroid impacts (NASA NEO database)
- Orbital variation (Milanković cycles)
- Solar expansion (in ~5 billion years)
- Nearby supernova events

3. Climate Factors

- Global warming
- Ocean acidification
- Climate tipping points

4. Anthropogenic Factors

- Nuclear risk
- Bioengineering
- Uncontrolled AI
- Resource depletion

5. Quantum/Physical Factors

- Quantum vacuum decay (theoretical)
- Higgs field fluctuations
- Unexpected cosmic events

6. Monte Carlo Simulation

- 10,000+ iterations
- Probability distribution for each event
- Statistical aggregation of results

7. Quantum Component

- Using quantum fluctuations to model uncertainty
- Simulation of "wave function collapse" for critical events
- Entanglement between related factors (e.g., climate-geology)


## Spherical Energy Balance & Magnetic Shielding Hypothesis (v2)

To test the hypothesis that partial weakenings of Earth's magnetic shield
directly increase crustal temperatures by admitting more solar energy, v2
models Earth as a sphere of radius $R = 6.371 \times 10^6\text{ m}$ with an
internal core radius $r_c$ and a geomagnetic shielding factor $\eta(B) \in [0, 1]$:

$$C \frac{dT}{dt} = \frac{S_0}{4}(1 - \alpha) + F_{\text{geo}}\left(\frac{r_c}{R}\right)^2 + F_{\text{sw}}\,[1 - \eta(B)] - \varepsilon \sigma T^4$$

- $C$ ($\text{J}\,\text{m}^{-2}\,\text{K}^{-1}$): effective areal heat capacity of the surface layer (atmosphere, upper ocean, and shallow crust).
- $T$ ($\text{K}$): global mean surface temperature.
- $S_0 \approx 1361\text{ W}\,\text{m}^{-2}$: total solar irradiance (uncharged photons, unaffected by magnetic field $\vec{B}$); the factor $1/4$ projects the solar disk area ($\pi R^2$) onto the full spherical surface ($4\pi R^2$).
- $\alpha \approx 0.30$: planetary Bond albedo (reflected fraction).
- $F_{\text{geo}}(r_c/R)^2 \approx 0.09\text{ W}\,\text{m}^{-2}$: mean geothermal heat flux reaching the surface from the interior.
- $F_{\text{sw}}$ ($\text{W}\,\text{m}^{-2}$): average charged-particle solar wind and storm power density modulated by magnetic shielding $\eta(B)$.
- $\varepsilon$ (dimensionless, $\approx 0.61$ effective) and $\sigma = 5.670374 \times 10^{-8}\text{ W}\,\text{m}^{-2}\,\text{K}^{-4}$: effective emissivity (capturing greenhouse trapping) and Stefan-Boltzmann constant.

Because $F_{\text{sw}}$ is orders of magnitude smaller than $(S_0/4)(1-\alpha)$ and deposits energy mostly in the upper atmosphere, lowering $\eta(B)$ primarily increases radiation and geomagnetic infrastructure risk rather than directly heating the crust.

### Usage (`quantum_earth_timeline_v2.sh`)

`quantum_earth_timeline_v2.sh` wraps `quantum_earth_timeline.sh` and then computes the spherical energy balance. Keep both files in the same directory and make `v2` executable:

```bash
chmod +x quantum_earth_timeline_v2.sh
```

Run both `v1` and `v2` with default baseline values:

```bash
./quantum_earth_timeline_v2.sh
```

Test custom parameters or forward extra arguments to `v1` after `--`:

```bash
./quantum_earth_timeline_v2.sh --shield-eta 0.20 --solar-wind 0.05 --
```

Run only the `v2` thermal balance module without executing `v1`:

```bash
./quantum_earth_timeline_v2.sh --skip-v1 --emissivity 0.606
```

#### Options

| Flag | Default | Description |
| --- | --- | --- |
| `--albedo <val>` | `0.30` | Planetary Bond albedo (`0` to `1`). |
| `--emissivity <val>` | `0.612` | Effective infrared emissivity (greenhouse trapping). |
| `--shield-eta <val>` | `0.95` | Geomagnetic shielding efficiency (`0` = no shield, `1` = full). |
| `--solar-wind <val>` | `0.01` | Charged-particle solar wind power density ($\text{W}\,\text{m}^{-2}$). |
| `--skip-v1` | off | Skips running `quantum_earth_timeline.sh` and runs only `v2`. |
| `--` | none | Forwards all remaining arguments directly to `quantum_earth_timeline.sh`. |

#### Example Output (`--skip-v1`)

Baseline run (`--albedo 0.30 --emissivity 0.612 --shield-eta 0.95 --solar-wind 0.01`):

```text
=== [v2] Bilancio termico sferico ===
P_in=238.2655 W/m^2 | P_mag=0.00050 W/m^2 | Net=-0.9766 W/m^2 | dT/dt=-0.15410 K/yr | T_eq=287.86 K (14.71 C)
```

Weakened shield with stronger solar wind (`--skip-v1 --shield-eta 0.20 --solar-wind 0.05`):

```text
=== [v2] Bilancio termico sferico ===
P_in=238.3050 W/m^2 | P_mag=0.04000 W/m^2 | Net=-0.9371 W/m^2 | dT/dt=-0.14786 K/yr | T_eq=287.87 K (14.72 C)
```

Slightly lower effective emissivity (`--skip-v1 --emissivity 0.606`):

```text
=== [v2] Bilancio termico sferico ===
P_in=238.2655 W/m^2 | P_mag=0.00050 W/m^2 | Net=1.3689 W/m^2 | dT/dt=0.21600 K/yr | T_eq=288.57 K (15.42 C)
```


