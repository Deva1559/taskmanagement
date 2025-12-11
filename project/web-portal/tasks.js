// ========================================
// DAILY TASK MANAGER - JAVASCRIPT
// ========================================

class TaskManager {
    constructor() {
        this.tasks = [];
        this.currentFilter = 'all';
        this.editingTaskId = null;
        this.storageKey = 'dailyTasks';
        this.init();
    }

    init() {
        this.loadTasks();
        this.setupEventListeners();
        this.renderTasks();
        this.updateStatistics();
    }

    setupEventListeners() {
        // Form submission
        document.getElementById('taskForm').addEventListener('submit', (e) => {
            e.preventDefault();
            this.addTask();
        });

        // Filter buttons
        document.querySelectorAll('.filter-btn').forEach(btn => {
            btn.addEventListener('click', (e) => {
                document.querySelectorAll('.filter-btn').forEach(b => b.classList.remove('active'));
                e.target.classList.add('active');
                this.currentFilter = e.target.dataset.filter;
                this.renderTasks();
            });
        });

        // Action buttons
        document.getElementById('exportBtn').addEventListener('click', () => this.exportTasks());
        document.getElementById('clearCompletedBtn').addEventListener('click', () => this.clearCompleted());
        document.getElementById('clearAllBtn').addEventListener('click', () => this.clearAllTasks());
    }

    /**
     * Add a new task from form input
     */
    addTask() {
        const title = document.getElementById('taskTitle').value.trim();
        const description = document.getElementById('taskDescription').value.trim();
        const dueDate = document.getElementById('taskDueDate').value;
        const priority = document.getElementById('taskPriority').value;

        if (!title) {
            this.showAlert('Please enter a task title!', 'warning');
            return;
        }

        const task = {
            id: Date.now(),
            title,
            description,
            dueDate,
            priority,
            completed: false,
            createdAt: new Date().toLocaleString(),
            updatedAt: new Date().toLocaleString()
        };

        this.tasks.push(task);
        this.saveTasks();
        this.renderTasks();
        this.updateStatistics();
        this.resetForm();
        this.showAlert('Task added successfully!', 'success');
    }

    /**
     * Edit an existing task
     */
    editTask(id) {
        const task = this.tasks.find(t => t.id === id);
        if (!task) return;

        this.editingTaskId = id;

        // Populate form with task data
        document.getElementById('taskTitle').value = task.title;
        document.getElementById('taskDescription').value = task.description;
        document.getElementById('taskDueDate').value = task.dueDate;
        document.getElementById('taskPriority').value = task.priority;

        // Change form button text
        const submitBtn = document.querySelector('#taskForm button[type="submit"]');
        submitBtn.textContent = 'Update Task';
        submitBtn.style.background = '#ffc107';

        // Scroll to form
        document.querySelector('.form-section').scrollIntoView({ behavior: 'smooth' });

        // Mark form as editing
        document.getElementById('taskForm').dataset.editing = 'true';
    }

    /**
     * Update task from form (called on submit while editing)
     */
    updateTaskFromForm() {
        const task = this.tasks.find(t => t.id === this.editingTaskId);
        if (!task) return;

        task.title = document.getElementById('taskTitle').value.trim();
        task.description = document.getElementById('taskDescription').value.trim();
        task.dueDate = document.getElementById('taskDueDate').value;
        task.priority = document.getElementById('taskPriority').value;
        task.updatedAt = new Date().toLocaleString();

        this.editingTaskId = null;
        this.saveTasks();
        this.renderTasks();
        this.updateStatistics();
        this.resetForm();

        // Reset form button
        const submitBtn = document.querySelector('#taskForm button[type="submit"]');
        submitBtn.textContent = 'Add Task';
        submitBtn.style.background = '';
        document.getElementById('taskForm').dataset.editing = 'false';

        this.showAlert('Task updated successfully!', 'success');
    }

    /**
     * Delete a task
     */
    deleteTask(id) {
        if (!confirm('Are you sure you want to delete this task?')) return;

        this.tasks = this.tasks.filter(t => t.id !== id);
        this.saveTasks();
        this.renderTasks();
        this.updateStatistics();
        this.showAlert('Task deleted successfully!', 'success');
    }

