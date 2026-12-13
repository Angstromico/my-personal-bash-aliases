checkport() {
    if [ -z "$1" ]; then
        echo "Error: You must specify a port. Example: checkport 3000"
        return 1
    fi
    sudo ss -tulpn | grep ":$1"
}

# Append code directly to .bashrc and reload the shell configuration
addbash() {
    if [ -z "$1" ]; then
        echo "Error: You must provide the block of code or alias to add."
        echo 'Example: addbash "alias ll='\''ls -la'\''"'
        return 1
    fi
    
    # Add line jump for clarity
    echo "" >> ~/.bashrc
    echo "$1" >> ~/.bashrc
    
    # Reload
    source ~/.bashrc
    echo "Successfully added to ~/.bashrc and reloaded configuration!"
}


# Abre el primer archivo .cbr (orden alfabético) de una carpeta (o del directorio actual)
cbr1() {
    local dir="${1:-.}"
    local files=()
    shopt -s nullglob nocaseglob
    files=("$dir"/*.cbr)
    shopt -u nullglob nocaseglob

    if [ ${#files[@]} -eq 0 ]; then
        echo "No se encontraron archivos .cbr en: $dir" >&2
        return 1
    fi

    mcomix "${files[0]}" >/dev/null 2>&1 &
}

# Abre todos los archivos .cbr de una carpeta (o del directorio actual)
cbrall() {
    local dir="${1:-.}"
    local files=()
    shopt -s nullglob nocaseglob
    files=("$dir"/*.cbr)
    shopt -u nullglob nocaseglob

    if [ ${#files[@]} -eq 0 ]; then
        echo "No se encontraron archivos .cbr en: $dir" >&2
        return 1
    fi

    mcomix "${files[@]}" >/dev/null 2>&1 &
}

mods() {
    xdg-open "$HOME/.steam/debian-installation/steamapps/compatdata/2379780/pfx/drive_c/users/steamuser/AppData/Roaming/Balatro/Mods/" >/dev/null 2>&1 &
}