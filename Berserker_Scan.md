# Berserker Scan

![Berserker Banner](https://raw.githubusercontent.com/ARDX-Art/Berserker-Scan/main/banner.png) <!-- Placeholder for banner image -->

## Descripción

**Berserker Scan** es una herramienta de línea de comandos escrita en Bash que actúa como una interfaz interactiva para diversas funcionalidades de escaneo de red utilizando `nmap` y `macchanger`. Diseñada para simplificar las tareas de reconocimiento y evasión, esta herramienta ofrece un menú intuitivo para realizar diferentes tipos de escaneos, detección de sistemas operativos, ejecución de scripts de Nmap, personalización de escaneos y cambio de direcciones MAC.

## Características

-   **Escaneo Simple**: Escaneo rápido de puertos utilizando Nmap (`-F`).
-   **Escaneo Sigiloso (SYN)**: Realiza un escaneo SYN sigiloso (`-sS`).
-   **Escaneo de Evasión**: Incluye técnicas como fragmentación (`-f`), señuelos (`-D RND:3`) y omisión de descubrimiento de host (`-Pn`).
-   **Detección de SO**: Identifica el sistema operativo del objetivo (`-O`).
-   **Escaneo de Scripts**: Ejecuta scripts de Nmap (NSE) por defecto, vulnerabilidades, seguros o personalizados.
-   **Escaneo Manual**: Permite construir comandos Nmap personalizados paso a paso, seleccionando tipos de escaneo, puertos, scripts y técnicas de evasión.
-   **Cambio de MAC**: Cambia la dirección MAC de una interfaz de red cada 5 segundos (`macchanger -r`).
-   **Interfaz de Usuario Interactiva**: Menú basado en texto para una fácil navegación y selección de opciones.

## Requisitos

Para ejecutar Berserker Scan, necesitas tener instaladas las siguientes herramientas en tu sistema:

-   **Nmap**: Herramienta de código abierto para exploración de red y auditoría de seguridad.
    -   Instalación en Debian/Ubuntu: `sudo apt install nmap`
    -   Instalación en Arch Linux: `sudo pacman -S nmap`
-   **Macchanger**: Utilidad para ver, modificar y manipular la dirección MAC de las interfaces de red.
    -   Instalación en Debian/Ubuntu: `sudo apt install macchanger`
    -   Instalación en Arch Linux: `sudo pacman -S macchanger`

## Instalación

1.  **Clonar el repositorio (o descargar el script):**
    ```bash
    git clone https://github.com/ARDX-Art/Berserker-Scan.git
    cd Berserker-Scan
    ```
    *(Nota: El script original fue proporcionado como un archivo adjunto, por lo que se asume que el usuario lo tiene localmente. Se incluye una instrucción de clonación para un contexto de repositorio de GitHub.)*

2.  **Dar permisos de ejecución al script:**
    ```bash
    chmod +x berserker.sh
    ```

## Uso

Para iniciar la herramienta, simplemente ejecuta el script desde tu terminal:

```bash
./berserker.sh
```

Una vez iniciado, se te presentará un menú principal donde podrás elegir el tipo de escaneo o función que deseas realizar.

### Menú Principal

```
=== Main Menu ===
[1] Simple Scan
[2] Stealth Scan (SYN)
[3] Evasion Scan
[4] OS Detection
[5] Scripts Scan
[6] Manual Scan
[7] Mac Changer (every 5s)
[8] Exit
```

### Tipos de Escaneo Detallados

#### 1. Escaneo Simple

Realiza un escaneo rápido de los puertos más comunes en el objetivo especificado. Utiliza la opción `-F` de Nmap.

#### 2. Escaneo Sigiloso (SYN)

Ejecuta un escaneo SYN (`-sS`), que es a menudo menos detectable que un escaneo TCP completo. Requiere privilegios de `sudo`.

#### 3. Escaneo de Evasión

Ofrece varias técnicas para intentar evadir la detección:
-   **Fragmentación (`-f`)**: Divide los paquetes en fragmentos más pequeños.
-   **Escaneo con Señuelos (`-D RND:3`)**: Utiliza direcciones IP aleatorias como señuelos para ocultar la IP real del atacante.
-   **Omitir Descubrimiento de Host (`-Pn`)**: Asume que el host está activo, evitando la fase de ping inicial.
-   **Combinar Todas**: Aplica todas las técnicas de evasión (puede ser lento).

#### 4. Detección de SO

Intenta determinar el sistema operativo del objetivo utilizando la opción `-O` de Nmap.

#### 5. Escaneo de Scripts

Permite ejecutar scripts del motor de scripts de Nmap (NSE):
-   **Default**: Ejecuta scripts NSE por defecto.
-   **Vuln**: Ejecuta scripts para detectar vulnerabilidades conocidas.
-   **Safe**: Ejecuta scripts que son considerados seguros y no intrusivos.
-   **Manual**: Permite especificar un script de Nmap personalizado.

#### 6. Escaneo Manual

Una opción avanzada para construir comandos Nmap personalizados. Puedes añadir:
-   **Tipo de Escaneo**: SYN (`-sS`), TCP (`-sT`), UDP (`-sU`), Agresivo (`-A`).
-   **Puertos**: Puertos principales (`-F`), todos los puertos (`-p-`), o puertos personalizados.
-   **Scripts**: Scripts por defecto, de vulnerabilidades, seguros o personalizados.
-   **Evasión**: Fragmentación (`-f`), señuelos (`-D RND:3`), omitir ping (`-Pn`), o todas las anteriores.

#### 7. Cambiador de MAC (cada 5s)

Esta función te permite cambiar automáticamente la dirección MAC de una interfaz de red seleccionada cada 5 segundos. Es útil para mantener el anonimato o para probar configuraciones de red.

## Autor

-   **Ardx_Mx**
    -   GitHub: [https://github.com/ARDX-Art](https://github.com/ARDX-Art)

## Licencia

Este proyecto está bajo la licencia [MIT License](LICENSE). Consulta el archivo `LICENSE` para más detalles. <!-- Placeholder, as no license file was provided -->

---

**Nota**: El uso de esta herramienta debe realizarse de manera ética y legal, solo en redes y sistemas para los que se tenga autorización explícita. El autor no se hace responsable del uso indebido de esta herramienta.
