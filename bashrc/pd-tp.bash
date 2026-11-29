tp() {
    local target=$(pd get "$1")
    if [ -n "$target" ] && [ -d "$target" ]; then
        cd "$target"
    else
        echo "Error: Directory not found or not registered."
    fi
}
