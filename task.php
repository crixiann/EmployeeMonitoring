<?php
session_start();
include 'db.php';

if (!isset($_SESSION['username'])) {
    header('Location: login.php');
    exit();
}

$current_user_id = $_SESSION['user_id'];
$is_manager = ($_SESSION['role'] === 'manager');
$is_admin = ($_SESSION['role'] === 'admin');

// Handle task creation
if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['title'])) {
    $user_id = $_POST['user_id'] ?? '';
    $title = $_POST['title'] ?? '';
    $description = $_POST['description'] ?? '';
    $start_date = $_POST['start_date'] ?? date('Y-m-d');
    $due_date = $_POST['due_date'] ?? date('Y-m-d', strtotime('+1 week'));
    $status = $_POST['status'] ?? 'Pending';

    $stmt = $conn->prepare("INSERT INTO tasks (user_id, title, description, assigned_by, start_date, due_date, status, created_at) VALUES (?, ?, ?, ?, ?, ?, ?, NOW())");
    $stmt->bind_param("issssss", $user_id, $title, $description, $current_user_id, $start_date, $due_date, $status);
    $stmt->execute();
    
    // Create notification for the assigned user
    $task_id = $stmt->insert_id;
    $assigned_to = $conn->query("SELECT username FROM users WHERE id = $user_id")->fetch_assoc()['username'];
    $message = "New task assigned: $title (Due: $due_date)";
    $conn->query("INSERT INTO notifications (user_id, message, task_id, created_at) VALUES ($user_id, '$message', $task_id, NOW())");
    // Set session flag for dashboard success message
    $_SESSION['task_success'] = true;
    header('Location: task.php');
    exit();
}

// Handle task status update
if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['update_status'])) {
    $task_id = $_POST['task_id'];
    $new_status = $_POST['new_status'];
    
    $stmt = $conn->prepare("UPDATE tasks SET status = ? WHERE id = ?");
    $stmt->bind_param("si", $new_status, $task_id);
    $stmt->execute();
    
    header('Location: task.php');
    exit();
}

