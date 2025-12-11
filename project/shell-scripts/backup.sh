#!/bin/bash

# ========================================
# BACKUP SCRIPT - backup.sh
# ========================================
# Purpose: Backs up project files to a designated backup directory
# Usage: ./backup.sh [output_directory]
# ========================================

set -e  # Exit on error

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"
BACKUP_DIR="${1:-./_backups}"
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
BACKUP_NAME="project_backup_${TIMESTAMP}"
BACKUP_PATH="${BACKUP_DIR}/${BACKUP_NAME}"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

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

# Create backup directory if it doesn't exist
if [ ! -d "$BACKUP_DIR" ]; then
    log_info "Creating backup directory: $BACKUP_DIR"
    mkdir -p "$BACKUP_DIR"
fi

log_info "Starting backup process..."
log_info "Project Root: $PROJECT_ROOT"
log_info "Backup Destination: $BACKUP_PATH"

# Create backup directory structure
mkdir -p "$BACKUP_PATH"

# Files and directories to backup
ITEMS_TO_BACKUP=(
    "web-portal"
    "shell-scripts"
    "SDLC-documentation"
    "deployment"
    "README.md"
    ".gitignore"
)

# Perform backups
for item in "${ITEMS_TO_BACKUP[@]}"; do
    SOURCE="$PROJECT_ROOT/$item"
    DEST="$BACKUP_PATH/$item"

    if [ -e "$SOURCE" ]; then
        log_info "Backing up: $item"
        if [ -d "$SOURCE" ]; then
            cp -r "$SOURCE" "$DEST"
        else
            cp "$SOURCE" "$DEST"
        fi
        log_success "Backed up: $item"
    else
        log_warning "Not found, skipping: $item"
    fi
done

# Create backup manifest
MANIFEST="$BACKUP_PATH/BACKUP_MANIFEST.txt"
cat > "$MANIFEST" << EOF
=====================================
BACKUP MANIFEST
=====================================
Backup Date: $(date)
Backup Directory: $BACKUP_PATH
Project Root: $PROJECT_ROOT
Backup ID: $BACKUP_NAME

Files and Directories Backed Up:
=====================================
$(ls -lh "$BACKUP_PATH" | tail -n +2)

Backup Statistics:
=====================================
Total Size: $(du -sh "$BACKUP_PATH" | cut -f1)
File Count: $(find "$BACKUP_PATH" -type f | wc -l)
Directory Count: $(find "$BACKUP_PATH" -type d | wc -l)

=====================================
End of Manifest
=====================================
EOF

log_success "Backup manifest created: $MANIFEST"

# Calculate backup size
BACKUP_SIZE=$(du -sh "$BACKUP_PATH" | cut -f1)

# Generate summary
echo ""
echo "========================================="
log_success "Backup completed successfully!"
echo "========================================="
echo -e "${BLUE}Backup Summary:${NC}"
echo "  Location: $BACKUP_PATH"
echo "  Size: $BACKUP_SIZE"
echo "  Timestamp: $TIMESTAMP"
echo "========================================="
echo ""

# Optional: Create compressed archive
read -p "Create compressed archive? (y/n) " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    ARCHIVE_PATH="${BACKUP_DIR}/${BACKUP_NAME}.tar.gz"
    log_info "Creating compressed archive: $ARCHIVE_PATH"
    tar -czf "$ARCHIVE_PATH" -C "$BACKUP_DIR" "$BACKUP_NAME"
    ARCHIVE_SIZE=$(du -sh "$ARCHIVE_PATH" | cut -f1)
    log_success "Archive created successfully!"
    echo "  Archive Size: $ARCHIVE_SIZE"
fi

log_info "Backup script completed."
