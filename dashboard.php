<?php
session_start();
date_default_timezone_set('Asia/Manila');
if (!isset($_SESSION['username'])) {
    header("Location: login.php");
    exit();
}

include 'db.php';

$username = $_SESSION['username'];

// Get user info
$stmt = $conn->prepare("SELECT id, role, permissions FROM users WHERE username = ?");
$stmt->bind_param("s", $username);
$stmt->execute();
$result = $stmt->get_result();
$current_user = $result->fetch_assoc();

$permissions = isset($current_user['permissions']) ? explode(',', $current_user['permissions']) : [];
$_SESSION['role'] = $current_user['role'];
$_SESSION['permissions'] = $permissions;
$_SESSION['user_id'] = $current_user['id'];

// Handle task completion
if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['complete_task'])) {
    $task_id = intval($_POST['task_id']);
    $user_id = $_SESSION['user_id'];
    
    // Check if user has permission to complete this task
    $check_stmt = $conn->prepare("
        SELECT t.id 
        FROM tasks t
        LEFT JOIN users u ON t.user_id = u.id
        WHERE t.id = ? AND (t.user_id = ? OR u.manager_id = ? OR ? IN (SELECT id FROM users WHERE role = 'manager'))
    ");
    $check_stmt->bind_param("iiii", $task_id, $user_id, $user_id, $user_id);
    $check_stmt->execute();
    $check_result = $check_stmt->get_result();
    
    if ($check_result->num_rows > 0) {
        // Update task status
        $stmt = $conn->prepare("UPDATE tasks SET status = 'Completed', completed_at = NOW() WHERE id = ?");
        $stmt->bind_param("i", $task_id);
        $stmt->execute();
        
        // Get task details for notification
        $task_result = $conn->query("
            SELECT t.title, u.username 
            FROM tasks t
            JOIN users u ON t.user_id = u.id
            WHERE t.id = $task_id
        ");
        $task = $task_result->fetch_assoc();
        
        // Create notification for all admins and managers
        $message = "Task '".$task['title']."' has been completed by ".$task['username'];
        $notif_stmt = $conn->prepare("INSERT INTO notifications (user_id, message, is_read, created_at) VALUES (?, ?, 0, NOW())");
        
        // Notify all admins
        $admins = $conn->query("SELECT id FROM users WHERE role = 'admin'");
        while ($admin = $admins->fetch_assoc()) {
            $notif_stmt->bind_param("is", $admin['id'], $message);
            $notif_stmt->execute();
        }
        
        // Notify all managers
        $managers = $conn->query("SELECT id FROM users WHERE role = 'manager'");
        while ($manager = $managers->fetch_assoc()) {
            $notif_stmt->bind_param("is", $manager['id'], $message);
            $notif_stmt->execute();
        }
        
        $notif_stmt->close();
    }
    
    header("Location: dashboard.php");
    exit;
}

// Attendance form handling
if (isset($_SESSION['role']) && in_array($_SESSION['role'], ['employee', 'manager']) && $_SERVER['REQUEST_METHOD'] === 'POST') {
    $user_id = $_SESSION['user_id'];
    $today = date('Y-m-d');
    
    $stmt = $conn->prepare("SELECT * FROM attendance WHERE user_id = ? AND date = ?");
    $stmt->bind_param("is", $user_id, $today);
    $stmt->execute();
    $attendance = $stmt->get_result()->fetch_assoc();
    
    if (isset($_POST['time_in']) && !$attendance) {
        $time_in = date('Y-m-d H:i:s');
        $stmt = $conn->prepare("INSERT INTO attendance (user_id, date, time_in, status) VALUES (?, ?, ?, 'Present')");
        $stmt->bind_param("iss", $user_id, $today, $time_in);
        $stmt->execute();
        header("Location: dashboard.php");
        exit;
    }
    
    if (isset($_POST['time_out']) && $attendance && !$attendance['time_out']) {
        $time_out = date('Y-m-d H:i:s');
        $stmt = $conn->prepare("UPDATE attendance SET time_out = ? WHERE id = ?");
        $stmt->bind_param("si", $time_out, $attendance['id']);
        $stmt->execute();
        header("Location: dashboard.php");
        exit;
    }
}

// Get all users
$users = $conn->query("SELECT * FROM users ORDER BY role DESC, username ASC");

// Get recent login activity
$recent_logins_query = "
    SELECT u.username, u.role, MAX(l.login_time) as last_login 
    FROM users u
    LEFT JOIN login_history l ON u.id = l.user_id 
    GROUP BY u.id
    ORDER BY last_login DESC
    LIMIT 5
";

$recent_logins = $conn->query($recent_logins_query);
if (!$recent_logins) {
    $recent_logins = $conn->query("
        SELECT username, role, last_login as last_login 
        FROM users 
        WHERE last_login IS NOT NULL
        ORDER BY last_login DESC
        LIMIT 5
    ") or die("Error getting login activity: " . $conn->error);
}

$today = date('Y-m-d');

// Dashboard statistics
$total_logs_today = 0;
$log_result = $conn->query("SELECT COUNT(*) AS total FROM login_history WHERE DATE(login_time) = '$today'");
if ($log_result && $log_row = $log_result->fetch_assoc()) {
    $total_logs_today = (int) $log_row['total'];
}

$deleted_users = 0;
$deleted_result = $conn->query("SELECT COUNT(*) AS total FROM users WHERE is_deleted = 1");
if ($deleted_result && $del_row = $deleted_result->fetch_assoc()) {
    $deleted_users = (int) $del_row['total'];
}

$total_employees = 0;
$emp_result = $conn->query("SELECT COUNT(*) AS total FROM users WHERE role IN ('employee', 'staff')");
if ($emp_result && $emp_row = $emp_result->fetch_assoc()) {
    $total_employees = (int) $emp_row['total'];
}

$total_present_today = 0;
$present_result = $conn->query("SELECT COUNT(*) AS total FROM attendance WHERE date = '$today' AND status = 'Present'");
if ($present_result && $present_row = $present_result->fetch_assoc()) {
    $total_present_today = (int) $present_row['total'];
}

$total_absent_today = 0;
$absent_result = $conn->query("SELECT COUNT(*) AS total FROM attendance WHERE date = '$today' AND status = 'Absent'");
if ($absent_result && $absent_row = $absent_result->fetch_assoc()) {
    $total_absent_today = (int) $absent_row['total'];
}

$total_leave_today = 0;
$leave_result = $conn->query("SELECT COUNT(*) AS total FROM leaves WHERE DATE(created_at) = '$today'");
if ($leave_result && $leave_row = $leave_result->fetch_assoc()) {
    $total_leave_today = (int) $leave_row['total'];
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Employee Monitoring System</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="assets/css/dashboard.css">
    <style>
        /* Task List Styles */
        .task-list {
            display: flex;
            flex-direction: column;
            gap: 1rem;
        }

        .task-item {
            background: #fff;
            border-radius: 8px;
            padding: 1.2rem;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-left: 4px solid #3a86ff;
        }

        .task-item.completed {
            border-left-color: #23d160;
            opacity: 0.8;
        }

        .task-item.overdue {
            border-left-color: #ff3860;
        }

        .task-info {
            flex: 1;
        }

        .task-info h3 {
            margin: 0 0 0.5rem 0;
            color: #333;
        }

        .task-info p {
            margin: 0 0 0.5rem 0;
            color: #666;
        }

        .task-meta {
            display: flex;
            gap: 1rem;
            font-size: 0.9rem;
            color: #888;
        }

        .status-badge {
            padding: 0.2rem 0.5rem;
            border-radius: 4px;
            font-size: 0.8rem;
            font-weight: bold;
        }

        .task-item.pending .status-badge {
            background: #ffdd57;
            color: #8a6d00;
        }

        .task-item.completed .status-badge {
            background: #23d160;
            color: white;
        }

        .task-item.overdue .status-badge {
            background: #ff3860;
            color: white;
        }

        .task-complete-form {
            margin-left: 1rem;
        }

        /* Topbar Styles */
        .topbar {
            width: 100vw;
            background: #fff;
            box-shadow: 0 2px 8px #0001;
            position: fixed;
            top: 0;
            left: 0;
            z-index: 10000;
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 0.5rem 2rem;
        }

        .topbar .welcome {
            font-size: 1rem;
            color: #333;
            font-weight: 500;
            margin-left: 2rem;
        }

        /* Notification Dropdown */
        #notifDropdown {
            display: none;
            position: absolute;
            right: 0;
            top: 2.2rem;
            background: #fff;
            box-shadow: 0 4px 16px #0002;
            border-radius: 8px;
            min-width: 280px;
            max-width: 350px;
            max-height: 350px;
            overflow-y: auto;
        }

        #notifDropdown .notif-item {
            padding: 0.8rem 1rem;
            border-bottom: 1px solid #f2f2f2;
            font-size: 0.98rem;
            color: #333;
        }

        #notifDropdown .notif-item i {
            font-size: 0.5rem;
            color: #23d160;
            margin-right: 7px;
        }

        #notifDropdown .notif-header {
            padding: 0.7rem 1rem;
            border-bottom: 1px solid #eee;
            font-weight: 600;
            color: #3a86ff;
        }

        #notifBell {
            cursor: pointer;
            position: relative;
            display: inline-block;
        }

        #notifBell .badge {
            position: absolute;
            top: -6px;
            right: -8px;
            background: #ff3860;
            color: #fff;
            border-radius: 50%;
            padding: 2px 7px;
            font-size: 0.8rem;
            font-weight: 700;
        }

        .header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 2rem;
        }

        .header h1 {
            margin: 0;
            font-size: 1.8rem;
            color: #333;
        }

        .header h2 {
            margin: 0;
            font-size: 1.2rem;
            color: #666;
        }
    </style>
    <script>
    // Notification bell dropdown logic
    document.addEventListener('DOMContentLoaded', function() {
        var bell = document.getElementById('notifBell');
        var dropdown = document.getElementById('notifDropdown');
        if (bell && dropdown) {
            bell.addEventListener('click', function(e) {
                e.stopPropagation();
                dropdown.style.display = dropdown.style.display === 'block' ? 'none' : 'block';
            });
            document.addEventListener('click', function() {
                dropdown.style.display = 'none';
            });
        }
    });
    </script>
