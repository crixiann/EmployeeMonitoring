<?php
// attendance_records.php - Admin view for all users' attendance records
include_once 'db.php';
session_start();

// Check if user is admin or manager
if (!isset($_SESSION['role'])) {
    header("Location: login.php");
    exit;
}

if (!in_array($_SESSION['role'], ['admin', 'manager'])) {
    echo '<div class="empty-state"><i class="fas fa-lock"></i><h3>Access Denied</h3></div>';
    exit;
}

$today = date('Y-m-d');

// Auto-mark absent for users who did not time in today
$usersResult = $conn->query("SELECT id FROM users");
if ($usersResult && $usersResult->num_rows > 0) {
    while ($user = $usersResult->fetch_assoc()) {
        $userId = $user['id'];
        // Check if user already has an attendance record for today
        $attendanceCheck = $conn->query("SELECT id FROM attendance WHERE user_id = $userId AND date = '$today'");
        if ($attendanceCheck && $attendanceCheck->num_rows == 0) {
            // No attendance for today, mark as absent
            $conn->query("INSERT INTO attendance (user_id, date, status) VALUES ($userId, '$today', 'Absent')");
        }
    }
}

// Handle search functionality
$search = isset($_GET['search']) ? trim($_GET['search']) : '';
$searchCondition = '';
if ($search) {
    $searchSql = $conn->real_escape_string($search);
    $searchCondition = "AND (u.first_name LIKE '%$searchSql%' 
                          OR u.last_name LIKE '%$searchSql%' 
                          OR u.department LIKE '%$searchSql%')";
}

// Fetch today's present records
$presentSql = "SELECT a.*, u.first_name, u.last_name, u.department, u.role 
               FROM attendance a 
               JOIN users u ON a.user_id = u.id 
               WHERE a.date = '$today' AND a.status = 'Present'
               $searchCondition
               ORDER BY a.time_in DESC";
$presentResult = $conn->query($presentSql);

// Fetch today's absent records
$absentSql = "SELECT a.*, u.first_name, u.last_name, u.department, u.role 
              FROM attendance a 
              JOIN users u ON a.user_id = u.id 
              WHERE a.date = '$today' AND a.status = 'Absent'
              $searchCondition
              ORDER BY u.first_name ASC";
$absentResult = $conn->query($absentSql);

