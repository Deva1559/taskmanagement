#!/bin/bash

# ========================================
# LOG GENERATION SCRIPT - log_generation.sh
# ========================================
# Purpose: Generates comprehensive logs for project activities
# Usage: ./log_generation.sh [--full|--quick]
# ========================================

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"
LOG_DIR="$PROJECT_ROOT/shell-scripts/logs"
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
FULL_LOG_MODE="${1:---quick}"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
MAGENTA='\033[0;35m'
NC='\033[0m'

# Function to print colored output
log_info() {
    echo -e "${BLUE}[INFO]${NC} $1" | tee -a "$MAIN_LOG"
}

log_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1" | tee -a "$MAIN_LOG"
}

log_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1" | tee -a "$MAIN_LOG"
}

log_error() {
    echo -e "${RED}[ERROR]${NC} $1" | tee -a "$MAIN_LOG"
}

log_section() {
    echo "" | tee -a "$MAIN_LOG"
    echo -e "${CYAN}========== $1 ==========${NC}" | tee -a "$MAIN_LOG"
    echo "" | tee -a "$MAIN_LOG"
}

# Create logs directory
if [ ! -d "$LOG_DIR" ]; then
    mkdir -p "$LOG_DIR"
fi

# Main log file
MAIN_LOG="$LOG_DIR/project_activity_${TIMESTAMP}.log"
touch "$MAIN_LOG"

log_section "PROJECT ACTIVITY LOG"

log_info "Log Mode: $FULL_LOG_MODE"
log_info "Project Root: $PROJECT_ROOT"
log_info "Log Directory: $LOG_DIR"
log_info "Timestamp: $(date)"
log_info "User: $(whoami)"
log_info "Hostname: $(hostname)"
log_info "System: $(uname -s)"

# ========================================
# GIT REPOSITORY INFORMATION
# ========================================

log_section "GIT REPOSITORY INFORMATION"

if [ -d "$PROJECT_ROOT/.git" ]; then
    log_success "Git repository found"
    
    cd "$PROJECT_ROOT"
    
    # Git status
    log_info "Repository Status:"
    git status >> "$MAIN_LOG" 2>&1 || log_error "Failed to get git status"
    
    # Git log (last 10 commits)
    echo "" >> "$MAIN_LOG"
    log_info "Recent Commits (Last 10):"
    git log --oneline -10 >> "$MAIN_LOG" 2>&1 || log_error "Failed to get git log"
    
    # Branch information
    echo "" >> "$MAIN_LOG"
    log_info "Current Branch: $(git rev-parse --abbrev-ref HEAD)"
    
    # Remote information
    echo "" >> "$MAIN_LOG"
    log_info "Remote Repositories:"
    git remote -v >> "$MAIN_LOG" 2>&1 || log_warning "No remote repositories configured"
    
else
    log_warning "Git repository not initialized"
fi

# ========================================
# FILE STRUCTURE ANALYSIS
# ========================================

log_section "FILE STRUCTURE ANALYSIS"

log_info "Directory Tree (Max Depth 3):"
find "$PROJECT_ROOT" -maxdepth 3 -type d | sort >> "$MAIN_LOG" 2>&1

echo "" >> "$MAIN_LOG"
log_info "File Count by Extension:"

file_count_log="$LOG_DIR/file_count_${TIMESTAMP}.txt"
> "$file_count_log"

find "$PROJECT_ROOT" -type f -name "*.*" | sed 's/.*\.//' | sort | uniq -c | sort -rn > "$file_count_log" 2>&1

while IFS= read -r line; do
    log_info "$line"
done < "$file_count_log"

# ========================================
# DISK USAGE ANALYSIS
# ========================================

log_section "DISK USAGE ANALYSIS"

log_info "Total Project Size: $(du -sh "$PROJECT_ROOT" | cut -f1)"

echo "" >> "$MAIN_LOG"
log_info "Directory Sizes:"

