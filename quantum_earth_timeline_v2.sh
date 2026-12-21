#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
V1_SCRIPT="${SCRIPT_DIR}/quantum_earth_timeline.sh"

RUN_V1=1
ALBEDO="0.30"
EMISSIVITY="0.612"
ETA="0.95"
F_SW="0.01"
V1_ARGS=()

while [[ $# -gt 0 ]]; do
  case "$1" in
    --skip-v1)
      RUN_V1=0
      shift
      ;;
    --albedo)
      ALBEDO="$2"
      shift 2
      ;;
    --emissivity)
      EMISSIVITY="$2"
      shift 2
      ;;
    --shield-eta)
      ETA="$2"
      shift 2
      ;;
    --solar-wind)
      F_SW="$2"
      shift 2
      ;;
    --)
      shift
      V1_ARGS=("$@")
      break
      ;;
    *)
      V1_ARGS+=("$1")
      shift
      ;;
  esac
done

if [[ "$RUN_V1" -eq 1 ]]; then
  if [[ -f "$V1_SCRIPT" ]]; then
    echo "=== [v1] Output di quantum_earth_timeline.sh ==="
    if ! bash "$V1_SCRIPT" "${V1_ARGS[@]}"; then
      echo "Notice: v1 finished with a non-zero code; proceeding with the module v2." >&2
    fi
    echo
  else
    echo "Notice: file not found (${V1_SCRIPT}); executing module only v2." >&2
  fi
fi

compute_spherical_thermal_balance() {
  local albedo="$1"
  local emissivity="$2"
  local eta="$3"
  local f_sw="$4"

  awk -v a="$albedo" -v eps="$emissivity" -v eta="$eta" -v fsw="$f_sw" '
    BEGIN {
      R = 6.371e6
      rc = 3.480e6
      S0 = 1361.0
      sigma = 5.670374e-8
      C_eff = 2.0e8
      T_now = 288.15
      sec_per_year = 31557600.0

      p_solar = (S0 / 4.0) * (1.0 - a)
      f_core_boundary = 0.3017
      p_geo = f_core_boundary * ((rc / R) ^ 2)
      p_mag = fsw * (1.0 - eta)

      p_in = p_solar + p_geo + p_mag
      p_out = eps * sigma * (T_now ^ 4)
      net_flux = p_in - p_out

      dT_per_year = (net_flux / C_eff) * sec_per_year
      T_eq = (p_in / (eps * sigma)) ^ 0.25

      printf "P_in=%.4f W/m^2 | P_mag=%.5f W/m^2 | Net=%.4f W/m^2 | dT/dt=%.5f K/yr | T_eq=%.2f K (%.2f C)\n",
             p_in, p_mag, net_flux, dT_per_year, T_eq, (T_eq - 273.15)
    }'
}

echo "=== [v2] Spherical thermal balance ==="
compute_spherical_thermal_balance "$ALBEDO" "$EMISSIVITY" "$ETA" "$F_SW"
