# --- MODO ECO ---
alias eco='\
echo 40 | sudo tee /sys/devices/system/cpu/intel_pstate/max_perf_pct >/dev/null && \
for i in $(seq 4 11); do echo 0 | sudo tee /sys/devices/system/cpu/cpu$i/online >/dev/null; done && \
for c in /sys/devices/system/cpu/cpu[0-9]*; do \
  if [ "$(cat $c/online 2>/dev/null)" = "1" ]; then \
    echo power | sudo tee $c/cpufreq/energy_performance_preference >/dev/null; \
  fi; \
done && \
echo "Modo eco activado: solo 4 núcleos activos, CPU limitada al 40%, EPP=power"'

# --- MODO PERFORMANCE ---
alias performance='\
echo 100 | sudo tee /sys/devices/system/cpu/intel_pstate/max_perf_pct >/dev/null && \
for i in $(seq 4 11); do echo 1 | sudo tee /sys/devices/system/cpu/cpu$i/online >/dev/null; done && \
for c in /sys/devices/system/cpu/cpu[0-9]*; do \
  echo balance_performance | sudo tee $c/cpufreq/energy_performance_preference >/dev/null; \
done && \
echo "Modo rendimiento activado: 12 hilos activos, CPU al 100%, EPP=balance_performance"'

# Evitar problemas de historial entre múltiples sesiones
shopt -s histappend
PROMPT_COMMAND='history -a; history -n'
