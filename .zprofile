export SHELL=/bin/zsh
export EDITOR=nvim

export PATH="$HOME/.local/bin:$PATH"

export GOPATH="$HOME/.go"
export PATH="$GOPATH/bin:$PATH"

# ZVM
export ZVM_INSTALL="$HOME/.zvm/self"
if [ -d "$ZVM_INSTALL" ]; then
  export PATH="$HOME/.zvm/bin:$ZVM_INSTALL:$PATH"
fi

# Qt dark theme support
export QT_QPA_PLATFORM=wayland
export QT_QPA_PLATFORMTHEME=qt6ct
export QT_STYLE_OVERRIDE=kvantum

# SDL
export SDL_VIDEO_MINIMIZE_ON_FOCUS_LOSS=0

#Launch dwl from TTY1
if [ "$(tty)" = "/dev/tty1" ]; then
    exec dwl -s "$HOME/.local/bin/dwl-start"
fi
