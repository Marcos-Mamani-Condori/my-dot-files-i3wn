# 🐧 Mis Dotfiles de Kali Linux

¡Bienvenido a mi configuración personal de Kali Linux con i3wm!

---


<img src="screenshots/primero.png" width="400"> | <img src="screenshots/segundo.png" width="400"> |
<img src="screenshots/tercero.png" width="400"> |
<img src="screenshots/septimo.png" width="400"> | <img src="screenshots/cuarto.png" width="400"> |<img src="screenshots/quinto.png" width="400"> | <img src="screenshots/sexto.png" width="400"> |
---

## 🛠️ Herramientas Instaladas

Este sistema utiliza un conjunto de herramientas modernas para maximizar la productividad en la terminal y el flujo de trabajo de ciberseguridad:

* **Shell & Navegación:** Fish Shell (con autocompletado) y Zoxide (`z`).
* **Terminal:** Kitty + Zellij (para paneles múltiples).
* **Interfaz:** i3wm, Polybar, Rofi y Picom (transparencias).
* **Seguridad:** ffuf (web fuzzing) y Binwalk.
* **Utilidades:** htop (monitor), Atuin (historial) y Stacer.
* **[Flameshot](https://flameshot.org/):** Herramienta de capturas de pantalla potente pero sencilla. Permite editar, añadir flechas y texto antes de guardar.
* **[CopyQ](https://hluk.github.io/CopyQ/):** Gestor de portapapeles avanzado con historial. Guarda texto, HTML e imágenes para que nunca pierdas lo que copias.
---

## 🎨 Personalización de Colores (Pywal)

Uso **Pywal** para que los colores de mi terminal y ventanas se fusionen automáticamente con el fondo de pantalla.

### 1. Instalación del software:
```bash
sudo apt update
sudo apt install python3-pip
pip3 install pywal
```

### 2. Configuración del Fondo de Pantalla (Obligatorio):
Para que el tema funcione correctamente "de fábrica" con mis configuraciones, la imagen debe estar en esta ubicación exacta y tener este nombre:

* **Ruta:** `/home/marcos123rmc/Pictures/best.png`
* **Nombre de archivo:** `best.png`

> **Nota para avanzados:** Si prefieres usar otra imagen o ruta, puedes modificar la línea `exec_always --no-startup-id wal -i ...` dentro del archivo de configuración de **i3wm** (`~/.config/i3/config`), aunque por defecto está configurado para buscar `best.png`.

---

## 🚀 Cómo usar este Repositorio

Si quieres replicar este entorno en otra máquina:

1.  **Clonar el repo:**
    ```bash
    git clone git@github.com:Marcos-Mamani-Condori/mis-dotfiles.git ~/mis-dotfiles
    ```
2.  **Copiar las carpetas:** Mueve las carpetas de configuración a tu directorio `~/.config/`.
3.  **Reiniciar i3wm:** Presiona `Mod+Shift+r` para cargar los cambios.

---
nota: para que el color de todo el sistema sea segun el fondo de pantalla que se tenga se debe ejecutar este comando una vez configurado todo incluido la ruta de la imagen en pictures y con nombre best.png
wal -c && wal -i /home/nombredeusuario/Pictures/best.png



## 📝 Créditos y Referencias
Este repositorio contiene configuraciones inspiradas o derivadas de los siguientes proyectos:

* **[Alopes01]** ](https://github.com/Alopes01/Dotfiles) - Base para la configuración de `i3wm` y `Polybar`.
