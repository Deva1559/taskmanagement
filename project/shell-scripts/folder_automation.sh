#!/bin/bash

# ========================================
# FOLDER AUTOMATION SCRIPT - folder_automation.sh
# ========================================
# Purpose: Automates folder structure organization and cleanup
# Usage: ./folder_automation.sh
# ========================================

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m'

# Function to print colored output
log_info() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

log_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

log_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

log_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

log_section() {
    echo -e "\n${CYAN}=== $1 ===${NC}\n"
}

# Function to create directory structure
create_directory_structure() {
    log_section "Creating Directory Structure"

    local dirs=(
        "web-portal/assets/images"
        "web-portal/assets/fonts"
        "shell-scripts/logs"
        "deployment/archives"
        "deployment/reports"
        "SDLC-documentation/design"
        "SDLC-documentation/testing"
    )

    for dir in "${dirs[@]}"; do
        if [ ! -d "$PROJECT_ROOT/$dir" ]; then
            mkdir -p "$PROJECT_ROOT/$dir"
            log_success "Created: $dir"
        else
            log_warning "Already exists: $dir"
        fi
    done
}

# Function to organize files by type
organize_files() {
    log_section "Organizing Files by Type"

    # Create file organization report
    local file_report="$PROJECT_ROOT/shell-scripts/logs/file_organization_${TIMESTAMP}.txt"
    touch "$file_report"

    echo "File Organization Report" > "$file_report"
    echo "Timestamp: $(date)" >> "$file_report"
    echo "========================================" >> "$file_report"
    echo "" >> "$file_report"

    # Count file types
    echo "Files by Type:" >> "$file_report"
    echo "========================================" >> "$file_report"

    local file_types=(
        "html"
        "css"
        "js"
        "sh"
        "md"
        "json"
    )

    for ext in "${file_types[@]}"; do
        local count=$(find "$PROJECT_ROOT" -name "*.${ext}" 2>/dev/null | wc -l)
        echo "  *.${ext} files: $count" >> "$file_report"
        log_info "Found $count .$ext files"
    done

    echo "" >> "$file_report"
    echo "Directory Size Report:" >> "$file_report"
    echo "========================================" >> "$file_report"

    # Directory sizes
    for dir in web-portal shell-scripts SDLC-documentation deployment; do
        if [ -d "$PROJECT_ROOT/$dir" ]; then
            local size=$(du -sh "$PROJECT_ROOT/$dir" 2>/dev/null | cut -f1)
            echo "  $dir: $size" >> "$file_report"
            log_info "$dir size: $size"
        fi
    done

    log_success "Organization report saved: $file_report"
}

# Function to clean up temporary files
cleanup_temp_files() {
    log_section "Cleaning Temporary Files"

    # Find and remove common temporary file patterns
    local temp_patterns=(
        "*.tmp"
        "*.bak"
        "*.swp"
        "*~"
        ".DS_Store"
    )

    local total_removed=0

    for pattern in "${temp_patterns[@]}"; do
        local count=$(find "$PROJECT_ROOT" -name "$pattern" 2>/dev/null | wc -l)
        if [ "$count" -gt 0 ]; then
            find "$PROJECT_ROOT" -name "$pattern" -delete 2>/dev/null
            total_removed=$((total_removed + count))
            log_success "Removed $count $pattern files"
        fi
    done

    if [ "$total_removed" -eq 0 ]; then
        log_info "No temporary files found"
    fi
}

