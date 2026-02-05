#!/usr/bin/env bash
# =============================================================================
# Claude Code Configuration Installer
# =============================================================================
# Installs the claude-configs configuration files to ~/.claude/
#
# Usage:
#   ./scripts/install.sh          # Copy mode (default)
#   ./scripts/install.sh --link   # Symlink mode (for development)
#   ./scripts/install.sh --help   # Show help
#
# Requirements:
#   - Claude Code CLI (https://docs.anthropic.com/en/docs/claude-code)
#   - Bash 4.0+ (macOS users may need to install via Homebrew)
# =============================================================================

set -euo pipefail

# ---------------------------------------------------------------------------
# Color and formatting helpers
# ---------------------------------------------------------------------------
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
BOLD='\033[1m'
NC='\033[0m' # No Color

info()    { printf "${BLUE}[INFO]${NC}    %s\n" "$*"; }
success() { printf "${GREEN}[OK]${NC}      %s\n" "$*"; }
warn()    { printf "${YELLOW}[WARN]${NC}    %s\n" "$*"; }
error()   { printf "${RED}[ERROR]${NC}   %s\n" "$*" >&2; }
header()  { printf "\n${BOLD}${CYAN}==> %s${NC}\n" "$*"; }

# ---------------------------------------------------------------------------
# Configuration
# ---------------------------------------------------------------------------
INSTALL_MODE="copy"    # "copy" or "link"
TARGET_DIR="$HOME/.claude"
TIMESTAMP=$(date +%Y%m%d_%H%M%S)
BACKUP_DIR="$HOME/.claude.backup.$TIMESTAMP"

# Resolve the repo root directory (parent of the scripts/ directory)
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
SOURCE_DIR="$REPO_ROOT/.claude"

# ---------------------------------------------------------------------------
# Usage / help
# ---------------------------------------------------------------------------
show_help() {
    cat <<EOF

${BOLD}Claude Code Configuration Installer${NC}

${BOLD}USAGE${NC}
    ./scripts/install.sh [OPTIONS]

${BOLD}OPTIONS${NC}
    --copy      Copy files to ~/.claude/ (default)
    --link      Create symlinks to repo files (development mode)
    --help      Show this help message

${BOLD}EXAMPLES${NC}
    # Standard installation (copies files)
    ./scripts/install.sh

    # Development mode (symlinks so edits reflect immediately)
    ./scripts/install.sh --link

${BOLD}WHAT GETS INSTALLED${NC}
    ~/.claude/
      agents/        Agent definitions (planner, architect, tdd-guide, etc.)
      commands/      Slash commands (/plan, /tdd, /verify, etc.)
      contexts/      Context modes (dev, review, research)
      hooks/         Hook configurations (pre/post tool use)
      plugins/       Plugin references
      rules/         Coding rules (auto-loaded)
      skills/        Skill definitions (coding-standards, security-review, etc.)

EOF
}

# ---------------------------------------------------------------------------
# Parse arguments
# ---------------------------------------------------------------------------
parse_args() {
    while [[ $# -gt 0 ]]; do
        case "$1" in
            --link)
                INSTALL_MODE="link"
                shift
                ;;
            --copy)
                INSTALL_MODE="copy"
                shift
                ;;
            --help|-h)
                show_help
                exit 0
                ;;
            *)
                error "Unknown option: $1"
                show_help
                exit 1
                ;;
        esac
    done
}

# ---------------------------------------------------------------------------
# Pre-flight checks
# ---------------------------------------------------------------------------
check_prerequisites() {
    header "Checking prerequisites"

    # Check that the source .claude directory exists
    if [[ ! -d "$SOURCE_DIR" ]]; then
        error "Source directory not found: $SOURCE_DIR"
        error "Please run this script from the cloned claude-configs repository."
        exit 1
    fi
    success "Source directory found: $SOURCE_DIR"

    # Check if Claude Code CLI is installed (optional but recommended)
    if command -v claude &>/dev/null; then
        local claude_version
        claude_version=$(claude --version 2>/dev/null || echo "unknown")
        success "Claude Code CLI found (version: $claude_version)"
    else
        warn "Claude Code CLI not found in PATH."
        warn "Install it first: npm install -g @anthropic-ai/claude-code"
        warn "Continuing installation anyway (configs will be ready when CLI is installed)."
    fi
}

# ---------------------------------------------------------------------------
# Backup existing configuration
# ---------------------------------------------------------------------------
backup_existing() {
    header "Checking existing configuration"

    if [[ -d "$TARGET_DIR" ]]; then
        info "Existing ~/.claude/ directory found."
        info "Creating backup at: $BACKUP_DIR"

        cp -a "$TARGET_DIR" "$BACKUP_DIR"
        success "Backup created: $BACKUP_DIR"
    else
        info "No existing ~/.claude/ directory found. Skipping backup."
    fi
}

# ---------------------------------------------------------------------------
# Install via copy
# ---------------------------------------------------------------------------
install_copy() {
    header "Installing configuration (copy mode)"

    # Create target directory if it does not exist
    mkdir -p "$TARGET_DIR"

    # Copy each subdirectory from the source
    local dirs=("agents" "commands" "contexts" "hooks" "plugins" "rules" "skills")

    for dir in "${dirs[@]}"; do
        local src="$SOURCE_DIR/$dir"
        local dst="$TARGET_DIR/$dir"

        if [[ -d "$src" ]]; then
            # Remove existing directory contents to avoid stale files
            if [[ -d "$dst" ]]; then
                rm -rf "$dst"
            fi
            cp -a "$src" "$dst"
            success "Copied: $dir/"
        else
            warn "Source directory not found, skipping: $dir/"
        fi
    done

    success "All configuration files copied to $TARGET_DIR"
}