</head>
<body>
    <div class="dashboard">
        <?php include 'sidebar.php'; ?>
        <main class="main-content">
            <div class="header" style="display:flex; align-items:center; justify-content:space-between; gap:2rem;">
                <div>
                    <?php if ($_SESSION['role'] === 'admin'): ?>
                        <h2 style="color:#23d160; margin-bottom: 0.5rem; text-shadow:0 2px 12px #23d16044;">Welcome Admin</h2>
                    <?php else: ?>
                        <h2 style="color:#3a86ff; margin-bottom: 0.5rem; text-shadow:0 2px 12px #3a86ff44;">Welcome <?= htmlspecialchars($_SESSION['username']) ?></h2>
                    <?php endif; ?>
                    <h1 style="display:inline-block;">Employee Monitoring Dashboard</h1>
                </div>
                <div style="position:relative; min-width:60px;">
                    <?php
                    $uid = $_SESSION['user_id'];
                    $notif_result = $conn->query("SELECT * FROM notifications WHERE user_id = $uid AND is_read = 0 ORDER BY created_at DESC LIMIT 10");
                    $notif_count = $notif_result ? $notif_result->num_rows : 0;
                    ?>
                    <div id="notifBell" style="cursor:pointer; position:relative; display:inline-block;">
                        <i class="fas fa-bell" style="font-size:1.5rem; color:#3a86ff;"></i>
                        <?php if ($notif_count > 0): ?>
                            <span style="position:absolute; top:-6px; right:-8px; background:#ff3860; color:#fff; border-radius:50%; padding:2px 7px; font-size:0.8rem; font-weight:700;"><?= $notif_count ?></span>
                        <?php endif; ?>
                    </div>
                    <div id="notifDropdown" style="display:none; position:absolute; right:0; top:2.2rem; background:#fff; box-shadow:0 4px 16px #0002; border-radius:8px; min-width:280px; max-width:350px; max-height:350px; overflow-y:auto;">
                        <div style="padding:0.7rem 1rem; border-bottom:1px solid #eee; font-weight:600; color:#3a86ff;">Notifications</div>
                        <?php if ($notif_count > 0): ?>
                            <ul style="list-style:none; margin:0; padding:0;">
                                <?php while ($notif = $notif_result->fetch_assoc()): ?>
                                    <li style="padding:0.8rem 1rem; border-bottom:1px solid #f2f2f2; font-size:0.98rem; color:#333;">
                                        <i class="fas fa-circle" style="font-size:0.5rem; color:#23d160; margin-right:7px;"></i>
                                        <?= htmlspecialchars($notif['message']) ?>
                                    </li>
                                <?php endwhile; ?>
                            </ul>
                        <?php else: ?>
                            <div style="padding:1rem; color:#888; text-align:center;">No new notifications.</div>
                        <?php endif; ?>
                    </div>
                </div>
            </div>

            <?php
            // Show attendance widget
            if (isset($_SESSION['role']) && (in_array($_SESSION['role'], ['employee', 'manager']))) {
                include 'attendance_widget.php';
            }
            ?>

            <?php
            // Show My Tasks section for employees and manager's team tasks
            if (in_array($_SESSION['role'], ['employee', 'manager'])) {
                $user_id = $_SESSION['user_id'];
                echo '<div class="card" style="margin-bottom: 1.5rem;">';
                // ...existing code...
                if ($_SESSION['role'] === 'manager') {
                    // Manager can see both their own tasks and their team's tasks
                    echo '<div class="card-header"><h2><i class="fas fa-tasks"></i> Team Tasks</h2></div>';
                    // Get all employees under this manager
                    $team_members = $conn->query("SELECT id, first_name, last_name FROM users WHERE manager_id = $user_id");
                    $team_ids = [$user_id]; // Include manager's own tasks
                    $team_names = [];
                    while ($member = $team_members->fetch_assoc()) {
                        $team_ids[] = $member['id'];
                    }
                    $team_ids_str = implode(',', $team_ids);
                    $tasks = $conn->query("
                        SELECT t.*, u.username, u.first_name, u.last_name 
                        FROM tasks t
                        JOIN users u ON t.user_id = u.id
                        WHERE t.user_id IN ($team_ids_str)
                        ORDER BY t.due_date ASC, t.status ASC
                    ");
                } else {
                    // Regular employee only sees their own tasks
                    echo '<div class="card-header"><h2><i class="fas fa-tasks"></i> My Tasks</h2></div>';
                    $tasks = $conn->query("SELECT * FROM tasks WHERE user_id = $user_id ORDER BY due_date ASC, status ASC");
                }
                echo '<div class="card-body">';
                if ($tasks && $tasks->num_rows > 0) {
                    echo '<div class="task-list">';
                    while ($task = $tasks->fetch_assoc()) {
                        $status_class = '';
                        if ($task['status'] == 'Completed') {
                            $status_class = 'completed';
                        } elseif (strtotime($task['due_date']) < time()) {
                            $status_class = 'overdue';
                        } else {
                            $status_class = 'pending';
                        }
                        echo '<div class="task-item '.$status_class.'">';
                        echo '<div class="task-info">';
                        // Show assignee name for managers
                        if ($_SESSION['role'] === 'manager' && $task['user_id'] != $user_id) {
                            echo '<div style="font-size:0.9rem; color:#666; margin-bottom:0.3rem;">';
                            echo 'Assigned to: '.htmlspecialchars($task['first_name'].' '.$task['last_name']);
                            echo '</div>';
                        }
                        echo '<h3>'.htmlspecialchars($task['title']).'</h3>';
                        echo '<p>'.htmlspecialchars($task['description']).'</p>';
                        echo '<div class="task-meta">';
                        echo '<span>Due: '.date('M d, Y', strtotime($task['due_date'])).'</span>';
                        echo '<span class="status-badge">'.$task['status'].'</span>';
                        echo '</div>';
                        echo '</div>';
                        // Only show complete button for own tasks or if manager has permission
                        if ($task['status'] != 'Completed' && ($task['user_id'] == $user_id || $_SESSION['role'] === 'manager')) {
                            echo '<form method="POST" class="task-complete-form">';
                            echo '<input type="hidden" name="task_id" value="'.$task['id'].'">';
                            echo '<button type="submit" name="complete_task" class="btn btn-success">';
                            echo '<i class="fas fa-check"></i> Mark Complete';
                            echo '</button>';
                            echo '</form>';
                        }
                        echo '</div>';
                    }
                    echo '</div>';
                } else {
                    echo '<p>No tasks found.</p>';
                }
                echo '</div>';
                echo '</div>';
            }
            ?>

            <?php
// Handle leave request submission
if (isset($_SESSION['role']) && in_array($_SESSION['role'], ['employee', 'manager']) && $_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['leave_type'])) {
    $uid = $_SESSION['user_id'];
    $leave_type = $conn->real_escape_string($_POST['leave_type']);
    $start_date = $conn->real_escape_string($_POST['start_date']);
    $end_date = $conn->real_escape_string($_POST['end_date']);
    $reason = $conn->real_escape_string($_POST['reason']);
    $status = 'Pending';
    $created_at = date('Y-m-d H:i:s');
    $conn->query("INSERT INTO leaves (user_id, leave_type, start_date, end_date, reason, status, created_at) VALUES ($uid, '$leave_type', '$start_date', '$end_date', '$reason', '$status', '$created_at')");
    // Notify all admins (always, with clear message and unread status)
    $user_result = $conn->query("SELECT first_name, last_name, username FROM users WHERE id = $uid");
    $user_row = $user_result ? $user_result->fetch_assoc() : null;
    $user_name = $user_row ? $user_row['first_name'] . ' ' . $user_row['last_name'] . ' (@' . $user_row['username'] . ')' : 'A user';
    $notif_message = $user_name . " submitted a leave request.";
    $admins = $conn->query("SELECT id FROM users WHERE role = 'admin'");
    if ($admins && $admins->num_rows > 0) {
        $notif_stmt = $conn->prepare("INSERT INTO notifications (user_id, message, is_read, created_at) VALUES (?, ?, 0, NOW())");
        while ($admin = $admins->fetch_assoc()) {
            $notif_stmt->bind_param("is", $admin['id'], $notif_message);
            $notif_stmt->execute();
        }
        $notif_stmt->close();
    }
    // Set session flag for successful leave request
    $_SESSION['leave_success'] = true;
    // Optionally, you can return a response or reload the page
    exit;
}

