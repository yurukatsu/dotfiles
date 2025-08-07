# dotfiles root path (leave unchanged)
export TZ="Asia/Tokyo"
export DOTFILES_PATH="${HOME}/dotfiles"

# ──────────────────────────────────
# 1. Import common functions
# ──────────────────────────────────
source "${DOTFILES_PATH}/shells/common/functions.sh"
print_success "Imported common functions"

# ──────────────────────────────────
# 2. Load aliases
# ──────────────────────────────────
source "${DOTFILES_PATH}/shells/common/aliases.sh"
print_success "Loaded aliases"

# ──────────────────────────────────
# 3. Proxy setup (toggle with true/false)
#    When ENABLE_PROXY is "true", proxy.sh will be sourced
# ──────────────────────────────────
export ENABLE_PROXY=${ENABLE_PROXY:-"false"}  # true: enable proxy, false: disable
if [ "${ENABLE_PROXY}" = "true" ]; then
  source "${DOTFILES_PATH}/shells/common/proxy.sh"
  print_success "Proxy settings applied" 🌐
fi

# ──────────────────────────────────
# 4. Settings to use software
# ──────────────────────────────────
# mise
if [ -x "${HOME}/.local/bin/mise" ]; then
  export PATH="${HOME}/.local/share/mise/shims:${HOME}/.local/bin:${PATH}"
  print_success "Added mise and local bin to PATH" "🛠️ "
fi
# cargo
if [ -f "${HOME}/.cargo/env" ]; then
  source "${HOME}/.cargo/env"
  print_success "Added cargo to PATH" "🦀"
fi

# ──────────────────────────────────
# 99. Customize prompt with Starship
#     This must be the last step to ensure all previous settings are applied
# ──────────────────────────────────
change_theme() {
  local theme_name="$1"
  if [ -z "${theme_name}" ]; then
    echo "No theme name provided. Using default: yellow"
    theme_name="yellow"
  fi
  export STARSHIP_THEME="${theme_name}"
  source "${HOME}/.zshrc"
}

if [ -f "${HOME}/.config/starship/${STARSHIP_THEME}.toml" ]; then
  print_success "Starship theme ${STARSHIP_THEME} is set" "🌟"
else
  print_warning "Starship theme ${STARSHIP_THEME} not found, using default theme" "⚠️"
  export STARSHIP_THEME="yellow"
fi

export STARSHIP_CONFIG="${HOME}/.config/starship/${STARSHIP_THEME}.toml"

if command -v starship >/dev/null 2>&1; then
  eval "$(starship init zsh)"
  print_success "Starship initialized" "🌟"
else
  print_warning "Starship not found, please install it first" "⚠️"
fi
