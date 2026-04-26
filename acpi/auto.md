En /etc/acpi/events/power_source:

event=ac_adapter
action=/etc/acpi/power_source.sh %e



Y dentro de /etc/acpi/power_source.sh:


#!/bin/bash

# Log para debug
echo "$(date) - ACPI event detected: $*" >> /var/log/power_source.log

# Ejecutar tu script de ahorro de CPU
/usr/local/bin/cpu_power_save.sh


Y dentro de /usr/local/bin/cpu_power_save.sh:


#!/bin/bash

if on_ac_power; then
  # En corriente, habilitar todos los núcleos
  for i in {1..11}; do
    echo 1 > /sys/devices/system/cpu/cpu$i/online
  done
else
  # En batería, deshabilitar núcleos altos
  for i in {4..11}; do
    echo 0 > /sys/devices/system/cpu/cpu$i/online
  done
fi