# Function to validate directory integrity
validate_structure() {
    log_section "Validating Directory Structure"

    local required_dirs=(
        "web-portal"
        "shell-scripts"
        "SDLC-documentation"
        "deployment"
    )

    local validation_report="$PROJECT_ROOT/shell-scripts/logs/structure_validation_${TIMESTAMP}.txt"
    touch "$validation_report"

    echo "Directory Structure Validation Report" > "$validation_report"
    echo "Timestamp: $(date)" >> "$validation_report"
    echo "========================================" >> "$validation_report"
    echo "" >> "$validation_report"

    local all_valid=true

    for dir in "${required_dirs[@]}"; do
        if [ -d "$PROJECT_ROOT/$dir" ]; then
            local file_count=$(find "$PROJECT_ROOT/$dir" -type f | wc -l)
            echo "✓ $dir: exists ($file_count files)" >> "$validation_report"
            log_success "$dir is valid"
        else
            echo "✗ $dir: MISSING" >> "$validation_report"
            log_error "$dir is missing!"
            all_valid=false
        fi
    done

    echo "" >> "$validation_report"

    # Check for required files
    local required_files=(
        "web-portal/index.html"
        "web-portal/styles.css"
        "web-portal/tasks.js"
        "shell-scripts/backup.sh"
        "shell-scripts/folder_automation.sh"
        "shell-scripts/log_generation.sh"
    )

    echo "Required Files Check:" >> "$validation_report"
    echo "========================================" >> "$validation_report"

    for file in "${required_files[@]}"; do
        if [ -f "$PROJECT_ROOT/$file" ]; then
            echo "✓ $file: found" >> "$validation_report"
            log_success "$file found"
        else
            echo "✗ $file: MISSING" >> "$validation_report"
            log_error "$file missing!"
            all_valid=false
        fi
    done

    echo "" >> "$validation_report"

    if [ "$all_valid" = true ]; then
        echo "Status: ALL CHECKS PASSED ✓" >> "$validation_report"
        log_success "All directory structure checks passed"
    else
        echo "Status: SOME CHECKS FAILED ✗" >> "$validation_report"
        log_warning "Some directory structure checks failed"
    fi

    log_success "Validation report saved: $validation_report"
}

# Function to generate summary report
generate_summary() {
    log_section "Generating Summary Report"

    local summary_report="$PROJECT_ROOT/shell-scripts/logs/automation_summary_${TIMESTAMP}.txt"
    
    cat > "$summary_report" << EOF
=====================================
FOLDER AUTOMATION SUMMARY REPORT
=====================================
Execution Time: $(date)
Project Root: $PROJECT_ROOT

=====================================
ACTIONS PERFORMED:
=====================================
1. Created directory structure
2. Organized files by type
3. Cleaned temporary files
4. Validated directory integrity

=====================================
PROJECT STATISTICS:
=====================================
Total Directories: $(find "$PROJECT_ROOT" -type d | wc -l)
Total Files: $(find "$PROJECT_ROOT" -type f | wc -l)
Total Size: $(du -sh "$PROJECT_ROOT" | cut -f1)

=====================================
DIRECTORY BREAKDOWN:
=====================================
EOF

    for dir in web-portal shell-scripts SDLC-documentation deployment; do
        if [ -d "$PROJECT_ROOT/$dir" ]; then
            local size=$(du -sh "$PROJECT_ROOT/$dir" | cut -f1)
            local files=$(find "$PROJECT_ROOT/$dir" -type f | wc -l)
            echo "$dir: $size ($files files)" >> "$summary_report"
        fi
    done

    echo "" >> "$summary_report"
    echo "=====================================" >> "$summary_report"
    echo "Report generated by folder_automation.sh" >> "$summary_report"
    echo "=====================================" >> "$summary_report"

    log_success "Summary report saved: $summary_report"
}

# Main execution
main() {
    log_section "FOLDER AUTOMATION SCRIPT"
    log_info "Project Root: $PROJECT_ROOT"
    
    create_directory_structure
    organize_files
    cleanup_temp_files
    validate_structure
    generate_summary
    
    log_section "AUTOMATION COMPLETED"
    log_success "All automation tasks completed successfully!"
    
    log_info "Log files location: $PROJECT_ROOT/shell-scripts/logs"
    ls -lh "$PROJECT_ROOT/shell-scripts/logs/"
}

# Execute main function
main
