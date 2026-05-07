#!/usr/bin/env bash
# Ghostty Theme 一键安装脚本
# 将配置文件符号链接到对应位置，已有文件会备份为 .bak

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

backup_and_link() {
    local src="$1"
    local dst="$2"

    mkdir -p "$(dirname "$dst")"

    if [ -e "$dst" ] || [ -L "$dst" ]; then
        echo "  备份 $dst -> ${dst}.bak"
        mv "$dst" "${dst}.bak"
    fi

    ln -s "$src" "$dst"
    echo "  链接 $src -> $dst"
}

echo "=== Ghostty Theme Installer ==="
echo

# Ghostty config
echo "[1/4] Ghostty 配置..."
backup_and_link "$SCRIPT_DIR/ghostty/config" "$HOME/.config/ghostty/config"

# Ghostty themes
echo "[2/4] Ghostty 主题..."
mkdir -p "$HOME/.config/ghostty/themes"
for theme in "$SCRIPT_DIR"/ghostty/themes/*; do
    name="$(basename "$theme")"
    backup_and_link "$theme" "$HOME/.config/ghostty/themes/$name"
done

# Starship
echo "[3/4] Starship 配置..."
backup_and_link "$SCRIPT_DIR/starship/starship.toml" "$HOME/.config/starship.toml"
backup_and_link "$SCRIPT_DIR/starship/starship.toml" "$HOME/.config/starship-light.toml"
backup_and_link "$SCRIPT_DIR/starship/starship.toml" "$HOME/.config/starship-dark.toml"

# Zsh
echo "[4/4] Zsh 配置..."
backup_and_link "$SCRIPT_DIR/zshrc" "$HOME/.zshrc"

echo
echo "安装完成! 请重启 Ghostty 终端使配置生效。"