    /**
     * Toggle task completion status
     */
    toggleTaskCompletion(id) {
        const task = this.tasks.find(t => t.id === id);
        if (task) {
            task.completed = !task.completed;
            task.updatedAt = new Date().toLocaleString();
            this.saveTasks();
            this.renderTasks();
            this.updateStatistics();
        }
    }

    /**
     * Filter tasks based on current filter
     */
    getFilteredTasks() {
        if (this.currentFilter === 'all') {
            return this.tasks;
        }
        return this.tasks.filter(t => t.priority === this.currentFilter);
    }

    /**
     * Render all tasks to the DOM
     */
    renderTasks() {
        const tasksList = document.getElementById('tasksList');
        const filteredTasks = this.getFilteredTasks();

        if (filteredTasks.length === 0) {
            tasksList.innerHTML = '<p class="empty-message">No tasks to display.</p>';
            return;
        }

        tasksList.innerHTML = filteredTasks.map(task => this.createTaskElement(task)).join('');

        // Add event listeners to task buttons
        document.querySelectorAll('.btn-complete').forEach(btn => {
            btn.addEventListener('click', (e) => {
                const taskId = parseInt(e.target.closest('.task-card').dataset.taskId);
                this.toggleTaskCompletion(taskId);
            });
        });

        document.querySelectorAll('.btn-edit').forEach(btn => {
            btn.addEventListener('click', (e) => {
                const taskId = parseInt(e.target.closest('.task-card').dataset.taskId);
                this.editTask(taskId);
            });
        });

        document.querySelectorAll('.btn-delete').forEach(btn => {
            btn.addEventListener('click', (e) => {
                const taskId = parseInt(e.target.closest('.task-card').dataset.taskId);
                this.deleteTask(taskId);
            });
        });
    }

    /**
     * Create HTML element for a task card
     */
    createTaskElement(task) {
        const dueDateDisplay = task.dueDate ? `<span>Due: ${task.dueDate}</span>` : '<span>No due date</span>';
        const completedClass = task.completed ? 'completed' : '';

        return `
            <div class="task-card ${task.priority} ${completedClass}" data-task-id="${task.id}">
                <div class="task-header">
                    <span class="task-title">${this.escapeHtml(task.title)}</span>
                    <span class="task-priority ${task.priority}">${task.priority.toUpperCase()}</span>
                </div>
                ${task.description ? `<p class="task-description">${this.escapeHtml(task.description)}</p>` : ''}
                <div class="task-meta">
                    <div class="task-date">${dueDateDisplay}</div>
                    <small style="color: #999;">Created: ${task.createdAt}</small>
                </div>
                <div class="task-actions">
                    <button class="btn btn-small btn-complete" title="${task.completed ? 'Mark as pending' : 'Mark as complete'}">
                        ${task.completed ? '✓ Completed' : '○ Pending'}
                    </button>
                    <button class="btn btn-small btn-edit" title="Edit task">✎ Edit</button>
                    <button class="btn btn-small btn-delete" title="Delete task">✕ Delete</button>
                </div>
            </div>
        `;
    }

    /**
     * Update statistics display
     */
    updateStatistics() {
        const totalCount = this.tasks.length;
        const completedCount = this.tasks.filter(t => t.completed).length;
        const pendingCount = totalCount - completedCount;

        document.getElementById('taskCount').textContent = `Total Tasks: ${totalCount}`;
        document.getElementById('completedCount').textContent = `Completed: ${completedCount}`;
        document.getElementById('pendingCount').textContent = `Pending: ${pendingCount}`;
    }

    /**
     * Clear all completed tasks
     */
    clearCompleted() {
        const completedCount = this.tasks.filter(t => t.completed).length;
        if (completedCount === 0) {
            this.showAlert('No completed tasks to clear!', 'warning');
            return;
        }

        if (!confirm(`Clear ${completedCount} completed task(s)?`)) return;

        this.tasks = this.tasks.filter(t => !t.completed);
        this.saveTasks();
        this.renderTasks();
        this.updateStatistics();
        this.showAlert('Completed tasks cleared!', 'success');
    }

