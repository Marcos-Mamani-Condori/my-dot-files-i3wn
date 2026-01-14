#!/usr/bin/env bash

# Configuracion
theme="$HOME/.config/rofi/wifi/style-1.rasi"

# 1. Escaneo inicial
notify-send "Wi-Fi" "Buscando redes..."

# Generar lista de redes (Formato: 🔒 SSID)
# Usamos caracteres especiales que sabemos cuanto miden para no fallar al cortar
wifi_list=$(nmcli --fields "SECURITY,SSID" device wifi list | sed 1d | sed 's/  */ /g' | sed -E "s/WPA*.?\S/🔒/g" | sed "s/^--/🔓/g" | sed "s/🔒  🔒/🔒/g" | sed "/--/d")

# Opciones de Cabecera
connected=$(nmcli -fields WIFI g)
if [[ "$connected" =~ "enabled" ]]; then
    toggle="✈️  Apagar Wi-Fi"
elif [[ "$connected" =~ "disabled" ]]; then
    toggle="🚀  Encender Wi-Fi"
fi

# 2. MENU PRINCIPAL
chosen_network=$(echo -e "$toggle\n$wifi_list" | uniq -u | rofi -dmenu -theme "$theme" -i -selected-row 1 -p "Wi-Fi: " )

# --- ARREGLO DEL NOMBRE (CRITICO) ---
# En lugar de cortar por numero de caracteres (que fallaba), usamos 'sed'
# para borrar cualquier cosa que NO sea letra o numero al principio.
# Esto elimina el candado (🔒) y el espacio, dejando el nombre intacto.
read -r chosen_id <<< "$(echo "$chosen_network" | sed 's/^[^a-zA-Z0-9]*//')"

if [ "$chosen_network" = "" ]; then
    exit
elif [ "$chosen_network" = "🚀  Encender Wi-Fi" ]; then
    nmcli radio wifi on
    notify-send "Wi-Fi" "Encendido"
elif [ "$chosen_network" = "✈️  Apagar Wi-Fi" ]; then
    nmcli radio wifi off
    notify-send "Wi-Fi" "Apagado"
else
    # --- LOGICA DE CONEXION ---
    success_message="Conectado a \"$chosen_id\""

    # Si tiene candado 🔒
    if [[ "$chosen_network" =~ "🔒" ]]; then
        # Ver si ya está guardada
        if nmcli -g NAME connection | grep -wxq "$chosen_id"; then
            nmcli connection up id "$chosen_id" && notify-send "Wi-Fi" "$success_message"
        else
            # --- VENTANA DE CONTRASEÑA BONITA ---
            # Usamos theme-str para forzar una ventana tipo "Popup" centrada y limpia
            # Sin lista, solo la caja de entrada, con un mensaje claro.
            wifi_password=$(rofi -dmenu \
                -p "🔑 Clave para $chosen_id" \
                -theme "$theme" \
                -theme-str 'window {width: 400px; height: 100px; border-radius: 10px;}' \
                -theme-str 'mainbox {children: [ "inputbar" ]; padding: 25px;}' \
                -theme-str 'inputbar {children: [ "prompt", "entry" ];}' \
                -theme-str 'entry {placeholder: "Escribe la contraseña...";}' \
                -password )
            
            if [ -n "$wifi_password" ]; then
                notify-send "Wi-Fi" "Conectando a $chosen_id..."
                if nmcli device wifi connect "$chosen_id" password "$wifi_password"; then
                    notify-send "Wi-Fi" "$success_message"
                else
                    notify-send "Error" "No se pudo conectar. Verifica la clave."
                fi
            fi
        fi
    else
        # Red Abierta
        nmcli device wifi connect "$chosen_id" && notify-send "Wi-Fi" "$success_message"
    fi
fi