// Leave features
if (isset($_SESSION['role']) && in_array($_SESSION['role'], ['employee', 'manager'])) {
    $uid = $_SESSION['user_id'];
    // LEAVE HISTORY SECTION
    $leave_history = $conn->query("SELECT * FROM leaves WHERE user_id = $uid ORDER BY start_date DESC");
                echo '<div class="card" style="margin-bottom:2rem;">';
                echo '<div class="card-header"><h2><i class="fas fa-plane-departure"></i> My Leave History</h2></div>';
                echo '<div class="card-body">';
                if ($leave_history && $leave_history->num_rows > 0) {
                    echo '<table style="width:100%; border-collapse:collapse; background:transparent; color:#222;">';
                    echo '<thead><tr>';
                    echo '<th>Type</th><th>Start</th><th>End</th><th>Reason</th><th>Status</th>';
                    echo '</tr></thead><tbody>';
                    while ($leave = $leave_history->fetch_assoc()) {
                        echo '<tr>';
                        echo '<td>' . htmlspecialchars($leave['leave_type']) . '</td>';
                        echo '<td>' . htmlspecialchars($leave['start_date']) . '</td>';
                        echo '<td>' . htmlspecialchars($leave['end_date']) . '</td>';
                        echo '<td>' . htmlspecialchars($leave['reason']) . '</td>';
                        $status_class = strtolower($leave['status']);
                        $badge_color = $status_class === 'approved' ? '#23d160' : ($status_class === 'pending' ? '#ffdd57' : '#ff3860');
                        $text_color = $status_class === 'pending' ? '#947600' : '#fff';
                        echo '<td><span style="display:inline-block; padding:0.35rem 0.75rem; border-radius:50px; font-size:0.75rem; font-weight:500; background:'.$badge_color.'; color:'.$text_color.';">'.htmlspecialchars($leave['status']).'</span></td>';
                        echo '</tr>';
                    }
                    echo '</tbody></table>';
                } else {
                    echo '<p style="color:#888;">No leave history found.</p>';
                }
                echo '</div>';
                echo '</div>';
                // Request Leave button OUTSIDE the leave history card
                echo '<div style="margin-bottom:1.2rem; text-align:right;">';
                echo '<button class="btn btn-primary" id="requestLeaveBtn" style="font-size:1.05rem; padding:0.7rem 1.5rem; border-radius:10px; box-shadow:0 2px 8px #3a86ff22;">';
                echo '<i class="fas fa-paper-plane"></i> Request Leave';
                echo '</button>';
                echo '</div>';
            }
            ?>

            <div style="display: flex; gap: 1.5rem; flex-wrap: wrap; margin-bottom: 1.5rem;">
                <?php if ($_SESSION['role'] === 'admin'): ?>
                    <div class="card users-card-clickable" style="flex:1 1 260px; min-width:260px;">
                        <div class="card-header">
                            <h2><i class="fas fa-users-cog"></i> Employees</h2>
                        </div>
                        <div class="card-body" style="text-align:center; font-size:1.2rem; color:#fff;">
                            <i class="fas fa-users" style="font-size:3rem; margin-bottom:1rem; color:#3a86ff;"></i>
                            <div><?= $total_employees ?> employees</div>
                        </div>
                    </div>
                    <div class="card users-card-clickable" style="flex:1 1 260px; min-width:260px;">
                        <div class="card-header">
                            <h2><i class="fas fa-calendar-check"></i> Attendance</h2>
                        </div>
                        <div class="card-body" style="text-align:center; font-size:1.2rem; color:#fff;">
                            <i class="fas fa-calendar-check" style="font-size:3rem; margin-bottom:1rem; color:#23d160;"></i>
                            <div><?= $total_present_today ?> present today</div>
                        </div>
                    </div>
                    <div class="card users-card-clickable" style="flex:1 1 260px; min-width:260px;">
                        <div class="card-header">
                            <h2><i class="fas fa-plane-departure"></i> Leave Management</h2>
                        </div>
                        <div class="card-body" style="text-align:center; font-size:1.2rem; color:#fff;">
                            <i class="fas fa-plane-departure" style="font-size:3rem; margin-bottom:1rem; color:#3a86ff;"></i>
                            <div><?= $total_leave_today ?> leave requests</div>
                        </div>
                    </div>
                    <div class="card users-card-clickable" id="eventLogsCard" style="flex:1 1 260px; min-width:260px; cursor:pointer;">
                        <div class="card-header">
                            <h2><i class="fas fa-clipboard-list"></i> Event Logs</h2>
                        </div>
                        <div class="card-body" style="text-align:center; font-size:1.2rem; color:#fff;">
                            <i class="fas fa-clipboard-list" style="font-size:3rem; margin-bottom:1rem; color:#ffdd57;"></i>
                            <div>Event Logs</div>
                        </div>
                    </div>
                <?php endif; ?>
            </div>

            <?php if ($_SESSION['role'] === 'admin'): ?>
                <div class="container" style="padding: 1rem;" bg-color="#19191aff">
                    <div style="display: flex; gap: 1.5rem; flex-wrap: wrap; margin-bottom: 2rem;">
                        <div class="card users-card-clickable" style="flex: 1 1 220px;">
                            <div class="card-header">
                                <h2><i class="fas fa-sign-in-alt"></i> Logs Today</h2>
                            </div>
                            <div class="card-body" style="text-align: center; font-size: 1.3rem;">
                                <?= $total_logs_today ?> log<?= $total_logs_today == 1 ? '' : 's' ?>
                            </div>
                        </div>
                        <div class="card users-card-clickable" style="flex: 1 1 220px;">
                            <div class="card-header">
                                <h2><i class="fas fa-user-slash"></i> Deleted Users</h2>
                            </div>
                            <div class="card-body" style="text-align: center; font-size: 1.3rem;">
                                <?= $deleted_users ?>
                            </div>
                        </div>
                        <div class="card users-card-clickable" style="flex: 1 1 220px;">
                            <div class="card-header">
                                <h2><i class="fas fa-users"></i> Total Employees</h2>
                            </div>
                            <div class="card-body" style="text-align: center; font-size: 1.3rem;">
                                <?= $total_employees ?>
                            </div>
                        </div>
                        <div class="card users-card-clickable" style="flex: 1 1 220px;">
                            <div class="card-header">
                                <h2><i class="fas fa-plane"></i> Leave Today</h2>
                            </div>
                            <div class="card-body" style="text-align: center; font-size: 1.3rem;">
                                <?= $total_leave_today ?>
                            </div>
                        </div>
                    </div>
                </div>
            <?php endif; ?>

            <?php if ($_SESSION['role'] === 'admin'): ?>
                <div class="card" style="margin-bottom:2rem;">
                    <div class="card-header" style="border-bottom:none; margin-bottom:1rem;">
                        <h2><i class="fas fa-users"></i> Employees</h2>
                    </div>
                    <div class="employee-grid" style="display:grid; grid-template-columns:repeat(auto-fit, minmax(180px,1fr)); gap:1.5rem;">
                        <?php
                        $employees = $conn->query("SELECT id, first_name, last_name, username, profile_image FROM users WHERE (role='employee' OR role='staff') AND (is_deleted = 0 OR is_deleted IS NULL) ORDER BY last_name, first_name");
                        if ($employees && $employees->num_rows > 0):
                            while ($emp = $employees->fetch_assoc()):
                                ?>
                                <a href="view_user.php?id=<?= $emp['id'] ?>" class="employee-card" style="background:#fff; border-radius:14px; box-shadow:0 2px 12px #3a86ff22; padding:1.2rem 1rem; text-align:center; text-decoration:none; color:#222; display:flex; flex-direction:column; align-items:center; transition:box-shadow 0.2s, transform 0.2s; border:1px solid #f0f4fa; font-weight:500; font-size:1.1rem;">
                                    <?php if (!empty($emp['profile_image']) && file_exists('uploads/' . $emp['profile_image'])): ?>
                                        <img src="uploads/<?= htmlspecialchars($emp['profile_image']) ?>" alt="Profile Image" style="width:48px; height:48px; object-fit:cover; border-radius:50%; border:2px solid #3a86ff; margin-bottom:0.7rem; background:#eee;">
                                    <?php else: ?>
                                        <div style="background:linear-gradient(135deg,#3a86ff 60%,#00c6ff 100%); color:#fff; border-radius:50%; width:48px; height:48px; display:flex; align-items:center; justify-content:center; font-size:1.3rem; font-weight:700; margin-bottom:0.7rem;">
                                            <?= strtoupper(substr($emp['first_name'], 0, 1)) ?><?= strtoupper(substr($emp['last_name'], 0, 1)) ?>
                                        </div>
                                    <?php endif; ?>
                                    <span style="font-size:1.05rem; font-weight:600; color:#3a86ff; margin-bottom:0.2rem; cursor:pointer; text-decoration:underline;">
                                        <?= htmlspecialchars($emp['first_name'] . ' ' . $emp['last_name']) ?>
                                    </span>
                                    <span style="font-size:0.9rem; color:#888; margin-top:0.2rem;">@<?= htmlspecialchars($emp['username']) ?></span>
                                </a>
                            <?php endwhile;
                        else: ?>
                            <div style="grid-column:1/-1; text-align:center; color:#888;">No employees found.</div>
                        <?php endif; ?>
                    </div>
                </div>
            <?php endif; ?>

            <?php
            // Show leave request success message if set
            if (isset($_SESSION['leave_success']) && $_SESSION['leave_success']) {
                echo '<div style="background:#23d160; color:#fff; padding:1rem 2rem; border-radius:8px; margin-bottom:1.5rem; font-size:1.1rem; font-weight:600; box-shadow:0 2px 12px #23d16044; text-align:center;">'
                    . '<i class="fas fa-check-circle" style="margin-right:8px;"></i>Your leave request was successfully submitted!'
                    . '</div>';
                unset($_SESSION['leave_success']);
            }
            // Show task assignment success message if set
            if (isset($_SESSION['task_success']) && $_SESSION['task_success']) {
                echo '<div style="background:#23d160; color:#fff; padding:1rem 2rem; border-radius:8px; margin-bottom:1.5rem; font-size:1.1rem; font-weight:600; box-shadow:0 2px 12px #23d16044; text-align:center;">'
                    . '<i class="fas fa-check-circle" style="margin-right:8px;"></i>Task was successfully assigned!'
                    . '</div>';
                unset($_SESSION['task_success']);
            }
            ?>
        </main>
    </div>


    <!-- Leave Request Modal HTML (outside PHP) -->
    <div id="leaveModal" class="modal" style="display:none; position:fixed; top:0; left:0; width:100vw; height:100vh; background:rgba(0,0,0,0.35); z-index:9999; align-items:center; justify-content:center;">
        <div style="background:#fff; border-radius:16px; max-width:420px; width:90vw; padding:2rem; box-shadow:0 8px 32px #3a86ff55; position:relative;">
            <h3 style="color:#3a86ff; font-weight:700; margin-bottom:1.2rem;"><i class="fas fa-paper-plane"></i> Leave Request</h3>
            <form id="leaveForm" method="POST" autocomplete="off">
                <div class="form-group">
                    <label class="form-label">Leave Type</label>
                    <select name="leave_type" class="form-control" required>
                        <option value="Vacation">Vacation</option>
                        <option value="Sick">Sick</option>
                        <option value="Emergency">Emergency</option>
                    </select>
                </div>
                <div class="form-group">
                    <label class="form-label">Start Date</label>
                    <input type="date" name="start_date" class="form-control" required>
                </div>
                <div class="form-group">
                    <label class="form-label">End Date</label>
                    <input type="date" name="end_date" class="form-control" required>
                </div>
                <div class="form-group">
                    <label class="form-label">Reason</label>
                    <textarea name="reason" class="form-control" required></textarea>
                </div>
                <button type="submit" class="btn"><i class="fas fa-paper-plane"></i> Apply Leave</button>
                <button type="button" class="btn" id="closeModalBtn" style="background:#ff3860; margin-left:1rem;"><i class="fas fa-times"></i> Cancel</button>
            </form>
        </div>
    </div>

<script>
document.addEventListener('DOMContentLoaded', function() {
    var requestBtn = document.getElementById('requestLeaveBtn');
    var leaveModal = document.getElementById('leaveModal');
    var closeModalBtn = document.getElementById('closeModalBtn');
    if (requestBtn && leaveModal) {
        requestBtn.addEventListener('click', function(e) {
            e.preventDefault();
            leaveModal.style.display = 'flex';
        });
    }
    if (closeModalBtn && leaveModal) {
        closeModalBtn.addEventListener('click', function() {
            leaveModal.style.display = 'none';
        });
    }
    // Handle leave form submit
    var leaveForm = document.getElementById('leaveForm');
    if (leaveForm) {
        leaveForm.addEventListener('submit', function(e) {
            e.preventDefault();
            var formData = new FormData(leaveForm);
            var xhr = new XMLHttpRequest();
            xhr.open('POST', '', true);
            xhr.onload = function() {
                if (xhr.status === 200) {
                    // Reload the page so the new leave appears in the table
                    window.location.reload();
                }
            };
            xhr.send(formData);
        });
    }
});
</script>
<script src="assets/js/dashboard.js"></script>
</body>
</html>