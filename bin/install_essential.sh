# ──────────────────────────────────
# Import common functions
# ──────────────────────────────────
source "${DOTFILES_PATH}/shells/common/functions.sh"
print_success "Imported common functions"

# ──────────────────────────────────
# Update and upgrade system packages
# ──────────────────────────────────
print_info "Updating and upgrading system packages" "🔄"
if sudo apt update && sudo apt upgrade -y; then
  print_success "System packages updated and upgraded"
else
  print_error "Failed to update or upgrade system packages"
  exit 1
fi

# ──────────────────────────────────
# Install essential packages
# ──────────────────────────────────
print_info "Installing essential packages" "🛠️"
if sudo apt install -y \
  build-essential \
  unzip \
  net-tools \
  tmux \
  zsh \
  apt-transport-https \
  ca-certificates \
  curl \
  gnupg \
  lsb-release \
  fontconfig; then
  print_success "Installed essential packages successfully" "✅"
else
  print_error "Failed to install essential packages" "❌"
  exit 1
fi

# ──────────────────────────────────
# Install mise
# https://mise.jdx.dev/getting-started.html
# ──────────────────────────────────
install_mise() {
  if command -v mise >/dev/null 2>&1; then
    print_success "mise is already installed"
    return 1
  fi

  print_info "Installing mise" "🛠️"
  if curl https://mise.run | sh; then
    print_success "Installed mise"
  else
    print_error "Failed to install mise"
  fi
}
install_mise

# ──────────────────────────────────
# Install cargo (Rust)
# https://doc.rust-lang.org/cargo/getting-started/installation.html
# ──────────────────────────────────

install_cargo() {
  if command -v cargo >/dev/null 2>&1; then
    print_success "cargo is already installed"
    return 1
  fi

  print_info "Installing cargo (Rust package manager)" "🦀"

  if curl https://sh.rustup.rs -sSf | sh -s -- -y; then
    print_success "Installed cargo"
  else
    print_error "Failed to install cargo" "🐛"
  fi
}
install_cargo


# ──────────────────────────────────
# Install starship
# https://starship.rs/guide/#step-1-install-starship
# ──────────────────────────────────
install_starship() {
  if command -v starship >/dev/null 2>&1; then
    print_success "starship is already installed"
    return 1
  fi

  print_info "Installing starship" "🚀"
  if curl -sS https://starship.rs/install.sh | sh -s -- --bin-dir "$HOME/.local/bin"; then
    print_success "Installed starship"
  else
    print_error "Failed to install starship"
  fi
}
install_starship

# ──────────────────────────────────
# Install eza
# https://github.com/eza-community/eza#installation
# ──────────────────────────────────
install_eza() {
  if ! command -v cargo >/dev/null 2>&1; then
    print_error "cargo is not installed. Please install cargo first: https://doc.rust-lang.org/cargo/getting-started/installation.html"
    return 1
  fi

  if command -v eza >/dev/null 2>&1; then
    print_success "eza is already installed"
    return 1
  fi

  print_info "Installing eza" "🛠️"
  if cargo install eza; then
    print_success "Installed eza"
  else
    print_error "Failed to install eza"
  fi
}
install_eza

# ──────────────────────────────────
# Install zellij
# https://zellij.dev/documentation/installation.html
install_zellij() {
  if ! command -v cargo >/dev/null 2>&1; then
    print_error "cargo is not installed. Please install cargo first: https://doc.rust-lang.org/cargo/getting-started/installation.html"
    return 1
  fi

  if command -v zellij >/dev/null 2>&1; then
    print_success "zellij is already installed"
    return 1
  fi

  print_info "Installing zellij" "🛠️"
  if cargo --locked install zellij; then
    print_success "zellij installed successfully"
  else
    print_error "Failed to install zellij"
  fi
}
install_zellij

# ──────────────────────────────────
# Install aws-cli
# https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html
# ──────────────────────────────────
_install_aws_cli() {
  if [ "$(uname -s)" != "Linux" ]; then
    print_error "This script is intended for Linux systems only."
    return 1
  fi

  ARCHITECTURE=$(uname -m)

  if [ "$ARCHITECTURE" = "x86_64" ]; then
    URL="https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip"
  elif [ "$ARCHITECTURE" = "aarch64" ]; then
    URL="https://awscli.amazonaws.com/awscli-exe-linux-aarch64.zip"
  else
    print_error "Unsupported architecture: $ARCHITECTURE"
    return 1
  fi

  curl "$URL" -o "${HOME}/awscliv2.zip" \
    && unzip "${HOME}/awscliv2.zip" -d "${HOME}/awscliv2" \
    && sudo "${HOME}/awscliv2/aws/install" \
    && rm -rf "${HOME}/awscliv2" "${HOME}/awscliv2.zip"
}

