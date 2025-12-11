# Daily Task Management Portal

## 📋 Project Overview

This is a comprehensive student project that combines:
- **Web Application**: HTML5, CSS3, and vanilla JavaScript task management system
- **Shell Scripts**: Automated backup, folder organization, and logging utilities
- **SDLC Documentation**: Complete requirement specifications, module design, and flowcharts
- **Version Control**: Git integration with clear commit history

**Project Status**: Complete & Ready for Deployment  
**Version**: 1.0.0  
**Last Updated**: December 4, 2025

---

## 🎯 Project Features

### Web Portal Features
- ✅ **Task Management**: Create, read, update, and delete tasks
- ✅ **Priority Levels**: Categorize tasks by low, medium, and high priority
- ✅ **Task Status**: Mark tasks as completed or pending
- ✅ **Data Persistence**: All data stored in browser's localStorage
- ✅ **Filtering**: Filter tasks by priority level
- ✅ **Statistics**: Real-time task statistics (total, completed, pending)
- ✅ **Export**: Download tasks as JSON file
- ✅ **Responsive Design**: Works on desktop, tablet, and mobile devices
- ✅ **Form Validation**: Input validation with user feedback

### Shell Script Features
- ✅ **Backup Script**: Create timestamped project backups with manifest
- ✅ **Folder Automation**: Organize directories, clean temp files, validate structure
- ✅ **Log Generation**: Generate comprehensive project activity logs
- ✅ **Deployment Script**: Orchestrate all automation scripts

### SDLC Documentation
- ✅ **Requirement Specifications**: Detailed functional and non-functional requirements
- ✅ **Module Design Document**: Architecture and component descriptions
- ✅ **Flowcharts**: Visual representations of application flows

---

## 📁 Project Structure

```
project/
├── web-portal/                          # Web application
│   ├── index.html                      # HTML structure
│   ├── styles.css                      # CSS styling (responsive)
│   ├── tasks.js                        # JavaScript application logic
│   └── assets/                         # Assets directory (images, fonts)
│
├── shell-scripts/                       # Automation scripts
│   ├── backup.sh                       # Project backup script
│   ├── folder_automation.sh            # Folder organization script
│   ├── log_generation.sh               # Log generation script
│   └── logs/                           # Generated log files
│
├── SDLC-documentation/                  # Project documentation
│   ├── REQUIREMENT_SPECIFICATIONS.md   # Detailed requirements
│   ├── MODULES_DESIGN_DOCUMENT.md      # Architecture and modules
│   ├── FLOWCHARTS.md                   # Visual flowcharts
│   ├── design/                         # Design artifacts
│   └── testing/                        # Testing documentation
│
├── deployment/                          # Deployment scripts
│   ├── deploy.sh                       # Main deployment orchestrator
│   ├── archives/                       # Deployment archives
│   └── reports/                        # Deployment reports
│
├── README.md                           # This file
├── .gitignore                          # Git ignore rules
└── .git/                               # Git repository
```

---

## 🚀 Quick Start Guide

### Prerequisites
- **For Web Portal**: Modern web browser (Chrome, Firefox, Safari, Edge)
- **For Shell Scripts**: Linux/Unix environment or WSL on Windows
- **For Git**: Git version 2.0 or higher

### 1. Opening the Web Portal

Simply open the web portal in your browser:

```bash
# On Windows
start web-portal/index.html

# On macOS
open web-portal/index.html

# On Linux
xdg-open web-portal/index.html
```

Or open the file manually by double-clicking `web-portal/index.html`

### 2. Using the Task Manager

**Adding a Task:**
1. Enter task title (required)
2. Add optional description
3. Set due date (optional)
4. Select priority level
5. Click "Add Task"

**Managing Tasks:**
- Click "✓ Pending" to mark task as complete
- Click "✎ Edit" to modify task details
- Click "✕ Delete" to remove a task

**Filtering Tasks:**
- Use filter buttons to view tasks by priority
- Statistics update in real-time

**Additional Actions:**
- "📥 Export Tasks" - Download tasks as JSON
- "🗑️ Clear Completed" - Remove all completed tasks
- "⚠️ Clear All Tasks" - Remove all tasks (with confirmation)

---

## 🛠️ Shell Scripts Usage

### Running Scripts on Linux/Unix

First, make scripts executable:

