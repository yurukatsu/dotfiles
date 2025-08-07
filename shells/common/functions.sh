# Colors
export RED='\033[0;31m'
export GREEN='\033[0;32m'
export YELLOW='\033[0;33m'
export BLUE='\033[0;34m'
export PURPLE='\033[0;35m'
export CYAN='\033[0;36m'
export WHITE='\033[0;37m'
export NC='\033[0m' # No Color

# Print colored output functions
print_info() {
    local message="$1"
    local emoji="${2:-ℹ️}"
    echo -e "${BLUE}[INFO]   ${NC} ${emoji} ${message}"
}

print_success() {
    local message="$1"
    local emoji="${2:-✅}"
    echo -e "${GREEN}[SUCCESS]${NC} ${emoji} ${message}"
}

print_warning() {
    local message="$1"
    local emoji="${2:-⚠️}"
    echo -e "${YELLOW}[WARNING]${NC} ${emoji} ${message}"
}

print_error() {
    local message="$1"
    local emoji="${2:-🚨}"
    echo -e "${RED}[ERROR]  ${NC} ${emoji} ${message}"
}

print_debug() {
    if [[ "${DEBUG:-false}" == "true" ]]; then
        local message="$1"
        local emoji="${2:-🐛}"
        echo -e "${CYAN}[DEBUG]  ${NC} ${emoji} ${message}"
    fi
}
