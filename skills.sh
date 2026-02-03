#!/usr/bin/env bash
#
# The Designer — Skill Installer for Claude Code
#
# Context-aware frontend design guidance that produces distinctive interfaces.
# Different rules for marketing sites vs dashboards/apps.
#
# Installation:
#   curl -fsSL https://raw.githubusercontent.com/potatoman03/the-designer/main/skills.sh | bash
#
# Or manually:
#   chmod +x skills.sh && ./skills.sh
#
# Uninstall:
#   ./skills.sh --uninstall
#

set -euo pipefail

# Configuration
SKILL_NAME="the-designer"
SKILL_VERSION="5.0.0"
CLAUDE_DIR="${HOME}/.claude"
SKILLS_DIR="${CLAUDE_DIR}/skills"
SKILL_FILE="${SKILLS_DIR}/${SKILL_NAME}.md"
GITHUB_RAW_URL="https://raw.githubusercontent.com/potatoman03/the-designer/main/SKILL.md"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[0;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
BOLD='\033[1m'
NC='\033[0m' # No Color

# Print functions
print_header() {
    echo -e "\n${BOLD}${CYAN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo -e "${BOLD}${CYAN}  The Designer v${SKILL_VERSION}${NC}"
    echo -e "${BOLD}${CYAN}  Context-aware frontend design for Claude Code${NC}"
    echo -e "${BOLD}${CYAN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}\n"
}

print_success() {
    echo -e "${GREEN}✓${NC} $1"
}

print_info() {
    echo -e "${BLUE}→${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}!${NC} $1"
}

print_error() {
    echo -e "${RED}✗${NC} $1"
}

# Uninstall function
uninstall() {
    print_header
    print_info "Uninstalling ${SKILL_NAME} skill..."

    if [[ -f "${SKILL_FILE}" ]]; then
        rm "${SKILL_FILE}"
        print_success "Removed ${SKILL_FILE}"
    else
        print_warning "Skill file not found at ${SKILL_FILE}"
    fi

    echo -e "\n${GREEN}${BOLD}Uninstall complete!${NC}"
    exit 0
}

# Check for uninstall flag
if [[ "${1:-}" == "--uninstall" ]] || [[ "${1:-}" == "-u" ]]; then
    uninstall
fi

# Main installation
print_header

# Step 1: Create directories
print_info "Setting up Claude Code skills directory..."
mkdir -p "${SKILLS_DIR}"
print_success "Skills directory ready: ${SKILLS_DIR}"

# Step 2: Get the skill file
# Check if running from cloned repo (skill file exists in same directory)
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LOCAL_SKILL_FILE="${SCRIPT_DIR}/SKILL.md"

if [[ -f "${LOCAL_SKILL_FILE}" ]]; then
    # Running from cloned repo — copy local file
    print_info "Installing from local repository..."
    cp "${LOCAL_SKILL_FILE}" "${SKILL_FILE}"
    print_success "Copied skill from local repository"
else
    # Running via curl — fetch from GitHub
    print_info "Fetching skill from GitHub..."
    if command -v curl &> /dev/null; then
        curl -fsSL "${GITHUB_RAW_URL}" -o "${SKILL_FILE}"
    elif command -v wget &> /dev/null; then
        wget -q "${GITHUB_RAW_URL}" -O "${SKILL_FILE}"
    else
        print_error "Neither curl nor wget found. Please install one and try again."
        exit 1
    fi
    print_success "Downloaded skill from GitHub"
fi

# Step 3: Verify installation
if [[ -f "${SKILL_FILE}" ]]; then
    FILESIZE=$(wc -c < "${SKILL_FILE}" | tr -d ' ')
    print_success "Verified: ${SKILL_NAME}.md (${FILESIZE} bytes)"
else
    print_error "Installation verification failed"
    exit 1
fi

# Success message
echo -e "\n${GREEN}${BOLD}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${GREEN}${BOLD}  Installation complete!${NC}"
echo -e "${GREEN}${BOLD}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"

echo -e "\n${BOLD}Usage:${NC}"
echo -e "  The skill will automatically activate when you ask Claude Code to:"
echo -e "  • Build a marketing site or landing page"
echo -e "  • Create a dashboard or admin panel"
echo -e "  • Design React components or HTML/CSS layouts"
echo -e "  • Style or beautify any web interface"

echo -e "\n${BOLD}Example prompts:${NC}"
echo -e "  ${CYAN}\"Build a landing page for a SaaS product\"${NC}"
echo -e "    → Applies marketing rules: dramatic typography, 60%+ whitespace, no card grids"
echo -e "  ${CYAN}\"Create an admin dashboard for a moderation bot\"${NC}"
echo -e "    → Applies dashboard rules: high density, card widgets, data-first layout"

echo -e "\n${BOLD}Key Features:${NC}"
echo -e "  • ${BOLD}Context-Aware${NC} — Different rules for marketing vs dashboards"
echo -e "  • ${BOLD}Anti-AI-Slop${NC} — Bans gradients, generic fonts, feature card grids"
echo -e "  • ${BOLD}Technical Guardrails${NC} — Safe Tailwind v4 patterns, button classes"
echo -e "  • ${BOLD}Interactive Visuals${NC} — Guidance for procedural/generative elements"

echo -e "\n${BOLD}Context Differences:${NC}"
echo -e "  ${YELLOW}Marketing Sites:${NC} Hero sections, 60%+ whitespace, editorial layouts"
echo -e "  ${YELLOW}Dashboards/Apps:${NC} No heroes, 30-40% whitespace, card grids OK"

echo -e "\n${BOLD}Uninstall:${NC}"
echo -e "  ${YELLOW}./skills.sh --uninstall${NC}"
echo -e "  or manually delete: ${SKILL_FILE}"

echo ""
