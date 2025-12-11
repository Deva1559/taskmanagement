#!/bin/bash

# ========================================
# DEPLOYMENT SCRIPT - deploy.sh
# ========================================
# Purpose: Orchestrate project deployment and automation
# Usage: ./deploy.sh [--full|--quick]
# ========================================

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"
DEPLOYMENT_MODE="${1:---full}"
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
DEPLOYMENT_REPORT="$PROJECT_ROOT/deployment/reports/deployment_${TIMESTAMP}.txt"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
MAGENTA='\033[0;35m'
NC='\033[0m'

# Create deployment reports directory
mkdir -p "$PROJECT_ROOT/deployment/reports"
mkdir -p "$PROJECT_ROOT/shell-scripts/logs"

# Initialize report file
{
    echo "=========================================="
    echo "PROJECT DEPLOYMENT REPORT"
    echo "=========================================="
    echo "Deployment Time: $(date)"
    echo "Deployment Mode: $DEPLOYMENT_MODE"
    echo "Project Root: $PROJECT_ROOT"
    echo "Timestamp: $TIMESTAMP"
    echo ""
    echo "=========================================="
} > "$DEPLOYMENT_REPORT"

# Function to print colored output
log_info() {
    echo -e "${BLUE}[INFO]${NC} $1" | tee -a "$DEPLOYMENT_REPORT"
}

log_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1" | tee -a "$DEPLOYMENT_REPORT"
}

log_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1" | tee -a "$DEPLOYMENT_REPORT"
}

log_error() {
    echo -e "${RED}[ERROR]${NC} $1" | tee -a "$DEPLOYMENT_REPORT"
}

log_section() {
    echo "" | tee -a "$DEPLOYMENT_REPORT"
    echo -e "${CYAN}========== $1 ==========${NC}" | tee -a "$DEPLOYMENT_REPORT"
    echo "" | tee -a "$DEPLOYMENT_REPORT"
}

# Function to check if script exists and is executable
check_script() {
    local script=$1
    if [ ! -f "$script" ]; then
        log_error "Script not found: $script"
        return 1
    fi
    if [ ! -x "$script" ]; then
        log_warning "Script not executable, making executable: $script"
        chmod +x "$script"
    fi
    return 0
}

# Function to validate project structure
validate_structure() {
    log_section "PROJECT STRUCTURE VALIDATION"
    
    local required_dirs=(
        "web-portal"
        "shell-scripts"
        "SDLC-documentation"
        "deployment"
    )
    
    local all_valid=true
    
    for dir in "${required_dirs[@]}"; do
        if [ -d "$PROJECT_ROOT/$dir" ]; then
            log_success "Directory found: $dir"
        else
            log_error "Directory missing: $dir"
            all_valid=false
        fi
    done
    
    # Check required files
    local required_files=(
        "web-portal/index.html"
        "web-portal/styles.css"
        "web-portal/tasks.js"
    )
    
    for file in "${required_files[@]}"; do
        if [ -f "$PROJECT_ROOT/$file" ]; then
            log_success "File found: $file"
        else
            log_error "File missing: $file"
            all_valid=false
        fi
    done
    
    if [ "$all_valid" = false ]; then
        log_error "Project structure validation failed"
        return 1
    fi
    
    log_success "Project structure validation passed"
    return 0
}

# Function to execute backup script
execute_backup() {
    log_section "EXECUTING BACKUP SCRIPT"
    
    local backup_script="$PROJECT_ROOT/shell-scripts/backup.sh"
    
    if ! check_script "$backup_script"; then
        log_error "Cannot execute backup script"
        return 1
    fi
    
    log_info "Running: $backup_script"
    
    # Run backup script with output capture
    if bash "$backup_script" >> "$DEPLOYMENT_REPORT" 2>&1; then
        log_success "Backup script executed successfully"
        
        # Count backups created
        local backup_count=$(ls -d "$PROJECT_ROOT/_backups"/project_backup_* 2>/dev/null | wc -l)
        log_info "Total backups: $backup_count"
        
        return 0
    else
        log_error "Backup script execution failed"
        return 1
    fi
}

# Function to execute folder automation script
execute_automation() {
    log_section "EXECUTING FOLDER AUTOMATION SCRIPT"
    
    local automation_script="$PROJECT_ROOT/shell-scripts/folder_automation.sh"
    
    if ! check_script "$automation_script"; then
        log_error "Cannot execute folder automation script"
        return 1
    fi
    
    log_info "Running: $automation_script"
    
    # Run automation script
    if bash "$automation_script" >> "$DEPLOYMENT_REPORT" 2>&1; then
        log_success "Folder automation script executed successfully"
        return 0
    else
        log_error "Folder automation script execution failed"
        return 1
    fi
}

