<?php
session_start();
include 'db.php';

if (!isset($_SESSION['username'])) {
    header('Location: login.php');
    exit();
}

$uid = $_SESSION['user_id'];
$role = $_SESSION['role'];


// Admin can view any task, employee only their own
$where = '';
if ($role === 'employee') {
    $where = "WHERE t.user_id = $uid";
}

$tasks = $conn->query("SELECT t.*, u.username as assigned_to_name, ab.username as assigned_by_name 
    FROM tasks t 
    LEFT JOIN users u ON t.user_id = u.id 
    LEFT JOIN users ab ON t.assigned_by = ab.id 
    $where 
    ORDER BY t.created_at DESC");
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>View Tasks</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="assets/css/dashboard.css">
</head>
<body>
<div class="main-content">
    <div class="card" style="margin-bottom:2rem;">
        <div class="card-header"><h2><i class="fas fa-clipboard-check"></i> Task List</h2></div>
        <div class="card-body" style="overflow-x:auto;">
            <table style="width:100%; font-size:0.98rem;">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>User</th>
                        <th>Title</th>
                        <th>Description</th>
                        <th>Assigned By</th>
                        <th>Start Date</th>
                        <th>Due Date</th>
                        <th>Status</th>
                        <th>Created At</th>
                    </tr>
                </thead>
                <tbody>
                    <?php if ($tasks && $tasks->num_rows > 0): foreach ($tasks as $task): ?>
                        <tr>
                            <td><?= htmlspecialchars($task['id']) ?></td>
                            <td><?= htmlspecialchars($task['assigned_to_name']) ?></td>
                            <td><?= htmlspecialchars($task['title']) ?></td>
                            <td><?= htmlspecialchars($task['description']) ?></td>
                            <td><?= htmlspecialchars($task['assigned_by_name']) ?></td>
                            <td><?= htmlspecialchars($task['start_date']) ?></td>
                            <td><?= htmlspecialchars($task['due_date']) ?></td>
                            <td><?= htmlspecialchars($task['status']) ?></td>
                            <td><?= htmlspecialchars($task['created_at']) ?></td>
                        </tr>
                    <?php endforeach; else: ?>
                        <tr><td colspan="9" style="text-align:center; color:#888;">No tasks found.</td></tr>
                    <?php endif; ?>
                </tbody>
            </table>
        </div>
    </div>
    <a href="dashboard.php" class="btn" style="margin-bottom:1.2rem; display:inline-block; background:#3a86ff; color:#fff; text-decoration:none; font-weight:600; border-radius:8px; padding:0.6rem 1.4rem; box-shadow:0 2px 8px #3a86ff22;">
        <i class="fas fa-arrow-left"></i> Back to Dashboard
    </a>
</div>
</body>
</html>
