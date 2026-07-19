# ⚔️ Berserker Scan

Herramienta interactiva en **Bash** que envuelve **Nmap** en un menú tipo TUI, pensada para agilizar escaneos de red comunes sin tener que recordar todos los flags de memoria.

```
 ██████▒   ████████  ██████▒    ▒████▒   ████████  ██████▒   ██   ███  ████████  ██████▒
 ███████▓  ████████  ███████▓  ▒██████   ████████  ███████▓  ██  ▓██   ████████  ███████▓
 ██   ▒██  ██        ██   ▒██  ██▒  ▒█   ██        ██   ▒██  ██ ▒██▒   ██        ██   ▒██
 ██    ██  ██        ██    ██  ██        ██        ██    ██  ██░██▒    ██        ██    ██
 ██   ▒██  ██        ██   ▒██  ███▒      ██        ██   ▒██  █████     ██        ██   ▒██
 ███████░  ███████   ███████▒  ▒█████▒   ███████   ███████▒  █████     ███████   ███████▒
```

## 📋 Descripción

Berserker Scan es un menú interactivo que centraliza distintos tipos de escaneo de Nmap, más algunas utilidades de red, en una sola interfaz de terminal con colores y navegación por opciones numéricas.

## ✨ Características

- **Simple Scan** — Escaneo rápido con `nmap -F` (top ports).
- **Stealth Scan (SYN)** — Escaneo sigiloso con `nmap -sS` (requiere `sudo`).
- **Evasion Scan** — Técnicas de evasión de firewalls/IDS:
  - Fragmentación de paquetes (`-f --mtu 8`)
  - Escaneo con señuelos (`-D RND:3`)
  - Omisión de descubrimiento de host (`-Pn`)
  - Combinación de todas las anteriores
- **OS Detection** — Detección de sistema operativo (`nmap -O`).
- **Scripts Scan** — Ejecución de scripts NSE:
  - Default, Vuln, Safe
  - Listado de scripts disponibles en `/usr/share/nmap/scripts`
  - Ejecución manual de un script por nombre
- **Manual Scan** — Constructor de comandos Nmap paso a paso:
  - Tipo de escaneo (`-sS`, `-sT`, `-sU`, `-A`)
  - Puertos (top ports, todos los puertos, o rango/lista personalizada)
  - Scripts NSE (default, vuln, safe o manual)
  - Evasión (fragmentación, decoy, skip ping, o todas)
  - Vista previa del comando antes de ejecutarlo
  - Reinicio de opciones seleccionadas
- **Mac Changer** — Cambia la dirección MAC de una interfaz cada 5 segundos (requiere `macchanger` y `sudo`).

## 🔧 Requisitos

- Bash (Linux)
- [Nmap](https://nmap.org/)
- [macchanger](https://github.com/alobbs/macchanger) (solo para la función Mac Changer)
- Permisos `sudo` para los escaneos SYN, evasión completa y el cambio de MAC

## 📦 Instalación

```bash
git clone https://github.com/ARDX-Art/berserker-scan.git
cd berserker-scan
chmod +x berserker.sh
```

## 🚀 Uso

```bash
./berserker.sh
```

Luego navega el menú principal con el número de la opción deseada:

```
[1] Simple Scan
[2] Stealth Scan (SYN)
[3] Evasion Scan
[4] OS Detection
[5] Scripts Scan
[6] Manual Scan
[7] Mac Changer (every 5s)
[8] Exit
```

## ⚠️ Aviso legal

Esta herramienta ejecuta escaneos de red mediante Nmap y puede alterar la dirección MAC de tu interfaz. Úsala **únicamente** en sistemas y redes sobre los que tengas autorización explícita para realizar pruebas. El uso no autorizado de herramientas de escaneo o evasión de detección puede ser ilegal según la jurisdicción.

> **Nota:** Esta herramienta se proporciona "tal cual", con fines educativos y de pruebas autorizadas. **No me hago responsable del uso que se le dé a esta herramienta.** Cualquier uso indebido, ilegal o no autorizado es responsabilidad exclusiva de quien la ejecute.

## 👤 Autor

**Ardx_Mx**
GitHub: [ARDX-Art](https://github.com/ARDX-Art)

## 📄 Licencia

Especifica aquí la licencia de tu proyecto (MIT, GPLv3, etc.).
