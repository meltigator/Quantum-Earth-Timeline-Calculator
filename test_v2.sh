#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
V2_SCRIPT="${SCRIPT_DIR}/quantum_earth_timeline_v2.sh"

assert_contains() {
  local output="$1"
  local expected="$2"
  local label="$3"

  if [[ "$output" != *"$expected"* ]]; then
    echo "FAIL [${label}]: atteso '${expected}', ottenuto:" >&2
    echo "$output" >&2
    exit 1
  fi
  echo "PASS [${label}]"
}

# 1. Baseline con --skip-v1
out_base="$(bash "$V2_SCRIPT" --skip-v1)"
assert_contains "$out_base" "P_in=238.2655 W/m^2" "default P_in"
assert_contains "$out_base" "P_mag=0.00050 W/m^2" "default P_mag"

# 2. Scudo indebolito e vento solare più alto
out_shield="$(bash "$V2_SCRIPT" --skip-v1 --shield-eta 0.20 --solar-wind 0.05)"
assert_contains "$out_shield" "P_mag=0.04000 W/m^2" "weakened shield P_mag"

# 3. Variazione emissività (effetto serra) e albedo
out_eps="$(bash "$V2_SCRIPT" --skip-v1 --emissivity 0.606)"
assert_contains "$out_eps" "Net=1.3689 W/m^2" "emissivity Net"

out_alb="$(bash "$V2_SCRIPT" --skip-v1 --albedo 0.28)"
assert_contains "$out_alb" "P_in=245.0705 W/m^2" "albedo P_in"

# 4. Verifica inoltro argomenti dopo -- verso v1 in sandbox temporanea
tmp_dir="$(mktemp -d)"
trap 'rm -rf "$tmp_dir"' EXIT
cp "$V2_SCRIPT" "${tmp_dir}/quantum_earth_timeline_v2.sh"
cat > "${tmp_dir}/quantum_earth_timeline.sh" <<'EOF'
#!/usr/bin/env bash
echo "MOCK_V1_ARGS:$*"
EOF

out_fwd="$(bash "${tmp_dir}/quantum_earth_timeline_v2.sh" --shield-eta 0.50 -- --iterations 500)"
assert_contains "$out_fwd" "MOCK_V1_ARGS:--iterations 500" "forward args after --"
assert_contains "$out_fwd" "P_mag=0.00500 W/m^2" "v2 still runs after v1"

echo "Tutti i test superati."
