# PROJECT FLOWCHARTS

## 1. APPLICATION STARTUP FLOW

```
┌─────────────────────────┐
│  Browser Load           │
│  index.html             │
└────────────┬────────────┘
             │
             ▼
┌─────────────────────────┐
│ Load CSS (styles.css)   │
└────────────┬────────────┘
             │
             ▼
┌─────────────────────────┐
│ Load JS (tasks.js)      │
└────────────┬────────────┘
             │
             ▼
┌─────────────────────────┐
│ DOMContentLoaded Event  │
└────────────┬────────────┘
             │
             ▼
┌─────────────────────────┐
│ TaskManager.init()      │
├─────────────────────────┤
│ 1. loadTasks()          │
│ 2. setupListeners()     │
│ 3. renderTasks()        │
│ 4. updateStats()        │
└────────────┬────────────┘
             │
             ▼
┌─────────────────────────┐
│ Application Ready       │
│ Display UI              │
└─────────────────────────┘
```

## 2. ADD TASK FLOW

```
┌──────────────────────────────┐
│ User Clicks "Add Task"       │
│ Submits Form                 │
└───────────┬──────────────────┘
            │
            ▼
┌──────────────────────────────┐
│ Form Submit Event Handler    │
└───────────┬──────────────────┘
            │
            ▼
┌──────────────────────────────┐
│ Validate Inputs              │
├──────────────────────────────┤
│ Title Required?              │
│ Max Length OK?               │
└───────────┬──────────────────┘
            │
        ┌───┴────┐
        │         │
       NO        YES
        │         │
        ▼         ▼
    ┌────┐   ┌─────────────────────┐
    │Error│   │ Create Task Object  │
    │Alert│   │ - Generate ID       │
    └────┘    │ - Set timestamp     │
              │ - Default status    │
              └──────────┬──────────┘
                         │
                         ▼
              ┌─────────────────────┐
              │ Add to tasks Array   │
              └──────────┬──────────┘
                         │
                         ▼
              ┌─────────────────────┐
              │ saveTasks() to LS    │
              └──────────┬──────────┘
                         │
                         ▼
              ┌─────────────────────┐
              │ renderTasks()       │
              │ updateStatistics()  │
              │ resetForm()         │
              │ showAlert(success)  │
              └─────────────────────┘
```

## 3. EDIT TASK FLOW

```
┌──────────────────────────────┐
│ User Clicks Edit Button      │
│ on Task Card                 │
└───────────┬──────────────────┘
            │
            ▼
┌──────────────────────────────┐
│ editTask(taskId)             │
├──────────────────────────────┤
│ 1. Find task by ID           │
│ 2. Check if exists           │
└───────────┬──────────────────┘
            │
        ┌───┴────┐
        │         │
      NOT        YES
      FOUND     FOUND
        │         │
        ▼         ▼
    ┌────┐   ┌─────────────────────┐
    │Exit │   │ Set editingTaskId    │
    └────┘    │ Populate form with  │
              │ task data           │
              │ Change button text  │
              │ Scroll to form      │
              └──────────┬──────────┘
                         │
                         ▼
              ┌─────────────────────┐
              │ User Modifies Form   │
              │ & Submits           │
              └──────────┬──────────┘
                         │
                         ▼
              ┌─────────────────────┐
              │ updateTaskFromForm() │
              ├─────────────────────┤
              │ 1. Find task        │
              │ 2. Update fields    │
              │ 3. Update timestamp │
              │ 4. saveTasks()      │
              │ 5. resetForm()      │
              │ 6. renderTasks()    │
              └─────────────────────┘
```

## 4. DELETE TASK FLOW

```
┌──────────────────────────────┐
│ User Clicks Delete Button    │
└───────────┬──────────────────┘
            │
            ▼
┌──────────────────────────────┐
│ Show Confirmation Dialog     │
├──────────────────────────────┤
│ "Are you sure?"              │
└───────────┬──────────────────┘
            │
        ┌───┴────┐
        │         │
      CANCEL    CONFIRM
        │         │
        ▼         ▼
    ┌────┐   ┌─────────────────────┐
    │Exit │   │ deleteTask(taskId)  │
    └────┘    │ Filter array        │
              │ Remove task         │
              │ saveTasks()         │
              │ renderTasks()       │
              │ updateStats()       │
              │ showAlert(success)  │
              └─────────────────────┘
```

## 5. FILTER TASKS FLOW

```
┌──────────────────────────────┐
│ User Clicks Filter Button    │
│ (All/Low/Medium/High)        │
└───────────┬──────────────────┘
            │
            ▼
┌──────────────────────────────┐
│ Get Filter Type from Button  │
│ data-filter attribute        │
└───────────┬──────────────────┘
            │
            ▼
┌──────────────────────────────┐
│ Update currentFilter Variable │
└───────────┬──────────────────┘
            │
            ▼
┌──────────────────────────────┐
│ Update Button Styling        │
│ Add "active" class           │
└───────────┬──────────────────┘
            │
            ▼
┌──────────────────────────────┐
│ renderTasks()                │
├──────────────────────────────┤
│ IF filter == 'all'           │
│   Use all tasks              │
│ ELSE                         │
│   Filter by priority         │
└────────────┬─────────────────┘
             │
             ▼
┌──────────────────────────────┐
│ Display Filtered Tasks       │
└──────────────────────────────┘
```

## 6. TOGGLE TASK COMPLETION FLOW