    /**
     * Clear all tasks
     */
    clearAllTasks() {
        if (!confirm('Are you sure? This will delete ALL tasks permanently!')) return;

        this.tasks = [];
        this.saveTasks();
        this.renderTasks();
        this.updateStatistics();
        this.resetForm();
        this.showAlert('All tasks cleared!', 'success');
    }

    /**
     * Export tasks as JSON
     */
    exportTasks() {
        if (this.tasks.length === 0) {
            this.showAlert('No tasks to export!', 'warning');
            return;
        }

        const dataStr = JSON.stringify(this.tasks, null, 2);
        const dataBlob = new Blob([dataStr], { type: 'application/json' });
        const url = URL.createObjectURL(dataBlob);
        const link = document.createElement('a');
        link.href = url;
        link.download = `tasks_${new Date().toISOString().split('T')[0]}.json`;
        document.body.appendChild(link);
        link.click();
        document.body.removeChild(link);
        URL.revokeObjectURL(url);

        this.showAlert('Tasks exported successfully!', 'success');
    }

    /**
     * Save tasks to localStorage
     */
    saveTasks() {
        localStorage.setItem(this.storageKey, JSON.stringify(this.tasks));
    }

    /**
     * Load tasks from localStorage
     */
    loadTasks() {
        const stored = localStorage.getItem(this.storageKey);
        this.tasks = stored ? JSON.parse(stored) : [];
    }

    /**
     * Reset form to initial state
     */
    resetForm() {
        document.getElementById('taskForm').reset();
        this.editingTaskId = null;
        document.getElementById('taskForm').dataset.editing = 'false';
        const submitBtn = document.querySelector('#taskForm button[type="submit"]');
        submitBtn.textContent = 'Add Task';
        submitBtn.style.background = '';
    }

    /**
     * Show alert notification
     */
    showAlert(message, type = 'info') {
        // Create alert element
        const alert = document.createElement('div');
        alert.className = `alert alert-${type}`;
        alert.textContent = message;
        alert.style.cssText = `
            position: fixed;
            top: 20px;
            right: 20px;
            padding: 16px 24px;
            background: ${this.getAlertColor(type)};
            color: white;
            border-radius: 6px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.15);
            z-index: 10000;
            animation: slideInRight 0.3s ease;
            font-weight: 500;
        `;

        document.body.appendChild(alert);

        // Auto remove after 3 seconds
        setTimeout(() => {
            alert.style.animation = 'slideOutRight 0.3s ease';
            setTimeout(() => alert.remove(), 300);
        }, 3000);
    }

    /**
     * Get alert color based on type
     */
    getAlertColor(type) {
        const colors = {
            success: '#28a745',
            warning: '#ffc107',
            error: '#dc3545',
            info: '#17a2b8'
        };
        return colors[type] || colors.info;
    }

    /**
     * Escape HTML to prevent XSS
     */
    escapeHtml(text) {
        const div = document.createElement('div');
        div.textContent = text;
        return div.innerHTML;
    }
}

/**
 * Handle form submission
 */
document.addEventListener('DOMContentLoaded', function() {
    const taskManager = new TaskManager();

    // Override form submission to handle edit/add
    document.getElementById('taskForm').addEventListener('submit', function(e) {
        e.preventDefault();
        if (taskManager.editingTaskId) {
            taskManager.updateTaskFromForm();
        } else {
            taskManager.addTask();
        }
    });
});

// Add CSS animation keyframes to the document
const style = document.createElement('style');
style.textContent = `
    @keyframes slideInRight {
        from {
            transform: translateX(100%);
            opacity: 0;
        }
        to {
            transform: translateX(0);
            opacity: 1;
        }
    }

    @keyframes slideOutRight {
        from {
            transform: translateX(0);
            opacity: 1;
        }
        to {
            transform: translateX(100%);
            opacity: 0;
        }
    }
`;
document.head.appendChild(style);