```bash
chmod +x shell-scripts/backup.sh
chmod +x shell-scripts/folder_automation.sh
chmod +x shell-scripts/log_generation.sh
chmod +x deployment/deploy.sh
```

### 1. Backup Script

```bash
# Create backup in default location
./shell-scripts/backup.sh

# Create backup in custom location
./shell-scripts/backup.sh /path/to/backup/dir

# Script will ask if you want to compress the backup
# Available backups are stored in _backups/ directory
```

**What it does:**
- Creates timestamped backup directory
- Copies all project files
- Generates backup manifest with metadata
- Optional tar.gz compression
- Provides backup statistics

### 2. Folder Automation Script

```bash
./shell-scripts/folder_automation.sh

# Results:
# - Creates standard directory structure
# - Organizes files by type
# - Cleans temporary files
# - Validates directory integrity
# - Generates detailed reports
```

**Generated Reports:**
- `file_organization_*.txt` - File type analysis
- `structure_validation_*.txt` - Directory validation
- `automation_summary_*.txt` - Summary report

### 3. Log Generation Script

```bash
# Quick logging (summary)
./shell-scripts/log_generation.sh --quick

# Full detailed logging
./shell-scripts/log_generation.sh --full

# Results in: shell-scripts/logs/
```

**Generated Logs:**
- `project_activity_*.log` - Main activity log
- `file_count_*.txt` - File statistics
- `disk_usage_*.txt` - Disk usage report

### 4. Deployment Script (Main Orchestrator)

```bash
# Full deployment with detailed logging
./deployment/deploy.sh --full

# Quick deployment with summary
./deployment/deploy.sh --quick

# Backup only
./deployment/deploy.sh --backup

# Check deployment status
./deployment/deploy.sh --status
```

**Deployment Process:**
1. Validates project structure
2. Creates project backup
3. Runs folder automation
4. Generates comprehensive logs
5. Creates deployment report
6. Displays deployment summary

---

## 📚 Documentation

### Requirement Specifications
**File**: `SDLC-documentation/REQUIREMENT_SPECIFICATIONS.md`

Contains:
- Project objectives
- Functional requirements (UI, data, scripts, deployment)
- Non-functional requirements (performance, security, compatibility)
- Acceptance criteria
- Development schedule

### Module Design Document
**File**: `SDLC-documentation/MODULES_DESIGN_DOCUMENT.md`

Contains:
- Architecture overview
- Detailed module descriptions
- Data structures and interfaces
- File structure
- Technology stack
- Module dependencies

### Flowcharts
**File**: `SDLC-documentation/FLOWCHARTS.md`

Contains visual flowcharts for:
- Application startup
- Task CRUD operations
- Task filtering and statistics
- Shell script execution
- Deployment workflow

---

## 💾 Data Persistence

### How Data is Stored

Tasks are automatically saved to browser's `localStorage` when:
- A new task is created
- A task is edited
- A task is deleted
- A task status is changed

### Accessing Your Data

All data is stored in browser's localStorage under the key `dailyTasks` and persists across:
- Browser restarts
- Computer restarts
- Browser updates

**To backup your data**:
1. Click "📥 Export Tasks" button
2. A JSON file will be downloaded with all your tasks
3. You can share this file or keep it safe

**To clear all data**:
1. Click "⚠️ Clear All Tasks" button
2. Confirm the action
3. All tasks will be permanently deleted

---

## 🔐 Security & Privacy

- **No server communication**: All data stays in your browser
- **No tracking**: No analytics or tracking code
- **XSS protection**: Input is sanitized to prevent script injection
- **Local only**: No data is sent to external servers
- **Browser storage**: Standard HTML5 localStorage is used

---

## 🎨 Customization

### Theme Colors

To change the color scheme, modify the gradient in `styles.css`:

```css
.header {
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    /* Change these hex colors to your preference */
}
```

### Tasks Per Page

The application loads all tasks but you can modify the `renderTasks()` method in `tasks.js` to implement pagination if needed.

### Priority Levels

To add or modify priority levels, edit in two places:

1. **HTML** - `index.html`:
```html
<option value="new-level">New Level</option>
```

2. **CSS** - `styles.css`:
```css
.task-card.new-level {
    border-left-color: #newcolor;
    background: #newbgcolor;
}
```

---