```
┌──────────────────────────────┐
│ User Clicks Complete Button  │
└───────────┬──────────────────┘
            │
            ▼
┌──────────────────────────────┐
│ toggleTaskCompletion(taskId) │
├──────────────────────────────┤
│ 1. Find task by ID           │
│ 2. Flip completed boolean    │
│ 3. Update timestamp          │
│ 4. saveTasks()               │
│ 5. renderTasks()             │
│ 6. updateStats()             │
└──────────────────────────────┘
```

## 7. SHELL SCRIPT BACKUP FLOW

```
┌──────────────────────────────┐
│ User Runs: ./backup.sh       │
└───────────┬──────────────────┘
            │
            ▼
┌──────────────────────────────┐
│ Check/Create Backup Dir      │
└───────────┬──────────────────┘
            │
            ▼
┌──────────────────────────────┐
│ For Each Item in LIST:       │
├──────────────────────────────┤
│ 1. Check if exists           │
│ 2. Copy to backup dir        │
│ 3. Log result                │
└───────────┬──────────────────┘
            │
            ▼
┌──────────────────────────────┐
│ Create BACKUP_MANIFEST.txt   │
├──────────────────────────────┤
│ - Backup date/time           │
│ - File listing               │
│ - Statistics                 │
└───────────┬──────────────────┘
            │
            ▼
┌──────────────────────────────┐
│ User Chooses Compression     │
└───────────┬──────────────────┘
            │
        ┌───┴────┐
        │         │
        NO       YES
        │         │
        ▼         ▼
    ┌────┐   ┌──────────────┐
    │End │   │ tar -czf     │
    └────┘    │ Create .gz   │
              └──────────────┘
```

## 8. SHELL SCRIPT FOLDER AUTOMATION FLOW

```
┌──────────────────────────────┐
│ User Runs: folder_automation │
│           .sh                │
└───────────┬──────────────────┘
            │
            ▼
┌──────────────────────────────┐
│ Create Standard Directories  │
├──────────────────────────────┤
│ For each required dir:       │
│   mkdir -p dir               │
└───────────┬──────────────────┘
            │
            ▼
┌──────────────────────────────┐
│ Organize Files by Type       │
├──────────────────────────────┤
│ Count and report:            │
│ - HTML files                 │
│ - CSS files                  │
│ - JS files, etc.             │
└───────────┬──────────────────┘
            │
            ▼
┌──────────────────────────────┐
│ Clean Temporary Files        │
├──────────────────────────────┤
│ Remove: *.tmp, *.bak, etc.   │
└───────────┬──────────────────┘
            │
            ▼
┌──────────────────────────────┐
│ Validate Structure Integrity │
├──────────────────────────────┤
│ Check each required dir      │
│ Check required files exist   │
└───────────┬──────────────────┘
            │
            ▼
┌──────────────────────────────┐
│ Generate Reports             │
├──────────────────────────────┤
│ - Organization report        │
│ - Validation report          │
│ - Summary report             │
└───────────────────────────────┘
```

## 9. DEPLOYMENT FLOW

```
┌──────────────────────────────┐
│ User Runs: ./deploy.sh       │
└───────────┬──────────────────┘
            │
            ▼
┌──────────────────────────────┐
│ Validate Project Structure   │
└───────────┬──────────────────┘
            │
            ▼
┌──────────────────────────────┐
│ Execute: backup.sh           │
│ (Create project backup)      │
└───────────┬──────────────────┘
            │
            ▼
┌──────────────────────────────┐
│ Execute: folder_automation.sh│
│ (Organize & validate)        │
└───────────┬──────────────────┘
            │
            ▼
┌──────────────────────────────┐
│ Execute: log_generation.sh   │
│ (Create comprehensive logs)  │
└───────────┬──────────────────┘
            │
            ▼
┌──────────────────────────────┐
│ Create Deployment Report     │
├──────────────────────────────┤
│ - Timestamp                  │
│ - All operations status      │
│ - Summary stats              │
└───────────┬──────────────────┘
            │
            ▼
┌──────────────────────────────┐
│ Display Deployment Summary   │
├──────────────────────────────┤
│ - Status (SUCCESS/FAILED)    │
│ - Duration                   │
│ - Output locations           │
└───────────────────────────────┘
```

## 10. DATA PERSISTENCE FLOW

```
┌──────────────────────────────┐
│ Task Change Occurs           │
│ (Add/Edit/Delete/Complete)   │
└───────────┬──────────────────┘
            │
            ▼
┌──────────────────────────────┐
│ Update tasks Array           │
└───────────┬──────────────────┘
            │
            ▼
┌──────────────────────────────┐
│ Call saveTasks()             │
├──────────────────────────────┤
│ JSON.stringify(tasks)        │
│ localStorage.setItem()       │
└───────────┬──────────────────┘
            │
            ▼
┌──────────────────────────────┐
│ Browser's Local Storage      │
│ Persists Data                │
└───────────────────────────────┘

┌──────────────────────────────┐
│ User Closes/Reopens Browser  │
└───────────┬──────────────────┘
            │
            ▼
┌──────────────────────────────┐
│ TaskManager.init() calls     │
│ loadTasks()                  │
├──────────────────────────────┤
│ localStorage.getItem()       │
│ JSON.parse()                 │
│ Restore tasks Array          │
└───────────┬──────────────────┘
            │
            ▼
┌──────────────────────────────┐
│ All Tasks Restored           │
│ Display Previous State       │
└──────────────────────────────┘
```

---

**Document Version:** 1.0  
**Last Updated:** December 4, 2025