# ---------------------------------------------------------------------------
# Install via symlink
# ---------------------------------------------------------------------------
install_link() {
    header "Installing configuration (symlink mode)"

    # Create target directory if it does not exist
    mkdir -p "$TARGET_DIR"

    local dirs=("agents" "commands" "contexts" "hooks" "plugins" "rules" "skills")

    for dir in "${dirs[@]}"; do
        local src="$SOURCE_DIR/$dir"
        local dst="$TARGET_DIR/$dir"

        if [[ -d "$src" ]]; then
            # Remove existing directory or symlink
            if [[ -L "$dst" ]]; then
                rm "$dst"
            elif [[ -d "$dst" ]]; then
                rm -rf "$dst"
            fi

            ln -s "$src" "$dst"
            success "Linked: $dir/ -> $src"
        else
            warn "Source directory not found, skipping: $dir/"
        fi
    done

    success "All configuration directories symlinked to $TARGET_DIR"
    info "Changes in the repo will be reflected immediately."
}

# ---------------------------------------------------------------------------
# Validate installation
# ---------------------------------------------------------------------------
validate_installation() {
    header "Validating installation"

    local all_ok=true

    # Check each expected directory
    local dirs=("agents" "commands" "contexts" "hooks" "rules" "skills")
    for dir in "${dirs[@]}"; do
        if [[ -d "$TARGET_DIR/$dir" ]] || [[ -L "$TARGET_DIR/$dir" ]]; then
            local count
            count=$(find "$TARGET_DIR/$dir" -type f 2>/dev/null | wc -l | tr -d ' ')
            success "$dir/ ($count files)"
        else
            warn "$dir/ is missing"
            all_ok=false
        fi
    done

    # List installed agents
    echo ""
    info "Installed agents:"
    if [[ -d "$TARGET_DIR/agents" ]]; then
        for agent_file in "$TARGET_DIR/agents"/*.md; do
            if [[ -f "$agent_file" ]]; then
                local agent_name
                agent_name=$(basename "$agent_file" .md)
                printf "  ${CYAN}-${NC} %s\n" "$agent_name"
            fi
        done
    fi

    # List installed commands
    echo ""
    info "Installed commands:"
    if [[ -d "$TARGET_DIR/commands" ]]; then
        for cmd_file in "$TARGET_DIR/commands"/*.md; do
            if [[ -f "$cmd_file" ]]; then
                local cmd_name
                cmd_name=$(basename "$cmd_file" .md)
                printf "  ${CYAN}-${NC} /%s\n" "$cmd_name"
            fi
        done
    fi

    # List installed skills
    echo ""
    info "Installed skills:"
    if [[ -d "$TARGET_DIR/skills" ]]; then
        for skill_dir in "$TARGET_DIR/skills"/*/; do
            if [[ -d "$skill_dir" ]]; then
                local skill_name
                skill_name=$(basename "$skill_dir")
                printf "  ${CYAN}-${NC} %s\n" "$skill_name"
            fi
        done
    fi

    # List installed rules
    echo ""
    info "Installed rules:"
    if [[ -d "$TARGET_DIR/rules" ]]; then
        for rule_file in "$TARGET_DIR/rules"/*.md; do
            if [[ -f "$rule_file" ]]; then
                local rule_name
                rule_name=$(basename "$rule_file" .md)
                printf "  ${CYAN}-${NC} %s\n" "$rule_name"
            fi
        done
    fi

    echo ""
    if $all_ok; then
        success "Installation validated successfully!"
    else
        warn "Some components may be missing. Check warnings above."
    fi
}

# ---------------------------------------------------------------------------
# Print summary
# ---------------------------------------------------------------------------
print_summary() {
    header "Installation complete!"

    echo ""
    printf "${GREEN}Mode:${NC}        %s\n" "$INSTALL_MODE"
    printf "${GREEN}Target:${NC}      %s\n" "$TARGET_DIR"
    if [[ -d "$BACKUP_DIR" ]]; then
        printf "${GREEN}Backup:${NC}      %s\n" "$BACKUP_DIR"
    fi

    echo ""
    info "Next steps:"
    printf "  1. Open a terminal and run: ${BOLD}claude${NC}\n"
    printf "  2. Try a command: ${BOLD}/plan${NC} or ${BOLD}/tdd${NC}\n"
    printf "  3. Rules in ~/.claude/rules/ are loaded automatically.\n"
    echo ""
    info "To uninstall, remove ~/.claude/ or restore from backup:"
    if [[ -d "$BACKUP_DIR" ]]; then
        printf "  ${BOLD}rm -rf ~/.claude && mv %s ~/.claude${NC}\n" "$BACKUP_DIR"
    else
        printf "  ${BOLD}rm -rf ~/.claude${NC}\n"
    fi
    echo ""
}

# ---------------------------------------------------------------------------
# Main
# ---------------------------------------------------------------------------
main() {
    parse_args "$@"

    printf "\n${BOLD}${CYAN}Claude Code Configuration Installer${NC}\n"
    printf "${CYAN}=====================================${NC}\n"

    check_prerequisites
    backup_existing

    case "$INSTALL_MODE" in
        copy) install_copy ;;
        link) install_link ;;
    esac

    validate_installation
    print_summary
}

main "$@"