## 🐛 Troubleshooting

### Web Portal Issues

**Tasks not saving?**
- Check if browser allows localStorage
- Clear browser cache and try again
- Try incognito/private mode

**Interface looks broken?**
- Clear browser cache (Ctrl+Shift+Delete)
- Refresh the page (F5)
- Try a different modern browser

**Can't edit/delete tasks?**
- Ensure JavaScript is enabled
- Check browser console for errors (F12)

### Shell Script Issues

**Scripts not running?**
- Make sure they're executable: `chmod +x script.sh`
- Ensure running on Linux/Unix or WSL
- Check line endings if transferred from Windows

**Permission denied?**
```bash
chmod +x shell-scripts/*.sh
chmod +x deployment/deploy.sh
```

**Scripts won't create files?**
- Ensure directory permissions
- Check available disk space
- Verify write permissions

---

## 📊 Git Repository

The project uses Git for version control. Key commits include:

```bash
# View commit history
git log --oneline

# View detailed changes
git log --stat

# View specific commit
git show <commit-hash>
```

**Current branches:**
- `master` - Main development branch with all features

---

## 📈 Project Statistics

- **Total Files**: 10+ source files
- **Lines of Code**: ~3000+ lines (HTML, CSS, JS, Shell)
- **Documentation Pages**: 3 comprehensive documents
- **Supported Browsers**: Chrome, Firefox, Safari, Edge
- **Mobile Support**: Yes (responsive design)
- **External Dependencies**: None (vanilla JavaScript)

---

## 🎓 Learning Outcomes

This project demonstrates:

✅ **Frontend Development**
- Semantic HTML5 structure
- Modern CSS3 with responsive design
- Vanilla JavaScript (no frameworks)
- DOM manipulation and event handling
- Browser APIs (localStorage, JSON)

✅ **Backend Scripting**
- Bash shell script programming
- File system operations
- Error handling and logging
- Script automation and orchestration

✅ **Software Engineering**
- Requirements specification
- Architecture design
- Module documentation
- Flowchart design
- Version control with Git

✅ **Best Practices**
- Input validation and sanitization
- Data persistence
- User feedback mechanisms
- Responsive design
- Code organization and comments

---

## 📝 License

This is a student project created for educational purposes.

---

## 👥 Contributors

**Development Team**: Student Developer(s)  
**Project Lead**: Educational Institution  
**Last Modified**: December 4, 2025

---

## 📞 Support & Questions

For issues or questions:

1. **Review Documentation**: Check `SDLC-documentation/` folder
2. **Check Logs**: Review generated log files in `shell-scripts/logs/`
3. **Browser Console**: Press F12 to see any JavaScript errors
4. **Git History**: Use `git log` to see all changes

---

## 🚀 Next Steps

1. **Open the Portal**: Open `web-portal/index.html` in browser
2. **Create Tasks**: Start adding and managing your tasks
3. **Run Deployment**: Execute `./deployment/deploy.sh --full` on Linux
4. **Review Logs**: Check generated reports in `shell-scripts/logs/`
5. **Explore Code**: Review the source code with provided documentation
6. **Commit Changes**: Use Git to track your modifications

---

## ✨ Features Showcase

### Real-time Statistics
- Task count updates instantly
- Completed vs pending tasks tracked
- Visual progress indicators

### Smart Filtering
- Filter by priority level
- Quick view of specific task categories
- Active filter indicator

### Responsive Design
- Desktop: Full featured interface
- Tablet: Optimized layout
- Mobile: Touch-friendly controls

### Data Export
- Export all tasks as JSON
- Timestamped filenames
- Compatible with other applications

---

## 📚 Additional Resources

### Web Standards Used
- HTML5 Semantic Elements
- CSS3 Flexbox & Grid
- ES6+ JavaScript Features
- localStorage Web API

### Development Tools
- Git Version Control
- Bash Scripting
- Browser DevTools (F12)
- Text Editor/IDE

### Reading Materials
- REQUIREMENT_SPECIFICATIONS.md - What the system does
- MODULES_DESIGN_DOCUMENT.md - How the system is built
- FLOWCHARTS.md - Visual process flows

---

**Version**: 1.0.0  
**Status**: Complete  
**Last Updated**: December 4, 2025  
**URL**: Open `web-portal/index.html` in your browser
