

<?php
session_start();
if (!isset($_SESSION['username'])) {
    header("Location: login.php");
    exit();
}
include 'db.php';

$username = $_SESSION['username'];

// Get user info for permissions check
$stmt = $conn->prepare("SELECT role, permissions FROM users WHERE username = ?");
$stmt->bind_param("s", $username);
$stmt->execute();
$result = $stmt->get_result();
$user = $result->fetch_assoc();

$permissions = isset($user['permissions']) ? explode(',', $user['permissions']) : [];

// Handle activation/deactivation
if (isset($_GET['action']) && in_array('update', $permissions)) {
    $userId = intval($_GET['id']);
    $action = $_GET['action'];

    if ($action === 'activate') {
        $conn->query("UPDATE users SET status = 'active', deactivation_date = NULL WHERE id = $userId");
    } elseif ($action === 'deactivate') {
        $deactivationDate = date('Y-m-d H:i:s', strtotime('+3 days'));
        $conn->query("UPDATE users SET status = 'inactive', deactivation_date = '$deactivationDate' WHERE id = $userId");
    }

    header("Location: view_user.php");
    exit();
}
$conn->query("UPDATE users SET status='inactive' WHERE deactivation_date <= NOW() AND status='active'");


// Check for accounts to delete (deactivated for more than 3 days)
$threeDaysAgo = date('Y-m-d H:i:s', strtotime('-3 days'));
$conn->query("DELETE FROM users WHERE status = 'inactive' AND deactivation_date <= '$threeDaysAgo'");

// Get all users

$users = $conn->query("SELECT * FROM users WHERE (is_deleted = 0 OR is_deleted IS NULL) ORDER BY id ASC");

$roleFilter = isset($_GET['role']) && $_GET['role'] ? $_GET['role'] : '';
if ($roleFilter) {
    $stmt = $conn->prepare("SELECT * FROM users WHERE role = ? AND (is_deleted = 0 OR is_deleted IS NULL) ORDER BY id ASC");
    $stmt->bind_param("s", $roleFilter);
    $stmt->execute();
    $users = $stmt->get_result();
} else {
    $users = $conn->query("SELECT * FROM users WHERE (is_deleted = 0 OR is_deleted IS NULL) ORDER BY id ASC");
}
$suspendError = '';
// Handle suspension scheduling
if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['user_id'], $_POST['suspend_start'], $_POST['suspend_end'])) {
    $suspend_user_id = intval($_POST['user_id']);
    $suspend_start = $_POST['suspend_start'];
    $suspend_end = $_POST['suspend_end'];
    // Check if columns exist, if not, add them
    $columns = $conn->query("SHOW COLUMNS FROM users LIKE 'suspend_at'");
    if ($columns->num_rows == 0) {
        $conn->query("ALTER TABLE users ADD COLUMN suspend_at DATETIME NULL, ADD COLUMN suspend_end DATETIME NULL");
    }
    // Update user with suspension dates
    $stmt = $conn->prepare("UPDATE users SET suspend_at = ?, suspend_end = ? WHERE id = ?");
    $stmt->bind_param("ssi", $suspend_start, $suspend_end, $suspend_user_id);
    $stmt->execute();
    // Optionally, you can add a notification or log here
    header("Location: view.php");
    exit();
}
?>



