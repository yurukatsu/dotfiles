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
# 5. Git configuration
# ──────────────────────────────────
export GIT_CONFIG_GLOBAL_TYPE=${GIT_CONFIG_GLOBAL_TYPE:-"personal"} # work or personal
if [ "${GIT_CONFIG_GLOBAL_TYPE}" = "personal" ]; then
  export GIT_CONFIG_GLOBAL="${HOME}/.gitconfig"
else
  export GIT_CONFIG_GLOBAL="${HOME}/.gitconfig_${GIT_CONFIG_GLOBAL_TYPE}"
fi
print_success "Set GIT_CONFIG_GLOBAL to ${GIT_CONFIG_GLOBAL}" "🐙"

change_git_config() {
  local config_file_type="$1"
  if [ -z "${config_file_type}" ]; then
    print_info "No config file type provided. Using default: personal"
    config_file_type="personal"
  fi
  if [ "${config_file_type}" = "personal" ]; then
    config_file="${HOME}/.gitconfig"
  else
    config_file="${HOME}/.gitconfig_${config_file_type}"
  fi
  if [ ! -f "${config_file}" ]; then
    print_error "Git config file ${config_file} does not exist. Please create it first." ❌
    return 1
  fi
  if [ ! -r "${config_file}" ]; then
    print_error "Git config file ${config_file} is not readable. Please check permissions." ❌
    return 1
  fi
  export GIT_CONFIG_GLOBAL="${config_file}"
  print_success "Git global config set to ${GIT_CONFIG_GLOBAL}" "🐙"
}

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
  source "${HOME}/.bashrc"
}
export STARSHIP_THEME=${STARSHIP_THEME:-"yellow"}

if [ -f "${HOME}/.config/starship/${STARSHIP_THEME}.toml" ]; then
  print_success "Starship theme ${STARSHIP_THEME} is set" "🌟"
else
  print_warning "Starship theme ${STARSHIP_THEME} not found, using default theme" "⚠️"
  export STARSHIP_THEME="yellow"
fi

export STARSHIP_CONFIG="${HOME}/.config/starship/${STARSHIP_THEME}.toml"

if command -v starship >/dev/null 2>&1; then
  eval "$(starship init bash)"
  print_success "Starship initialized" "🌟"
else
  print_warning "Starship not found, please install it first" "⚠️"
fi