install_aws_cli() {
  if command -v aws >/dev/null 2>&1; then
    print_success "aws-cli is already installed"
    return 1
  fi

  print_info "Installing aws-cli" "☁️"
  if _install_aws_cli; then
    print_success "aws-cli installed successfully"
  else
    print_error "Failed to install aws-cli"
  fi
}

install_aws_cli

# ──────────────────────────────────
# Install Azure CLI
# See: https://learn.microsoft.com/en-us/cli/azure/install-azure-cli-linux?view=azure-cli-latest&pivots=apt
# ──────────────────────────────────
_install_azure_cli() {
# Get packages needed for the installation process:
sudo apt-get update
sudo apt-get install apt-transport-https ca-certificates curl gnupg lsb-release

# Download and install the Microsoft signing key:
sudo mkdir -p /etc/apt/keyrings
curl -sLS https://packages.microsoft.com/keys/microsoft.asc | gpg --dearmor | sudo tee /etc/apt/keyrings/microsoft.gpg > /dev/null
sudo chmod go+r /etc/apt/keyrings/microsoft.gpg

# Add the Azure CLI software repository:
AZ_DIST=$(lsb_release -cs)
echo "Types: deb
URIs: https://packages.microsoft.com/repos/azure-cli/
Suites: ${AZ_DIST}
Components: main
Architectures: $(dpkg --print-architecture)
Signed-by: /etc/apt/keyrings/microsoft.gpg" | sudo tee /etc/apt/sources.list.d/azure-cli.sources

# Update repository information and install the azure-cli package:
sudo apt-get update
sudo apt-get install azure-cli
}

install_azure_cli() {
  if command -v az >/dev/null 2>&1; then
    print_success "Azure CLI is already installed"
    return 1
  fi

  print_info "Installing Azure CLI" "☁️"
  if _install_azure_cli; then
    print_success "Azure CLI installed successfully"
  else
    print_error "Failed to install Azure CLI"
  fi
}
install_azure_cli

# ──────────────────────────────────
# Install Docker
# See: https://docs.docker.com/engine/install/ubuntu/
# ──────────────────────────────────
_uninstall_old_docker() {
  for pkg in docker.io docker-doc docker-compose docker-compose-v2 podman-docker containerd runc;
    do sudo apt-get remove $pkg;
  done
}

_add_user_to_docker_group() {
  if ! groups "$USER" | grep -q '\bdocker\b'; then
    sudo usermod -aG docker "$USER"
    print_success "User $USER added to docker group. Please log out and back in for changes to take effect. For VMs, you may need to restart the VM."
  else
    print_info "User $USER is already in the docker group."
  fi
}

_install_docker() {
  # Set up the repository
  # Add Docker's official GPG key:
  sudo apt-get update
  sudo apt-get install ca-certificates curl
  sudo install -m 0755 -d /etc/apt/keyrings
  sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
  sudo chmod a+r /etc/apt/keyrings/docker.asc

  # Add the repository to Apt sources:
  echo \
    "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/ubuntu \
    $(. /etc/os-release && echo "${UBUNTU_CODENAME:-$VERSION_CODENAME}") stable" | \
    sudo tee /etc/apt/sources.list.d/docker.list > /dev/null
  sudo apt-get update

  # To install the latest version, run:
  sudo apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
}

install_docker() {
  if command -v docker >/dev/null 2>&1; then
    print_success "Docker is already installed"
    return 1
  fi

  print_info "Installing Docker" "🐳"
  _uninstall_old_docker
  if _install_docker; then
    print_success "Docker installed successfully"
    _add_user_to_docker_group
  else
    print_error "Failed to install Docker"
  fi
}
install_docker

# ──────────────────────────────────
# Install Font (HackGen)
# See: https://github.com/yuru7/HackGen/releases
# ──────────────────────────────────
HACKGEN_FONT_VERSION=${HACKGEN_FONT_VERSION:-"v2.10.0"}
HACKGEN_FONT_URL="https://github.com/yuru7/HackGen/releases/download/${HACKGEN_FONT_VERSION}/HackGen_${HACKGEN_FONT_VERSION}.zip"

install_font() {
  if fc-list | grep -q "HackGen"; then
    print_success "HackGen font is already installed"
    return 1
  fi

  print_info "Installing HackGen font" "🖋️"
  mkdir -p ~/.local/share/fonts/HackGen
  curl -fsSL -o ~/.local/share/fonts/HackGen/HackGen.zip "$HACKGEN_FONT_URL"
  unzip -o ~/.local/share/fonts/HackGen/HackGen.zip -d ~/.local/share/fonts/HackGen
  fc-cache -f -v
  print_success "HackGen font installed successfully"
}
install_font

# ──────────────────────────────────
# Final message
# ──────────────────────────────────
print_success "Essential packages and tools installed successfully!" "🎉"
print_info "Please restart your terminal or source your shell configuration to apply changes." "🔄"
