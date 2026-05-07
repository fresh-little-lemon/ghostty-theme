# Ghostty Theme Configuration

Ghostty 终端的完整配置包，包含 Ghostty 主题、Starship 提示符和 Zsh 配置。

## 包含内容

```
ghostty-theme/
├── ghostty/
│   ├── config                  # Ghostty 主配置文件
│   └── themes/
│       ├── claudeish-dark      # Claude 风格暗色主题
│       ├── cursor-light        # Cursor IDE 风格亮色主题
│       └── cursor-night        # Cursor IDE 风格暗色主题
├── starship/
│   └── starship.toml           # Starship 提示符配置 (Gruvbox Dark 风格)
├── zshrc                       # Zsh 配置文件
├── install.sh                  # 一键安装脚本
└── README.md
```

## 主题说明

### Ghostty 主题

- **claudeish-dark** — 深色主题，灵感来自 Claude 的配色，橙色光标 (`#d97757`)，深黑背景 (`#141413`)
- **cursor-light** — 亮色主题，灵感来自 Cursor IDE，暖色调、大地色系
- **cursor-night** — cursor-light 的暗色搭档

Ghostty 配置了自动跟随系统深浅色模式切换：
```
theme = dark:claudeish-dark,light:cursor-light
```

### Starship 提示符

使用 Gruvbox Dark 调色板的 Powerline 风格提示符，显示：
- OS 图标 + 用户名
- 当前目录
- Git 分支和状态
- 编程语言版本 (C/C++/Rust/Go/Node/Python/Java/Kotlin/Haskell/PHP)
- Docker/Conda/Pixi 环境
- 当前时间

### Zsh 配置

- `eza` 作为 `ls` 替代（带图标和颜色）
- 自动根据系统深浅色切换 Starship 配置
- zsh-autosuggestions + zsh-syntax-highlighting
- Ctrl+Backspace 删除整个单词
- Ctrl+Left/Right 按单词移动光标

## 前置依赖

```bash
# Ghostty 终端
# https://ghostty.org

# Starship 提示符
curl -sS https://starship.rs/install.sh | sh

# Zsh 插件
sudo apt install zsh-autosuggestions zsh-syntax-highlighting

# eza (可选，ls 的现代替代)
sudo apt install eza

# Nerd Font (提示符图标需要)
# 推荐: JetBrains Mono Nerd Font / FiraCode Nerd Font
# https://www.nerdfonts.com/
```

## 安装

### 方式一：使用安装脚本

```bash
chmod +x install.sh
./install.sh
```

脚本会将配置文件符号链接到对应位置，已有配置会备份为 `.bak`。

### 方式二：手动安装

#### 1. Ghostty 配置

```bash
# 复制 Ghostty 主配置
cp ghostty/config ~/.config/ghostty/config

# 复制主题文件
mkdir -p ~/.config/ghostty/themes
cp ghostty/themes/* ~/.config/ghostty/themes/
```

#### 2. Starship 配置

Starship 配置需要复制三份（主配置 + 深色/亮色变体，用于 zsh 自动切换）：

```bash
cp starship/starship.toml ~/.config/starship.toml
cp starship/starship.toml ~/.config/starship-light.toml
cp starship/starship.toml ~/.config/starship-dark.toml
```

> 如果需要为深色/亮色模式分别定制 Starship 配色，可以分别编辑 `starship-light.toml` 和 `starship-dark.toml`。

#### 3. Zsh 配置

```bash
cp zshrc ~/.zshrc
```

#### 4. 重启 Ghostty

关闭并重新打开 Ghostty 终端即可生效。

## 自定义

### 切换默认暗色主题

编辑 `ghostty/config`，将 `dark:claudeish-dark` 替换为 `dark:cursor-night`：

```
theme = dark:cursor-night,light:cursor-light
```

### 修改 Starship 调色板

编辑 `starship/starship.toml` 中的 `[palettes.gruvbox_dark]` 部分。

### 去掉不需要的 zsh 环境检测

`zshrc` 中包含了 ROS、xmake、nvm、brew、conda 等环境的条件加载，如果不需要可以删除对应的 `if` 块。