# Function to execute log generation script
execute_logging() {
    log_section "EXECUTING LOG GENERATION SCRIPT"
    
    local log_script="$PROJECT_ROOT/shell-scripts/log_generation.sh"
    
    if ! check_script "$log_script"; then
        log_error "Cannot execute log generation script"
        return 1
    fi
    
    log_info "Running: $log_script (mode: $DEPLOYMENT_MODE)"
    
    # Run log script with appropriate mode
    if bash "$log_script" "$DEPLOYMENT_MODE" >> "$DEPLOYMENT_REPORT" 2>&1; then
        log_success "Log generation script executed successfully"
        
        # Count log files
        local log_count=$(ls "$PROJECT_ROOT/shell-scripts/logs"/*.txt 2>/dev/null | wc -l)
        log_info "Total log files generated: $log_count"
        
        return 0
    else
        log_error "Log generation script execution failed"
        return 1
    fi
}

# Function to generate deployment summary
generate_summary() {
    log_section "DEPLOYMENT SUMMARY"
    
    local total_size=$(du -sh "$PROJECT_ROOT" | cut -f1)
    local file_count=$(find "$PROJECT_ROOT" -type f ! -path '*/.git/*' ! -path '*/_backups/*' | wc -l)
    local dir_count=$(find "$PROJECT_ROOT" -type d ! -path '*/.git/*' ! -path '*/_backups/*' | wc -l)
    
    {
        echo ""
        echo "=========================================="
        echo "DEPLOYMENT STATISTICS"
        echo "=========================================="
        echo "Total Project Size: $total_size"
        echo "Total Files: $file_count"
        echo "Total Directories: $dir_count"
        echo ""
        echo "=========================================="
        echo "DEPLOYMENT LOCATIONS"
        echo "=========================================="
        echo "Project Root: $PROJECT_ROOT"
        echo "Backup Location: $PROJECT_ROOT/_backups"
        echo "Log Location: $PROJECT_ROOT/shell-scripts/logs"
        echo "Deployment Report: $DEPLOYMENT_REPORT"
        echo ""
    } >> "$DEPLOYMENT_REPORT"
    
    log_success "Deployment summary generated"
}

# Function to generate final status
generate_final_status() {
    log_section "FINAL DEPLOYMENT STATUS"
    
    if [ $1 -eq 0 ]; then
        {
            echo ""
            echo "=========================================="
            echo "DEPLOYMENT STATUS: SUCCESS ✓"
            echo "=========================================="
            echo "All deployment tasks completed successfully"
            echo "Project is ready for use"
            echo ""
            echo "Next Steps:"
            echo "1. Review deployment report: $DEPLOYMENT_REPORT"
            echo "2. Check log files in: $PROJECT_ROOT/shell-scripts/logs"
            echo "3. Open web portal: Open $PROJECT_ROOT/web-portal/index.html in browser"
            echo "4. Review Git history: git log --oneline"
            echo ""
            echo "Documentation available in: $PROJECT_ROOT/SDLC-documentation"
            echo "=========================================="
        } >> "$DEPLOYMENT_REPORT"
        
        log_success "Deployment completed successfully!"
        return 0
    else
        {
            echo ""
            echo "=========================================="
            echo "DEPLOYMENT STATUS: FAILED ✗"
            echo "=========================================="
            echo "Some deployment tasks did not complete"
            echo "Please review errors above"
            echo ""
            echo "Troubleshooting:"
            echo "1. Check deployment report: $DEPLOYMENT_REPORT"
            echo "2. Verify shell scripts are executable"
            echo "3. Ensure proper directory permissions"
            echo "=========================================="
        } >> "$DEPLOYMENT_REPORT"
        
        log_error "Deployment completed with errors"
        return 1
    fi
}

# Function to display deployment menu
show_menu() {
    echo ""
    echo -e "${CYAN}=========================================="
    echo "PROJECT DEPLOYMENT MENU"
    echo "==========================================${NC}"
    echo ""
    echo "Deployment Mode: $DEPLOYMENT_MODE"
    echo ""
    echo -e "${MAGENTA}Available Commands:${NC}"
    echo "  ./deploy.sh --full     Execute full deployment with detailed logging"
    echo "  ./deploy.sh --quick    Execute quick deployment with summary logging"
    echo "  ./deploy.sh --backup   Execute only backup"
    echo "  ./deploy.sh --status   Show deployment status"
    echo ""
}

# Main deployment execution
main() {
    local start_time=$(date +%s)
    local deployment_success=0
    
    log_section "DEPLOYMENT STARTED"
    log_info "Mode: $DEPLOYMENT_MODE"
    log_info "User: $(whoami)"
    log_info "System: $(uname -s)"
    
    # Validate project structure
    if ! validate_structure; then
        generate_final_status 1
        return 1
    fi
    
    # Execute backup
    if ! execute_backup; then
        log_warning "Backup failed, but continuing deployment"
        deployment_success=1
    fi
    
    # Execute folder automation
    if ! execute_automation; then
        log_error "Folder automation failed"
        deployment_success=1
    fi
    
    # Execute log generation
    if ! execute_logging; then
        log_error "Log generation failed"
        deployment_success=1
    fi
    
    # Generate summary
    generate_summary
    
    # Calculate deployment duration
    local end_time=$(date +%s)
    local duration=$((end_time - start_time))
    local minutes=$((duration / 60))
    local seconds=$((duration % 60))
    
    log_info "Deployment Duration: ${minutes}m ${seconds}s"
    
    # Generate final status and return
    generate_final_status $deployment_success
    return $deployment_success
}

# Handle special deployment modes
case "$DEPLOYMENT_MODE" in
    --status)
        log_section "DEPLOYMENT STATUS CHECK"
        log_info "Checking project structure..."
        if validate_structure; then
            log_success "Project structure is valid"
            echo ""
            echo -e "${GREEN}Project Status: READY FOR DEPLOYMENT${NC}"
        else
            log_error "Project structure has issues"
            echo ""
            echo -e "${RED}Project Status: NEEDS ATTENTION${NC}"
        fi
        exit 0
        ;;
    --backup)
        log_section "BACKUP ONLY DEPLOYMENT"
        if execute_backup; then
            log_success "Backup completed"
            exit 0
        else
            log_error "Backup failed"
            exit 1
        fi
        ;;
    --full|--quick)
        main
        exit $?
        ;;
    *)
        show_menu
        log_error "Unknown deployment mode: $DEPLOYMENT_MODE"
        exit 1
        ;;
esac
