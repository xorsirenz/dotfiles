export SHELL=/bin/zsh
export EDITOR=nvim

export PATH="$PATH:$HOME/.local/bin"

export GOPATH="$HOME/.go"
export PATH="$PATH:$GOPATH/bin"

export ZVM_INSTALL="$HOME/.zvm/self"
export PATH="$HOME/.zvm/bin:$ZVM_INSTALL:$PATH"

# Qt dark theme support
export QT_QPA_PLATFORM=wayland
export QT_QPA_PLATFORMTHEME=qt6ct
export QT_STYLE_OVERRIDE=kvantum

# Qt applications prefer dark mode
export QT_QPA_PLATFORMTHEME=qt6ct

export SDL_VIDEO_MINIMIZE_ON_FOCUS_LOSS=0

if [ "$(tty)" = "/dev/tty1" ]; then
    exec ~/.local/bin/dwl-start
fi

# ZVM
export ZVM_INSTALL="$HOME/.zvm/self"
if [ -d "$ZVM_INSTALL" ]; then
  export PATH="$PATH:$HOME/.zvm/bin"
  export PATH="$PATH:$ZVM_INSTALL"
fi