<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Employee Management | Employee Monitoring System</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root {
            --primary: #3a86ff;
            --danger: #ff3860;
            --success: #23d160;
            --warning: #ffdd57;
            --dark: #1a1a1a;
            --light: #f8f9fa;
            --border-radius: 12px;
            --shadow: 0 10px 15px -3px rgba(0, 0, 0, 0.1), 0 4px 6px -2px rgba(0, 0, 0, 0.05);
            --transition: all 0.3s cubic-bezier(0.25, 0.8, 0.25, 1);
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Inter', sans-serif;
            background-color: white;
            color: #333;
            line-height: 1.6;
        }

        .dashboard {
            display: grid;
            grid-template-columns: 280px 1fr;
            min-height: 100vh;
        }

        .main-content {
            padding: 2rem;
        }


        /* Sidebar and layout styles from dashboard.php */
        .sidebar {
            background-color: var(--dark);
            color: rgba(255, 255, 255, 0.9);
            padding: 2rem 1.5rem;
            position: sticky;
            top: 0;
            height: 100vh;
            box-shadow: var(--shadow);
            display: flex;
            flex-direction: column;
        }

        .sidebar-header {
            display: flex;
            align-items: center;
            margin-bottom: 2rem;
        }

        .sidebar-header i {
            font-size: 1.5rem;
            margin-right: 0.75rem;
            color: var(--primary);
        }

        .sidebar-header h2 {
            font-weight: 600;
            font-size: 1.25rem;
            color: white;
        }

        .user-profile {
            display: flex;
            align-items: center;
            margin-bottom: 1.5rem;
            padding-bottom: 1.5rem;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
        }

        .user-avatar {
            width: 50px;
            height: 50px;
            border-radius: 50%;
            background-color: var(--primary);
            display: flex;
            align-items: center;
            justify-content: center;
            margin-right: 1rem;
            font-weight: bold;
            font-size: 1.25rem;
            color: white;
        }

        .user-info h3 {
            font-weight: 500;
            margin-bottom: 0.25rem;
            color: white;
        }

        .user-info p {
            font-size: 0.85rem;
            color: rgba(255, 255, 255, 0.7);
        }

        .nav-menu {
            list-style: none;
            margin-bottom: 1rem;
        }

        .nav-item {
            margin-bottom: 0.5rem;
        }

        .nav-link {
            display: flex;
            align-items: center;
            padding: 0.75rem 1rem;
            color: rgba(255, 255, 255, 0.8);
            text-decoration: none;
            border-radius: var(--border-radius);
            transition: var(--transition);
        }

        .nav-link:hover,
        .nav-link.active {
            background-color: rgba(255, 255, 255, 0.1);
            color: white;
        }

        .nav-link i {
            margin-right: 0.75rem;
            width: 20px;
            text-align: center;
            color: rgba(255, 255, 255, 0.7);
        }

        .main-content {
            padding: 2rem;
        }

        .card {
            background: linear-gradient(135deg, #212529 60%, #3a86ff 100%);
            color: rgba(255, 255, 255, 0.97);
            border-radius: 16px;
            padding: 1.5rem;
            margin-bottom: 2rem;
            box-shadow: 0 8px 32px 0 #3a86ff55, 0 1.5px 8px 0 #0008;
            border: 1.5px solid #3a86ff33;
        }

        .card-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 1.5rem;
            padding-bottom: 1rem;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
        }

        .card-header h2 {
            font-weight: 700;
            font-size: 1.7rem;
            color: #fff;
            display: flex;
            align-items: center;
            letter-spacing: 1px;
            text-shadow: 0 4px 24px #3a86ff99, 0 1px 0 #222;
            position: relative;
            z-index: 1;
        }

        .card-header h2::after {
            content: '';
            display: block;
            width: 70px;
            height: 5px;
            background: linear-gradient(90deg, #3a86ff 0%, #00c6ff 100%);
            border-radius: 3px;
            margin: 16px 0 0 0;
            box-shadow: 0 2px 12px #3a86ff55;
        }

        .card-header h2 i {
            margin-right: 10px;
            color: var(--primary);
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        th,
        td {
            padding: 1rem;
            text-align: left;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
            color: rgba(255, 255, 255, 0.9);
        }

        th {
            font-weight: 500;
            color: rgba(255, 255, 255, 0.7);
            text-transform: uppercase;
            font-size: 0.75rem;
            letter-spacing: 0.5px;
        }

        tr:hover td {
            background-color: rgba(255, 255, 255, 0.05);
            color: white;
        }

        .badge {
            display: inline-block;
            padding: 0.35rem 0.75rem;
            border-radius: 50px;
            font-size: 0.75rem;
            font-weight: 500;
        }

        .badge-primary {
            background-color: rgba(58, 134, 255, 0.2);
            color: var(--primary);
        }

        .badge-success {
            background-color: rgba(35, 209, 96, 0.2);
            color: var(--success);
        }

        .badge-warning {
            background-color: rgba(255, 221, 87, 0.2);
            color: #947600;
        }

        .badge-danger {
            background-color: rgba(255, 56, 96, 0.2);
            color: var(--danger);
        }

        .badge-info {
            background-color: rgba(23, 162, 184, 0.2);
            color: #17a2b8;
        }

        .action-btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            width: 32px;
            height: 32px;
            border-radius: 50%;
            background-color: rgba(255, 255, 255, 0.1);
            color: white;
            margin-right: 0.5rem;
            transition: var(--transition);
            border: none;
            cursor: pointer;
        }

        .action-btn:hover {
            transform: translateY(-2px);
        }

        .action-btn.view {
            background-color: rgba(35, 209, 96, 0.2);
            color: var(--success);
        }

        .action-btn.edit {
            background-color: rgba(255, 221, 87, 0.2);
            color: #947600;
        }

        .action-btn.delete {
            background-color: rgba(255, 56, 96, 0.2);
            color: var(--danger);
        }

        .action-btn.activate {
            background-color: rgba(35, 209, 96, 0.2);
            color: var(--success);
        }

        .action-btn.deactivate {
            background-color: rgba(255, 56, 96, 0.2);
            color: var(--danger);
        }

        .back-link {
            display: inline-flex;
            align-items: center;
            padding: 0.75rem 1.5rem;
            border-radius: var(--border-radius);
            background-color: var(--primary);
            color: white;
            text-decoration: none;
            font-weight: 500;
            transition: var(--transition);
            margin-top: 1.5rem;
        }

        .back-link:hover {
            background-color: #2a75e6;
            transform: translateY(-2px);
        }

        .back-link i {
            margin-right: 0.5rem;
        }

        .permission-badge {
            display: inline-block;
            padding: 0.25rem 0.5rem;
            margin: 0.1rem;
            border-radius: 3px;
            font-size: 0.7rem;
            background-color: rgba(255, 255, 255, 0.1);
            color: rgba(255, 255, 255, 0.8);
        }

        .status-badge {
            display: inline-block;
            padding: 0.35rem 0.75rem;
            border-radius: 50px;
            font-size: 0.75rem;
            font-weight: 500;
            min-width: 70px;
            text-align: center;
        }

        .status-active {
            background-color: rgba(35, 209, 96, 0.2);
            color: var(--success);
        }

        .status-inactive {
            background-color: rgba(255, 56, 96, 0.2);
            color: var(--danger);
        }

        .deletion-warning {
            color: var(--warning);
            font-size: 0.8rem;
            margin-top: 0.2rem;
            display: block;
        }

        .btn {
            display: inline-flex;
            align-items: center;
            padding: 0.75rem 1.5rem;
            border-radius: var(--border-radius);
            font-weight: 500;
            text-decoration: none;
            transition: var(--transition);
            border: none;
            cursor: pointer;
            font-size: 0.9rem;
        }

        .btn i {
            margin-right: 0.5rem;
        }

        .btn-primary {
            background-color: var(--primary);
            color: white;
        }

        .btn-primary:hover {
            background-color: #2a75e6;
            transform: translateY(-2px);
        }
    </style>
</head>

<body>
    <div class="dashboard">
        <?php include 'sidebar.php'; ?>
        <main class="main-content">
            <div class="card">
                <div class="card-header">
                    <h2><i class="fas fa-users-cog"></i> Employee List</h2>
                    <?php if (in_array('create', $permissions)): ?>
                        <a href="create.php" class="btn btn-primary">
                            <i class="fas fa-plus"></i>
                            Add Employee
                        </a>
                    <?php endif; ?>
                </div>

                <form method="GET" style="margin-bottom:1rem;">
                    <label for="roleFilter" style="font-weight:500; margin-right:0.5rem;">Filter by Role:</label>
                    <select name="role" id="roleFilter" onchange="this.form.submit()"
                        style="padding:0.5rem; border-radius:6px;">
                        <option value="">All</option>
                        <option value="admin" <?= (isset($_GET['role']) && $_GET['role'] == 'admin') ? 'selected' : '' ?>>
                            Admin</option>
                        <option value="manager" <?= (isset($_GET['role']) && $_GET['role'] == 'manager') ? 'selected' : '' ?>>Manager</option>
                        <option value="employee" <?= (isset($_GET['role']) && $_GET['role'] == 'employee') ? 'selected' : '' ?>>Employee</option>
                    </select>
                </form>
                <div class="card-body">
                    <table>
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Name</th>
                                <th>Role</th>
                                <th>Status</th>
                                <th>Permissions</th>
                                <th>Created At</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <?php while ($row = $users->fetch_assoc()):
                                $status = isset($row['status']) ? $row['status'] : 'active';
                                $deactivationDate = isset($row['deactivation_date']) ? $row['deactivation_date'] : null;
                                $scheduledDeletion = ($status == 'inactive' && $deactivationDate) ? 'Scheduled for deletion on: ' . $deactivationDate : '';
                                ?>
                                <tr>
                                    <td><?= $row['id'] ?></td>
                                    <td><?= htmlspecialchars($row['username']) ?></td>
                                    <td>
                                        <span class="badge
                                        <?= $row['role'] == 'admin' ? 'badge-primary' : '' ?>
                                        <?= $row['role'] == 'manager' ? 'badge-warning' : '' ?>
                                        <?= $row['role'] == 'employee' ? 'badge-success' : '' ?>
                                    ">
                                            <?php
                                            if ($row['role'] == 'employee') {
                                                echo 'Employee';
                                            } elseif ($row['role'] == 'manager') {
                                                echo 'Manager';
                                            } elseif ($row['role'] == 'admin') {
                                                echo 'Admin';
                                            } else {
                                                echo ucfirst(htmlspecialchars($row['role']));
                                            }
                                            ?>
                                        </span>
                                    </td>
                                    <td>
                                        <span class="status-badge status-<?= $status ?>">
                                            <?= ucfirst($status) ?>
                                        </span>
                                        <?php if ($scheduledDeletion): ?>
                                            <span class="deletion-warning"><?= $scheduledDeletion ?></span>
                                        <?php endif; ?>
                                    </td>
                                    <td>
                                        <?php
                                        $perms = isset($row['permissions']) ? explode(',', $row['permissions']) : [];
                                        foreach ($perms as $perm): ?>
                                            <span class="permission-badge"><?= htmlspecialchars($perm) ?></span>
                                        <?php endforeach; ?>
                                    </td>
                                    <td><?= isset($row['created_at']) ? htmlspecialchars($row['created_at']) : 'N/A' ?></td>
                                    <td>
                                        <a href="view_user.php?id=<?= $row['id'] ?>" class="action-btn view" title="View">
                                            <i class="fas fa-eye"></i>
                                        </a>
                                        <?php if (in_array('update', $permissions)): ?>
                                            <a href="edit.php?id=<?= $row['id'] ?>" class="action-btn edit" title="Edit">
                                                <i class="fas fa-edit"></i>
                                            </a>
                                            <?php if ($status == 'active'): ?>
                                                <a href="?action=deactivate&id=<?= $row['id'] ?>" class="action-btn deactivate"
                                                    title="Deactivate"
                                                    onclick="return confirm('Deactivate this user? Account will be deleted after 3 days.')">
                                                    <i class="fas fa-user-slash"></i>
                                                </a>
                                            <?php else: ?>
                                                <a href="?action=activate&id=<?= $row['id'] ?>" class="action-btn activate"
                                                    title="Activate" onclick="return confirm('Activate this user?')">
                                                    <i class="fas fa-user-check"></i>
                                                </a>
                                            <?php endif; ?>
                                            <!-- Schedule Suspension Button -->
                                            <button type="button" class="action-btn" style="background: #ffdd57; color: #947600;" title="Schedule Suspension" onclick="openSuspensionModal(<?= $row['id'] ?>, '<?= htmlspecialchars($row['username'], ENT_QUOTES) ?>')">
                                                <i class="fas fa-calendar-times"></i>
                                            </button>
                                        <?php endif; ?>
                                        <?php if (in_array('delete', $permissions)): ?>
                                            <a href="delete.php?id=<?= $row['id'] ?>" class="action-btn delete" title="Delete"
                                                onclick="return confirm('Are you sure? This will permanently delete the user.')">
                                                <i class="fas fa-trash"></i>
                                            </a>
                                        <?php endif; ?>
                                    </td>
<!-- Suspension Modal -->
<div id="suspensionModal" class="modal" style="display:none; position:fixed; top:0; left:0; width:100vw; height:100vh; background:rgba(0,0,0,0.35); z-index:99999; align-items:center; justify-content:center;">
    <div style="background:#fff; border-radius:16px; max-width:420px; width:90vw; padding:2rem; box-shadow:0 8px 32px #ffdd5755; position:relative;">
        <button onclick="closeSuspensionModal()" style="position:absolute; top:1rem; right:1rem; background:#ff3860; color:#fff; border:none; border-radius:50%; width:36px; height:36px; font-size:1.2rem; cursor:pointer;"><i class="fas fa-times"></i></button>
        <h3 style="color:#947600; font-weight:700; margin-bottom:1.2rem;"><i class="fas fa-calendar-times"></i> Schedule Suspension</h3>
        <form id="suspensionForm" method="POST" action="view.php" style="margin-bottom:1rem;">
            <input type="hidden" name="user_id" id="suspendUserId">
            <div class="form-group">
                <label>Username:</label>
                <input type="text" id="suspendUsername" class="form-control" readonly>
            </div>
            <div class="form-group">
                <label>Suspension Start Date:</label>
                <input type="date" name="suspend_start" class="form-control" required>
            </div>
            <div class="form-group">
                <label>Suspension End Date:</label>
                <input type="date" name="suspend_end" class="form-control" required>
            </div>
            <button type="submit" class="btn btn-primary"><i class="fas fa-calendar-plus"></i> Schedule</button>
            <a href="analytics.php" target="_blank" class="btn btn-primary" style="background:#3a86ff; margin-left:1rem;"><i class="fas fa-chart-line"></i> View Analytics</a>
        </form>
    </div>
</div>
<script>
function openSuspensionModal(userId, username) {
    document.getElementById('suspendUserId').value = userId;
    document.getElementById('suspendUsername').value = username;
    document.getElementById('suspensionModal').style.display = 'flex';
}
function closeSuspensionModal() {
    document.getElementById('suspensionModal').style.display = 'none';
}
</script>
                                </tr>
                            <?php endwhile; ?>
                        </tbody>
                    </table>
                </div>
            </div>

    </div>
</body>

</html>