disk_usage_log="$LOG_DIR/disk_usage_${TIMESTAMP}.txt"
du -sh "$PROJECT_ROOT"/* | sort -h | tee "$disk_usage_log" >> "$MAIN_LOG" 2>&1

# ========================================
# WEB PORTAL ANALYSIS
# ========================================

log_section "WEB PORTAL ANALYSIS"

if [ -d "$PROJECT_ROOT/web-portal" ]; then
    log_success "Web portal directory found"
    
    PORTAL_DIR="$PROJECT_ROOT/web-portal"
    
    log_info "HTML Files:"
    find "$PORTAL_DIR" -name "*.html" | while read -r file; do
        log_info "  - $(basename "$file")"
        grep -c "<" "$file" | xargs -I {} log_info "    Lines containing HTML tags: {}"
    done 2>/dev/null
    
    echo "" >> "$MAIN_LOG"
    log_info "CSS Files:"
    find "$PORTAL_DIR" -name "*.css" | while read -r file; do
        log_info "  - $(basename "$file") ($(wc -l < "$file") lines)"
    done 2>/dev/null
    
    echo "" >> "$MAIN_LOG"
    log_info "JavaScript Files:"
    find "$PORTAL_DIR" -name "*.js" | while read -r file; do
        log_info "  - $(basename "$file") ($(wc -l < "$file") lines)"
    done 2>/dev/null
    
else
    log_error "Web portal directory not found"
fi

# ========================================
# SHELL SCRIPTS ANALYSIS
# ========================================

log_section "SHELL SCRIPTS ANALYSIS"

if [ -d "$PROJECT_ROOT/shell-scripts" ]; then
    log_success "Shell scripts directory found"
    
    SCRIPTS_DIR="$PROJECT_ROOT/shell-scripts"
    
    log_info "Shell Scripts:"
    for script in "$SCRIPTS_DIR"/*.sh; do
        if [ -f "$script" ]; then
            local script_name=$(basename "$script")
            local executable="no"
            [ -x "$script" ] && executable="yes"
            local line_count=$(wc -l < "$script")
            log_info "  - $script_name (executable: $executable, lines: $line_count)"
        fi
    done
    
else
    log_error "Shell scripts directory not found"
fi

# ========================================
# SDLC DOCUMENTATION ANALYSIS
# ========================================

log_section "SDLC DOCUMENTATION ANALYSIS"

if [ -d "$PROJECT_ROOT/SDLC-documentation" ]; then
    log_success "SDLC documentation directory found"
    
    DOC_DIR="$PROJECT_ROOT/SDLC-documentation"
    
    log_info "Documentation Files:"
    find "$DOC_DIR" -type f | while read -r file; do
        log_info "  - $(basename "$file") ($(wc -l < "$file" 2>/dev/null || echo "0") lines)"
    done 2>/dev/null
    
else
    log_error "SDLC documentation directory not found"
fi

# ========================================
# SYSTEM DEPENDENCIES CHECK
# ========================================

log_section "SYSTEM DEPENDENCIES CHECK"

# Check for common tools
tools=("git" "bash" "find" "grep" "tar" "gzip")

for tool in "${tools[@]}"; do
    if command -v "$tool" &> /dev/null; then
        local version=$(command -v "$tool")
        log_success "$tool: available ($version)"
    else
        log_warning "$tool: not found"
    fi
done

# ========================================
# SECURITY SCAN
# ========================================

log_section "SECURITY SCAN"

log_info "Checking for sensitive files..."

sensitive_patterns=("*.pem" "*.key" "*.secret" ".env" ".credentials")

found_sensitive=false
for pattern in "${sensitive_patterns[@]}"; do
    if find "$PROJECT_ROOT" -name "$pattern" -type f 2>/dev/null | grep -q .; then
        log_warning "Found sensitive file pattern: $pattern"
        find "$PROJECT_ROOT" -name "$pattern" -type f | while read -r file; do
            log_warning "  - $file"
        done
        found_sensitive=true
    fi
done

if [ "$found_sensitive" = false ]; then
    log_success "No obvious sensitive files detected"
fi

# ========================================
# FULL MODE DETAILS
# ========================================

if [ "$FULL_LOG_MODE" = "--full" ]; then
    
    log_section "DETAILED FILE LISTING"
    
    log_info "All files in project:"
    find "$PROJECT_ROOT" -type f ! -path '*/.git/*' ! -path '*/_backups/*' | sort >> "$MAIN_LOG" 2>&1
    
    log_section "CONTENT SUMMARY"
    
    log_info "Web Portal HTML Structure:"
    [ -f "$PROJECT_ROOT/web-portal/index.html" ] && grep -E "<(div|section|header|footer)" "$PROJECT_ROOT/web-portal/index.html" | head -20 >> "$MAIN_LOG" 2>&1
    
fi

# ========================================
# FINAL SUMMARY
# ========================================

log_section "LOG GENERATION SUMMARY"

echo "" >> "$MAIN_LOG"
echo "Log file: $MAIN_LOG" >> "$MAIN_LOG"
echo "Report generated: $(date)" >> "$MAIN_LOG"
echo "" >> "$MAIN_LOG"

log_success "Log generation completed"
log_info "Main log saved: $MAIN_LOG"
log_info "File count report: $file_count_log"
log_info "Disk usage report: $disk_usage_log"

# Display logs directory
echo ""
echo -e "${CYAN}========== GENERATED LOG FILES ==========${NC}"
ls -lh "$LOG_DIR/" | tail -10
echo ""

log_success "All operations completed successfully"
