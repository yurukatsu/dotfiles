# ──────────────────────────────────
# Import common functions
# ──────────────────────────────────
source "${DOTFILES_PATH}/shells/common/functions.sh"
print_success "Imported common functions"

# ──────────────────────────────────
# Check if mise is installed
# ──────────────────────────────────
if ! command -v mise >/dev/null 2>&1; then
  print_error "mise is not installed. Please install it first: https://mise.jdx.dev/"
  exit 1
fi

# ──────────────────────────────────
# Install Node.js if not installed
# See: https://mise.jdx.dev/getting-started.html#mise-exec-run
# ──────────────────────────────────
if ! command -v node >/dev/null 2>&1; then
  print_info "Node.js is not installed. Installing with mise..." "🛠"
  if mise use --global node@latest; then
    print_success "Node.js installed successfully"
  else
    print_error "Failed to install Node.js"
    exit 1
  fi
else
  print_success "Node.js is already installed"
fi

# ──────────────────────────────────
# Install Claude CLI if not installed
# See: https://www.npmjs.com/package/@anthropic-ai/claude-code
# ──────────────────────────────────
if ! command -v claude >/dev/null 2>&1; then
  print_info "Installing Claude CLI via npm..." "📦"
  if npm install -g @anthropic-ai/claude-code; then
    print_success "Claude CLI installed successfully"
  else
    print_error "Failed to install Claude CLI"
    exit 1
  fi
else
  print_success "Claude CLI is already installed"
fi

# ──────────────────────────────────
# Install Gemini CLI if not installed
# See: https://github.com/google-gemini/gemini-cli
# ──────────────────────────────────
if ! command -v gemini >/dev/null 2>&1; then
  print_info "Installing Gemini CLI via npm..." "📦"
  if npm install -g @google/gemini-cli; then
    print_success "Gemini CLI installed successfully"
  else
    print_error "Failed to install Gemini CLI"
    exit 1
  fi
else
  print_success "Gemini CLI is already installed"
fi


# ──────────────────────────────────
# Install Gitmoji CLI if not installed
# See: https://www.npmjs.com/package/gitmoji-cli
# ──────────────────────────────────
if ! command -v gitmoji >/dev/null 2>&1; then
  print_info "Installing Gitmoji CLI via npm..." "📦"
  if npm install -g gitmoji-cli; then
    print_success "Gitmoji CLI installed successfully"
  else
    print_error "Failed to install Gitmoji CLI"
    exit 1
  fi
else
  print_success "Gitmoji CLI is already installed"
fi
