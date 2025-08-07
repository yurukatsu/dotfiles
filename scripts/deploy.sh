# Set the path to your dotfiles repository (default: ~/dotfiles)
DOTFILES_PATH="${DOTFILES_PATH:-"${HOME}/dotfiles"}"

# Import custom functions (e.g., print_success)
source "${DOTFILES_PATH}/shells/common/functions.sh"
print_success "Imported common functions from ${DOTFILES_PATH}/shells/common/functions.sh" ⚙️

# Link Zsh configuration file
ln -sf "${DOTFILES_PATH}/shells/zsh/.zshrc" "${HOME}/.zshrc"
print_success "Linked .zshrc from ${DOTFILES_PATH}/shells/zsh/.zshrc" 🔗

# Link Bash configuration file
ln -sf "${DOTFILES_PATH}/shells/bash/.bashrc" "${HOME}/.bashrc"
print_success "Linked .bashrc from ${DOTFILES_PATH}/shells/bash/.bashrc" 🔗

# Configfile for Starship prompt
ln -sf "${DOTFILES_PATH}/config/starship" "${HOME}/.config/starship"
print_success "Linked Starship config files from ${DOTFILES_PATH}/config/starship/*" 🔗

ln -sf "${DOTFILES_PATH}/config/zellij/config.kdl" "${HOME}/.config/zellij/config.kdl"
print_success "Linked zellij config from ${DOTFILES_PATH}/config/zellij/config.kdl" 🔗

ln -sf "${DOTFILES_PATH}/config/mise/config.toml" "${HOME}/.config/mise/config.toml"
print_success "Linked mise config from ${DOTFILES_PATH}/config/mise/config.toml" 🔗

# Git configuration
if [ ! -f "${DOTFILES_PATH}/git/.gitconfig" ]; then
  print_error "Git configuration file not found at ${DOTFILES_PATH}/git/.gitconfig" ❌
  exit 1
fi
ln -sf "${DOTFILES_PATH}/git/.gitconfig" "${HOME}/.gitconfig"
print_success "Linked .gitconfig from ${DOTFILES_PATH}/git/.gitconfig" 🔗

if [ ! -f "${DOTFILES_PATH}/git/.gitconfig_work" ]; then
  print_error "Git work configuration file not found at ${DOTFILES_PATH}/git/.gitconfig_work" ❌
  exit 1
fi
ln -sf "${DOTFILES_PATH}/git/.gitconfig_work" "${HOME}/.gitconfig_work"
print_success "Linked .gitconfig_work from ${DOTFILES_PATH}/git/.gitconfig_work" 🔗

ln -sf "${DOTFILES_PATH}/git/.gitignore_global" "${HOME}/.gitignore_global"
print_success "Linked .gitignore_global from ${DOTFILES_PATH}/git/.gitignore_global" 🔗
