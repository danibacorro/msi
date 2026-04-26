# ⚡ Automatización ACPI (CPU según cargador)

Este sistema ajusta automáticamente los núcleos activos de la CPU en función de si el portátil está conectado a la corriente o funcionando con batería.

---

## 🧩 Funcionamiento

```text
ACPI (evento cargador)
→ /etc/acpi/events/power_source
→ /etc/acpi/power_source.sh
→ /usr/local/bin/cpu_power_save.sh
```

---

## ⚙️ Configuración

### 1. Evento ACPI

Archivo:

```bash
/etc/acpi/events/power_source
```

Contenido:

```bash
event=ac_adapter
action=/etc/acpi/power_source.sh %e
```

---

### 2. Script intermedio

Archivo:

```bash
/etc/acpi/power_source.sh
```

Contenido:

```bash
#!/bin/bash

# Log para debug
echo "$(date) - ACPI event detected: $*" >> /var/log/power_source.log

# Ejecutar script principal
/usr/local/bin/cpu_power_save.sh
```

---

### 3. Script principal (CPU)

Archivo:

```bash
/usr/local/bin/cpu_power_save.sh
```

Contenido:

```bash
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
```

---

## 📦 Requisitos

```bash
sudo apt install acpid powermgmt-base
sudo systemctl enable acpid
sudo systemctl start acpid
```

---

## 🧪 Verificación

Ver eventos:

```bash
acpi_listen
```

Ver logs:

```bash
cat /var/log/power_source.log
```

---

## ⚠️ Notas

* El script asume CPUs `0–11` (12 hilos)
* Ajustar según el equipo:

  ```bash
  nproc
  ```
* Requiere permisos root (gestionado por `acpid`)

---

## 🧠 Resumen

* 🔌 Con cargador → todos los núcleos activos
* 🔋 En batería → reducción de núcleos para ahorrar energía

Sistema simple, sin dependencias complejas y fácilmente portable.