// Fetch tasks based on user role
if ($is_admin || $is_manager) {
    $tasks = $conn->query("SELECT t.*, u.username as assigned_to, ab.username as assigned_by_name 
                          FROM tasks t 
                          JOIN users u ON t.user_id = u.id 
                          JOIN users ab ON t.assigned_by = ab.id 
                          ORDER BY t.status, t.due_date");
} else {
    $tasks = $conn->query("SELECT t.*, u.username as assigned_to, ab.username as assigned_by_name 
                          FROM tasks t 
                          JOIN users u ON t.user_id = u.id 
                          JOIN users ab ON t.assigned_by = ab.id 
                          WHERE t.user_id = $current_user_id 
                          ORDER BY t.status, t.due_date");
}

// Count tasks by status
$task_counts = [
    'total' => 0,
    'Pending' => 0,
    'In Progress' => 0,
    'Completed' => 0
];

$count_result = $conn->query("SELECT status, COUNT(*) as count FROM tasks " . 
                            ($is_admin || $is_manager ? "" : "WHERE user_id = $current_user_id ") . 
                            "GROUP BY status");
while ($row = $count_result->fetch_assoc()) {
    $task_counts[$row['status']] = $row['count'];
    $task_counts['total'] += $row['count'];
}

// Fetch users for dropdown (admin/manager only)
$users = null;
if ($is_admin || $is_manager) {
    $users = $conn->query("SELECT id, username FROM users WHERE role IN ('employee', 'staff') AND (is_deleted = 0 OR is_deleted IS NULL)");
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Task Management</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="assets/css/dashboard.css">
    <style>
        .task-stats {
            display: flex;
            gap: 1rem;
            margin-bottom: 1.5rem;
            flex-wrap: wrap;
        }
        .stat-card {
             background: linear-gradient(135deg, #212529 60%, #4361ee 100%);
            flex: 1;
            min-width: 200px;
            background: #fff;
            border-radius: 10px;
            padding: 1.5rem;
            box-shadow: 0 4px 6px rgba(0,0,0,0.1);
        }
        .stat-card h3 {
            margin-top: 0;
            color: #555;
            font-size: 1rem;
        }
        .stat-card .count {
            font-size: 2rem;
            font-weight: 700;
            margin: 0.5rem 0;
        }
        .total-tasks { border-left: 4px solid #3a86ff; }
        .pending-tasks { border-left: 4px solid #ffdd57; }
        .progress-tasks { border-left: 4px solid #ff851b; }
        .completed-tasks { border-left: 4px solid #23d160; }
        
        .task-form {
            background: #fff;
            border-radius: 10px;
            padding: 1.5rem;
            margin-bottom: 1.5rem;
            box-shadow: 0 4px 6px rgba(0,0,0,0.1);
        }
        .form-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 1rem;
        }
        .form-group {
            margin-bottom: 1rem;
        }
        .form-group label {
            display: block;
            margin-bottom: 0.5rem;
            font-weight: 500;
        }
        .form-control {
            width: 100%;
            padding: 0.75rem;
            border: 1px solid #ddd;
            border-radius: 6px;
            font-family: 'Inter', sans-serif;
        }
        .btn {
            background: #3a86ff;
            color: white;
            border: none;
            padding: 0.75rem 1.5rem;
            border-radius: 6px;
            cursor: pointer;
            font-weight: 500;
            transition: background 0.2s;
        }
        .btn:hover {
            background: #2a75e6;
        }
        
        .task-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 1.5rem;
        }
        .task-table th, .task-table td {
            padding: 1rem;
            text-align: left;
            border-bottom: 1px solid #eee;
        }
        .task-table th {
            background: #f8f9fa;
            font-weight: 500;
            color: #555;
        }
        .task-table tr:hover {
            background: #f8f9fa;
        }
        .status-badge {
            display: inline-block;
            padding: 0.25rem 0.75rem;
            border-radius: 20px;
            font-size: 0.85rem;
            font-weight: 500;
        }
        .status-pending {
            background: #fff3cd;
            color: #856404;
        }
        .status-inprogress {
            background: #ffe8d1;
            color: #d35400;
        }
        .status-completed {
            background: #d4edda;
            color: #155724;
        }
        .action-btn {
            padding: 0.5rem 1rem;
            border-radius: 4px;
            font-size: 0.85rem;
            margin-right: 0.5rem;
            cursor: pointer;
        }
        .complete-btn {
            background: #28a745;
            color: white;
            border: none;
        }
        .complete-btn:hover {
            background: #218838;
        }
    </style>
</head>
<body>
    <div class="dashboard">
        <?php include 'sidebar.php'; ?>

        <main class="main-content">
            <div class="header">
                <h1>Task Management</h1>
            </div>

            <!-- Task Statistics -->
            <div class="task-stats">
                <div class="stat-card total-tasks">
                    <h3>Total Tasks</h3>
                    <div class="count"><?= $task_counts['total'] ?></div>
                </div>
                <div class="stat-card pending-tasks">
                    <h3>Pending</h3>
                    <div class="count"><?= $task_counts['Pending'] ?></div>
                </div>
                <div class="stat-card progress-tasks">
                    <h3>In Progress</h3>
                    <div class="count"><?= $task_counts['In Progress'] ?></div>
                </div>
                <div class="stat-card completed-tasks">
                    <h3>Completed</h3>
                    <div class="count"><?= $task_counts['Completed'] ?></div>
                </div>
            </div>

            <!-- Task Creation Form (for managers/admins) -->
            <?php if ($is_admin || $is_manager): ?>
            <div class="task-form">
                <h2><i class="fas fa-plus-circle"></i> Assign New Task</h2>
                <form method="POST">
                    <div class="form-grid">
                        <div class="form-group">
                            <label>Assign to</label>
                            <select name="user_id" class="form-control" required>
                                <option value="">Select Employee</option>
                                <?php while ($user = $users->fetch_assoc()): ?>
                                    <option value="<?= $user['id'] ?>"><?= htmlspecialchars($user['username']) ?></option>
                                <?php endwhile; ?>
                            </select>
                        </div>
                        <div class="form-group">
                            <label>Task Title</label>
                            <input type="text" name="title" class="form-control" required>
                        </div>
                        <div class="form-group">
                            <label>Description</label>
                            <input type="text" name="description" class="form-control" required>
                        </div>
                        <div class="form-group">
                            <label>Start Date</label>
                            <input type="date" name="start_date" class="form-control" value="<?= date('Y-m-d') ?>">
                        </div>
                        <div class="form-group">
                            <label>Due Date</label>
                            <input type="date" name="due_date" class="form-control" value="<?= date('Y-m-d', strtotime('+1 week')) ?>">
                        </div>
                        <div class="form-group">
                            <label>Status</label>
                            <select name="status" class="form-control">
                                <option value="Pending">Pending</option>
                                <option value="In Progress">In Progress</option>
                                <option value="Completed">Completed</option>
                            </select>
                        </div>
                    </div>
                    <button type="submit" class="btn"><i class="fas fa-plus"></i> Assign Task</button>
                </form>
            </div>
            <?php endif; ?>

            <!-- Export Task List Button (admin/manager only) -->
            <?php if ($is_admin || $is_manager): ?>
            <form action="export_tasks.php" method="post" target="_blank" style="margin-bottom:1.5rem;">
                <button type="submit" class="btn" style="background:#23d160; color:#fff; margin-bottom:1.2rem;">
                    <i class="fas fa-file-export"></i> Export Task List
                </button>
            </form>
            <?php endif; ?>
            <!-- Task List -->
            <div class="card">
                <div class="card-header">
                    <h2><i class="fas fa-tasks"></i> Task List</h2>
                </div>
                <div class="card-body">
                    <table class="task-table">
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Title</th>
                                <th>Description</th>
                                <?php if ($is_admin || $is_manager): ?>
                                <th>Assigned To</th>
                                <?php endif; ?>
                                <th>Assigned By</th>
                                <th>Start Date</th>
                                <th>Due Date</th>
                                <th>Status</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <?php if ($tasks->num_rows > 0): ?>
                                <?php while ($task = $tasks->fetch_assoc()): ?>
                                <tr>
                                    <td><?= $task['id'] ?></td>
                                    <td><?= htmlspecialchars($task['title']) ?></td>
                                    <td><?= htmlspecialchars($task['description']) ?></td>
                                    <?php if ($is_admin || $is_manager): ?>
                                    <td><?= htmlspecialchars($task['assigned_to']) ?></td>
                                    <?php endif; ?>
                                    <td><?= htmlspecialchars($task['assigned_by_name']) ?></td>
                                    <td><?= $task['start_date'] ?></td>
                                    <td><?= $task['due_date'] ?></td>
                                    <td>
                                        <span class="status-badge status-<?= strtolower(str_replace(' ', '', $task['status'])) ?>">
                                            <?= $task['status'] ?>
                                        </span>
                                    </td>
                                    <td>
                                        <?php if ($task['status'] !== 'Completed'): ?>
                                        <form method="POST" style="display: inline;">
                                            <input type="hidden" name="task_id" value="<?= $task['id'] ?>">
                                            <input type="hidden" name="new_status" value="Completed">
                                            <button type="submit" name="update_status" class="action-btn complete-btn">
                                                <i class="fas fa-check"></i> Complete
                                            </form>
                                        <?php endif; ?>
                                    </td>
                                </tr>
                                <?php endwhile; ?>
                            <?php else: ?>
                                <tr>
                                    <td colspan="<?= ($is_admin || $is_manager) ? 9 : 8 ?>" style="text-align: center;">
                                        No tasks found.
                                    </td>
                                </tr>
                            <?php endif; ?>
                        </tbody>
                    </table>
                </div>
            </div>
        </main>
    </div>

    <!-- Show task assignment success message if set -->
    <?php if (isset($_SESSION['task_success']) && $_SESSION['task_success']): ?>
    <div style="position:fixed; top:20px; right:20px; z-index:1000;">
        <div style="background:#23d160; color:#fff; padding:1rem 2rem; border-radius:8px; margin-bottom:1.5rem; font-size:1.1rem; font-weight:600; box-shadow:0 2px 12px #23d16044; text-align:center;">
            <i class="fas fa-check-circle" style="margin-right:8px;"></i>Task was successfully assigned!
        </div>
    </div>
    <?php unset($_SESSION['task_success']); endif; ?>
</body>
</html>