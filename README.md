# ⚙️ MSI Tweaks (Linux)

Configuraciones y scripts para optimizar consumo y rendimiento en portátil MSI bajo Linux.

---

## 🚀 Funcionalidades

### 🧠 CPU

Comandos definidos en `bashrc`:

* `eco` → limita CPU al 40% + reduce núcleos
* `performance` → CPU al máximo rendimiento

---

### 🎮 GPU (NVIDIA + Intel)

Uso de `envycontrol`:

* Solo Intel:

```bash
sudo envycontrol -s integrated
```

* Modo híbrido (recomendado):

```bash
sudo envycontrol -s hybrid --rtd3
```

---

### ⚡ Automatización por cargador

En la carpeta [`acpi/`](./acpi) se incluyen scripts que:

* Detectan conexión/desconexión del cargador
* Ajustan automáticamente los núcleos de la CPU

📄 Documentación completa:
👉 [`acpi/auto.md`](./acpi/auto.md)

---

## 📦 Requisitos

```bash
sudo apt install acpid powermgmt-base
```

---

## 🛠️ Instalación rápida

```bash
# Copiar scripts
sudo cp acpi/power_source.sh /etc/acpi/
sudo cp acpi/power_source /etc/acpi/events/
sudo cp acpi/cpu_power_save.sh /usr/local/bin/

# Permisos
sudo chmod +x /etc/acpi/power_source.sh
sudo chmod +x /usr/local/bin/cpu_power_save.sh

# Activar servicio
sudo systemctl restart acpid
```

---

## 🧠 Notas

* Pensado para CPUs multinúcleo (ej: 12 hilos)
* Ajustar rangos de CPU según hardware
* Alternativas más avanzadas:

  * `tlp`
  * `auto-cpufreq`

---

## 📌 Objetivo

Equilibrar:

* 🔋 Consumo en batería
* ⚡ Rendimiento en corriente

sin depender de herramientas pesadas.