// Count total employees
$totalEmployees = 0;
$countResult = $conn->query("SELECT COUNT(*) as total FROM users");
if ($countResult && $countResult->num_rows > 0) {
    $row = $countResult->fetch_assoc();
    $totalEmployees = $row['total'];
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Today's Attendance</title>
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
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: 'Inter', sans-serif;
            background-color: white;
            color: #333;
            line-height: 1.6;
        }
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
        .nav-link:hover, .nav-link.active {
            background-color: rgba(255, 255, 255, 0.1);
            color: white;
        }
        .nav-link i {
            margin-right: 0.75rem;
            width: 20px;
            text-align: center;
            color: rgba(255, 255, 255, 0.7);
        }
        .dashboard {
            display: grid;
            grid-template-columns: 280px 1fr;
            min-height: 100vh;
        }
        .main-content {
            padding: 2rem;
        }
        .card {
            background: linear-gradient(135deg, #212529 60%, #3a86ff 100%);
            color: rgba(255,255,255,0.95);
            border-radius: var(--border-radius);
            box-shadow: 0 8px 32px 0 #3a86ff55, 0 1.5px 8px 0 #0008;
            padding: 2rem;
            border: 1.5px solid #3a86ff33;
            margin-bottom: 2rem;
        }
        h2 {
            color: #fff;
            margin-bottom: 1.5rem;
            font-size: 2rem;
            text-align: left;
            letter-spacing: 1px;
            text-shadow: 0 4px 24px #3a86ff55, 0 1px 0 #222;
            position: relative;
            z-index: 1;
        }
        h2::after {
            content: '';
            display: block;
            width: 90px;
            height: 6px;
            background: linear-gradient(90deg, #3a86ff 0%, #00c6ff 100%);
            border-radius: 3px;
            margin: 18px 0 0 0;
            box-shadow: 0 2px 12px #3a86ff44;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            background: transparent;
            margin-bottom: 1.5rem;
        }
        th, td {
            padding: 1rem;
            text-align: left;
            border-bottom: 1px solid rgba(255,255,255,0.1);
            color: rgba(255,255,255,0.9);
        }
        th {
            font-weight: 500;
            color: rgba(255,255,255,0.7);
            text-transform: uppercase;
            font-size: 0.75rem;
            letter-spacing: 0.5px;
            background: rgba(58,134,255,0.2);
        }
        tr:hover td {
            background-color: rgba(255,255,255,0.05);
            color: white;
        }
        .badge {
            display: inline-block;
            padding: 0.35rem 0.75rem;
            border-radius: 50px;
            font-size: 0.75rem;
            font-weight: 500;
        }
        .badge-admin {
            background-color: rgba(58,134,255,0.2);
            color: var(--primary);
        }
        .badge-manager {
            background-color: rgba(35,209,96,0.2);
            color: var(--success);
        }
        .badge-employee {
            background-color: rgba(255,221,87,0.2);
            color: #947600;
        }
        .badge-danger {
            background-color: rgba(255,56,96,0.2);
            color: var(--danger);
        }
        .badge-success {
            background-color: rgba(35,209,96,0.2);
            color: var(--success);
        }
        .badge-warning {
            background-color: rgba(255,221,87,0.2);
            color: #947600;
        }
        .empty-state {
            text-align: center;
            padding: 3rem;
            color: rgba(255,255,255,0.6);
        }
        .empty-state i {
            font-size: 3rem;
            margin-bottom: 1rem;
            opacity: 0.5;
            color: rgba(255,255,255,0.5);
        }
        .empty-state h3 {
            font-weight: 500;
            margin-bottom: 0.5rem;
            color: white;
        }
        .back-link {
            display: inline-block;
            margin-top: 1.5rem;
            padding: 0.6rem 1.4rem;
            background: var(--primary);
            color: #fff;
            text-decoration: none;
            font-weight: 600;
            border-radius: 8px;
            box-shadow: 0 2px 8px #3a86ff22;
            transition: all 0.3s ease;
        }
        .back-link:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 12px #3a86ff33;
        }
        .back-link i {
            margin-right: 0.5rem;
        }
        .section-title {
            color: #fff;
            margin: 1.5rem 0 1rem;
            font-size: 1.5rem;
            position: relative;
            padding-bottom: 0.5rem;
        }
        .section-title::after {
            content: '';
            display: block;
            width: 60px;
            height: 4px;
            background: linear-gradient(90deg, #3a86ff 0%, #00c6ff 100%);
            border-radius: 2px;
            margin-top: 8px;
        }
        .count-badge {
            display: inline-block;
            background: rgba(255,255,255,0.1);
            color: white;
            padding: 0.25rem 0.75rem;
            border-radius: 50px;
            font-size: 0.85rem;
            margin-left: 0.5rem;
        }
        .summary-cards {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 1.5rem;
            margin-bottom: 2rem;
        }
        .summary-card {
            background: rgba(255,255,255,0.05);
            border-radius: var(--border-radius);
            padding: 1.5rem;
            text-align: center;
            border: 1px solid rgba(255,255,255,0.1);
        }
        .summary-card h3 {
            color: rgba(255,255,255,0.7);
            font-size: 1rem;
            margin-bottom: 0.5rem;
        }
        .summary-card p {
            color: white;
            font-size: 2rem;
            font-weight: 600;
            margin: 0;
        }
        .summary-card.present {
            border-bottom: 4px solid var(--success);
        }
        .summary-card.absent {
            border-bottom: 4px solid var(--danger);
        }
        .summary-card.total {
            border-bottom: 4px solid var(--primary);
        }
        .attendance-toggle {
            display: flex;
            justify-content: center;
            margin-bottom: 1.5rem;
        }
        .toggle-btn {
            padding: 0.75rem 1.5rem;
            background: rgba(255,255,255,0.1);
            color: white;
            border: none;
            cursor: pointer;
            transition: all 0.3s ease;
            font-weight: 500;
        }
        .toggle-btn:first-child {
            border-radius: 8px 0 0 8px;
        }
        .toggle-btn:last-child {
            border-radius: 0 8px 8px 0;
        }
        .toggle-btn.active {
            background: var(--primary);
            color: white;
        }
        @media (max-width: 768px) {
            .dashboard {
                grid-template-columns: 1fr;
            }
            .sidebar {
                height: auto;
                position: relative;
            }
            .summary-cards {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>
<body>
    <div class="dashboard">
        <?php include 'sidebar.php'; ?>
        <main class="main-content">
            <div class="card">
                <div onclick="window.location.href='attendance_records.php'" style="background:#fff;color:#3a86ff;padding:1rem 2rem;border-radius:8px;box-shadow:0 2px 12px #3a86ff22;display:inline-block;margin-bottom:1.5rem;font-weight:600;cursor:pointer;transition:box-shadow 0.2s;">
                    <i class="fas fa-calendar-check"></i> Today's Attendance
                </div>
                
                <div style="display:flex; align-items:center; justify-content:space-between; margin-bottom:1.5rem;">
                    <h2 style="margin-bottom:0;"><i class="fas fa-calendar-day"></i> Today's Attendance (<?= date('F j, Y') ?>)</h2>
                    <form method="GET" style="margin-bottom:0;">
                        <input type="text" name="search" placeholder="Search by name, department..." value="<?= isset($_GET['search']) ? htmlspecialchars($_GET['search']) : '' ?>" style="padding:0.5rem 1rem; border-radius:6px; border:1px solid #ccc; width:280px;">
                        <button type="submit" style="padding:0.5rem 1.2rem; border-radius:6px; background:var(--primary); color:#fff; border:none; margin-left:0.5rem;">Search</button>
                    </form>
                </div>
                
                <!-- Export Buttons -->
                <div style="display:flex; gap:1rem; margin-bottom:1.5rem;">
                    <form action="export_attendance.php?type=present" method="post" target="_blank" style="display:inline;">
                        <button type="submit" style="padding:0.6rem 1.4rem; border-radius:8px; background:#23d160; color:#fff; border:none; font-weight:600; box-shadow:0 2px 8px #23d16022; cursor:pointer;">
                            <i class="fas fa-file-export"></i> Export Present Today
                        </button>
                    </form>
                    <form action="export_attendance.php?type=absent" method="post" target="_blank" style="display:inline;">
                        <button type="submit" style="padding:0.6rem 1.4rem; border-radius:8px; background:#ff3860; color:#fff; border:none; font-weight:600; box-shadow:0 2px 8px #ff386022; cursor:pointer;">
                            <i class="fas fa-file-export"></i> Export Absent Today
                        </button>
                    </form>
                </div>
                <div class="summary-cards">
                    <div class="summary-card total">
                        <h3>Total Employees</h3>
                        <p><?= $totalEmployees ?></p>
                    </div>
                    <div class="summary-card present">
                        <h3>Present Today</h3>
                        <p><?= $presentResult ? $presentResult->num_rows : 0 ?></p>
                    </div>
                    <div class="summary-card absent">
                        <h3>Absent Today</h3>
                        <p><?= $absentResult ? $absentResult->num_rows : 0 ?></p>
                    </div>
                </div>
                
                <!-- Present Employees Section -->
                <h3 class="section-title">
                    <i class="fas fa-user-check"></i> Present Today
                    <span class="count-badge">
                        <?= $presentResult ? $presentResult->num_rows : 0 ?> employees
                    </span>
                </h3>
                <table>
                    <thead>
                        <tr>
                            <th>Name</th>
                            <th>Department</th>
                            <th>Role</th>
                            <th>Time In</th>
                            <th>Time Out</th>
                            <th>Status</th>
                        </tr>
                    </thead>
                    <tbody>
                        <?php if ($presentResult && $presentResult->num_rows > 0): ?>
                            <?php while($row = $presentResult->fetch_assoc()): ?>
                                <tr>
                                    <td><?= htmlspecialchars($row['first_name'].' '.$row['last_name']) ?></td>
                                    <td><?= htmlspecialchars($row['department']) ?></td>
                                    <td>
                                        <span class="badge badge-<?= strtolower($row['role']) ?>">
                                            <?= htmlspecialchars(ucfirst($row['role'])) ?>
                                        </span>
                                    </td>
                                    <td><?= $row['time_in'] ? htmlspecialchars(date('h:i A', strtotime($row['time_in']))) : '-' ?></td>
                                    <td><?= $row['time_out'] ? htmlspecialchars(date('h:i A', strtotime($row['time_out']))) : '-' ?></td>
                                    <td>
                                        <span class="badge badge-success">
                                            <?= htmlspecialchars($row['status']) ?>
                                        </span>
                                    </td>
                                </tr>
                            <?php endwhile; ?>
                        <?php else: ?>
                            <tr><td colspan="6" style="text-align:center; color:#888;">No present employees found for today.</td></tr>
                        <?php endif; ?>
                    </tbody>
                </table>
                
                <!-- Absent Employees Section -->
                <h3 class="section-title" style="margin-top: 2.5rem;">
                    <i class="fas fa-user-times"></i> Absent Today
                    <span class="count-badge">
                        <?= $absentResult ? $absentResult->num_rows : 0 ?> employees
                    </span>
                </h3>
                <table>
                    <thead>
                        <tr>
                            <th>Name</th>
                            <th>Department</th>
                            <th>Role</th>
                            <th>Status</th>
                        </tr>
                    </thead>
                    <tbody>
                        <?php if ($absentResult && $absentResult->num_rows > 0): ?>
                            <?php while($row = $absentResult->fetch_assoc()): ?>
                                <tr>
                                    <td><?= htmlspecialchars($row['first_name'].' '.$row['last_name']) ?></td>
                                    <td><?= htmlspecialchars($row['department']) ?></td>
                                    <td>
                                        <span class="badge badge-<?= strtolower($row['role']) ?>">
                                            <?= htmlspecialchars(ucfirst($row['role'])) ?>
                                        </span>
                                    </td>
                                    <td>
                                        <span class="badge badge-danger">
                                            <?= htmlspecialchars($row['status']) ?>
                                        </span>
                                    </td>
                                </tr>
                            <?php endwhile; ?>
                        <?php else: ?>
                            <tr><td colspan="4" style="text-align:center; color:#888;">No absent employees found for today.</td></tr>
                        <?php endif; ?>
                    </tbody>
                </table>
                
                <a href="dashboard.php" class="back-link">
                    <i class="fas fa-arrow-left"></i> Back to Dashboard
                </a>
            </div>
        </main>
    </div>
</body>
</html>