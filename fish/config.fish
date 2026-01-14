if status is-interactive
    # 1. Integración con PYWAL (Vital para que se vean los colores)
    # Esto lee la secuencia de colores generada por la imagen
    cat ~/.cache/wal/sequences &

    # 2. Iniciar Zoxide (Reemplaza al comando 'cd')
    zoxide init fish | source

    # 3. Iniciar Atuin (Historial mágico con Ctrl+R)
    atuin init fish | source

    # 4. Alias para Lazygit (Opcional, para escribir menos)
    alias lg="lazygit"

    # 5. Desactivar el mensaje de bienvenida de Fish
    set fish_greeting
    # Inicio con Fastfetch (Estilo OzozFetch)
    fastfetch --logo-type small --structure Title:Separator:OS:Kernel:WM:CPU:GPU:Uptime:Shell:Colors
end
