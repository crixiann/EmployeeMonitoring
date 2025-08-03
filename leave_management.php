<?php
session_start();
include 'db.php';

if (!isset($_SESSION['username'])) {
    header("Location: login.php");
    exit();
}

// Handle leave approval or rejection by admin BEFORE any output
if ($_SERVER['REQUEST_METHOD'] === 'POST' && $_SESSION['role'] === 'admin') {
    if (isset($_POST['approve_leave_id'])) {
        $leave_id = intval($_POST['approve_leave_id']);
        // Update leave status
        $conn->query("UPDATE leaves SET status = 'Approved' WHERE id = $leave_id");
        // Get user id for notification
        $leave_row = $conn->query("SELECT user_id FROM leaves WHERE id = $leave_id")->fetch_assoc();
        $user_id = $leave_row['user_id'];
        // Insert notification
        $conn->query("INSERT INTO notifications (user_id, message, is_read) VALUES ($user_id, 'Your leave application has been approved!', 0)");
        // Redirect to avoid resubmission
        header("Location: leave_management.php");
        exit();
    } elseif (isset($_POST['reject_leave_id'])) {
        $leave_id = intval($_POST['reject_leave_id']);
        // Update leave status
        $conn->query("UPDATE leaves SET status = 'Rejected' WHERE id = $leave_id");
        // Get user id for notification
        $leave_row = $conn->query("SELECT user_id FROM leaves WHERE id = $leave_id")->fetch_assoc();
        $user_id = $leave_row['user_id'];
        // Insert notification
        $conn->query("INSERT INTO notifications (user_id, message, is_read) VALUES ($user_id, 'Your leave application has been rejected.', 0)");
        // Redirect to avoid resubmission
        header("Location: leave_management.php");
        exit();
    }
}

// Handle leave application (for demonstration, only basic form and list)
// Only employees and managers can apply for leave
$can_apply_leave = in_array($_SESSION['role'], ['employee', 'manager']);
$leaveSuccess = false;
if ($can_apply_leave && $_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['leave_type'], $_POST['start_date'], $_POST['end_date'])) {
    $user_id = $_SESSION['user_id'];
    $leave_type = $_POST['leave_type'];
    $start_date = $_POST['start_date'];
    $end_date = $_POST['end_date'];
    $reason = $_POST['reason'];
    $status = 'Pending';
    $stmt = $conn->prepare("INSERT INTO leaves (user_id, leave_type, start_date, end_date, reason, status) VALUES (?, ?, ?, ?, ?, ?)");
    $stmt->bind_param("isssss", $user_id, $leave_type, $start_date, $end_date, $reason, $status);
    $stmt->execute();
    // Notify all admins about the new leave request
    $admins = $conn->query("SELECT id FROM users WHERE role = 'admin'");
    $notif_message = 'A new leave request has been submitted.';
    $notif_stmt = $conn->prepare("INSERT INTO notifications (user_id, message, is_read) VALUES (?, ?, 0)");
    while ($admin = $admins->fetch_assoc()) {
        $notif_stmt->bind_param("is", $admin['id'], $notif_message);
        $notif_stmt->execute();
    }
    $notif_stmt->close();
    // Set flag for modal
    $leaveSuccess = true;
    // Set session flag for dashboard success message
    $_SESSION['leave_success'] = true;
    // Redirect to dashboard
    header("Location: dashboard.php");
    exit();
}

// Fetch leaves for current user (admin sees all)
if ($_SESSION['role'] === 'admin') {
    $leaves = $conn->query("SELECT l.*, u.username FROM leaves l JOIN users u ON l.user_id = u.id ORDER BY l.start_date DESC");
} else {
    $uid = $_SESSION['user_id'];
    $leaves = $conn->query("SELECT l.*, u.username FROM leaves l JOIN users u ON l.user_id = u.id WHERE l.user_id = $uid ORDER BY l.start_date DESC");
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Leave Management</title>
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
body {
    font-family: 'Inter', sans-serif;
    background-color: white;
    color: #333;
    line-height: 1.6;
}

h2 {
    color: var(--primary);
    margin-bottom: 1.5rem;
    font-weight: 700;
}

/* Form Styles */
form {
    margin-bottom: 2rem;
}

.form-group {
    margin-bottom: 1rem;
}

.form-label {
    display: block;
    margin-bottom: 0.5rem;
    font-weight: 500;
}

.form-control {
    width: 100%;
    padding: 0.5rem;
    border-radius: 6px;
    border: 1px solid #ccc;
}

/* Button Styles */
.btn {
    background: var(--primary);
    color: #fff;
    border: none;
    padding: 0.75rem 1.5rem;
    border-radius: var(--border-radius);
    font-weight: 500;
    cursor: pointer;
    transition: var(--transition);
    display: inline-flex;
    align-items: center;
}

.btn:hover {
    background: #2a75e6;
    transform: translateY(-2px);
}

/* Table Styles */
table {
    width: 100%;
    border-collapse: collapse;
    margin-top: 1.5rem;
    background: linear-gradient(135deg, #212529 60%, #3a86ff 100%);
    color: rgba(255, 255, 255, 0.95);
    border-radius: var(--border-radius);
    box-shadow: 0 8px 32px 0 #3a86ff55, 0 1.5px 8px 0 #0008;
    border: 1.5px solid #3a86ff33;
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

/* Badge Styles */
.badge {
    display: inline-block;
    padding: 0.35rem 0.75rem;
    border-radius: 50px;
    font-size: 0.75rem;
    font-weight: 500;
}

.badge-pending {
    background: var(--warning);
    color: #947600;
}

.badge-approved {
    background: var(--success);
    color: #fff;
}

.badge-rejected {
    background: var(--danger);
    color: #fff;
}

/* Action Button Styles */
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

/* Modal Styles */
.modal {
    display: flex;
    position: fixed;
    top: 0;
    left: 0;
    width: 100vw;
    height: 100vh;
    background: rgba(0, 0, 0, 0.35);
    z-index: 9999;
    align-items: center;
    justify-content: center;
}

.modal-content {
    background: #fff;
    border-radius: 16px;
    max-width: 420px;
    width: 90vw;
    padding: 2rem;
    box-shadow: 0 8px 32px #3a86ff55;
    position: relative;
}

.modal-header {
    color: #3a86ff;
    font-weight: 700;
    margin-bottom: 1.2rem;
}

.close-modal {
    position: absolute;
    top: 1rem;
    right: 1rem;
    background: none;
    border: none;
    font-size: 1.2rem;
    cursor: pointer;
}

.dashboard {
    display: flex;
    min-height: 100vh;
}

.main-content {
    flex: 1;
    padding: 2rem;
    overflow-y: auto;
}
    </style>
</head>
<body>
<div class="dashboard">
    <?php include 'sidebar.php'; ?>

    <div class="main-content">
        <?php if ($can_apply_leave): ?>
       
        <div id="leaveModal" class="modal" style="display:none; position:fixed; top:0; left:0; width:100vw; height:100vh; background:rgba(0,0,0,0.35); z-index:9999; align-items:center; justify-content:center;">
            <div style="background:#fff; border-radius:16px; max-width:420px; width:90vw; padding:2rem; box-shadow:0 8px 32px #3a86ff55; position:relative;">
                <h3 style="color:#3a86ff; font-weight:700; margin-bottom:1.2rem;"><i class="fas fa-paper-plane"></i> Leave Records</h3>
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
        <?php endif; ?>
          
        
        <?php if ($_SESSION['role'] === 'admin'): ?>
            <form action="export_leaves.php" method="post" target="_blank" style="margin-bottom:1.5rem;">
                <button type="submit" class="btn" style="background:#23d160; color:#fff; margin-bottom:1.2rem;">
                    <i class="fas fa-file-export"></i> Export Leave Records
                </button>
            </form>
            <div class="container" style="max-width:1000px; margin:2rem auto; background:linear-gradient(135deg, #212529 60%, #3a86ff 100%); color:rgba(255,255,255,0.95); border-radius:12px; box-shadow:0 8px 32px 0 #3a86ff55, 0 1.5px 8px 0 #0008; padding:2rem; border:1.5px solid #3a86ff33;">
                <h2 style="color:#fff; margin-bottom:1.5rem; font-size:2rem; text-align:left; letter-spacing:1px; text-shadow:0 4px 24px #3a86ff55, 0 1px 0 #222; position:relative; z-index:1;">Leave Records</h2>
                <table style="width:100%; border-collapse:collapse; background:transparent;">
                    <thead>
                        <tr>
                            <th style="font-weight:500; color:rgba(255,255,255,0.7); text-transform:uppercase; font-size:0.75rem; letter-spacing:0.5px; background:rgba(58,134,255,0.2);">User</th>
                            <th style="font-weight:500; color:rgba(255,255,255,0.7); text-transform:uppercase; font-size:0.75rem; letter-spacing:0.5px; background:rgba(58,134,255,0.2);">Type</th>
                            <th style="font-weight:500; color:rgba(255,255,255,0.7); text-transform:uppercase; font-size:0.75rem; letter-spacing:0.5px; background:rgba(58,134,255,0.2);">Start</th>
                            <th style="font-weight:500; color:rgba(255,255,255,0.7); text-transform:uppercase; font-size:0.75rem; letter-spacing:0.5px; background:rgba(58,134,255,0.2);">End</th>
                            <th style="font-weight:500; color:rgba(255,255,255,0.7); text-transform:uppercase; font-size:0.75rem; letter-spacing:0.5px; background:rgba(58,134,255,0.2);">Reason</th>
                            <th style="font-weight:500; color:rgba(255,255,255,0.7); text-transform:uppercase; font-size:0.75rem; letter-spacing:0.5px; background:rgba(58,134,255,0.2);">Status</th>
                            <th style="font-weight:500; color:rgba(255,255,255,0.7); text-transform:uppercase; font-size:0.75rem; letter-spacing:0.5px; background:rgba(58,134,255,0.2);">Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <?php if ($leaves && $leaves->num_rows > 0): ?>
                            <?php while($leave = $leaves->fetch_assoc()): ?>
                                <tr>
                                    <td><?= htmlspecialchars($leave['username']) ?></td>
                                    <td><?= htmlspecialchars($leave['leave_type']) ?></td>
                                    <td><?= htmlspecialchars($leave['start_date']) ?></td>
                                    <td><?= htmlspecialchars($leave['end_date']) ?></td>
                                    <td><?= htmlspecialchars($leave['reason']) ?></td>
                                    <td>
                                        <span class="badge badge-<?= strtolower($leave['status']) ?>">
                                            <?= htmlspecialchars($leave['status']) ?>
                                        </span>
                                    </td>
                                    <td>
                                        <?php if ($leave['status'] === 'Pending'): ?>
                                            <form method="POST" style="display:inline;">
                                                <input type="hidden" name="approve_leave_id" value="<?= $leave['id'] ?>">
                                                <button type="submit" class="action-btn" style="background:var(--success); color:#fff;" title="Approve"><i class="fas fa-check"></i></button>
                                            </form>
                                            <form method="POST" style="display:inline; margin-left:2px;">
                                                <input type="hidden" name="reject_leave_id" value="<?= $leave['id'] ?>">
                                                <button type="submit" class="action-btn" style="background:var(--danger); color:#fff;" title="Reject"><i class="fas fa-times"></i></button>
                                            </form>
                                        <?php endif; ?>
                                    </td>
                                </tr>
                            <?php endwhile; ?>
                        <?php else: ?>
                            <tr><td colspan="7" style="text-align:center; color:#888;">No leave applications found.</td></tr>
                        <?php endif; ?>
                    </tbody>
                </table><br>
                <a href="dashboard.php" class="btn" style="margin-bottom:1.2rem; display:inline-block; background:#3a86ff; color:#fff; text-decoration:none; font-weight:600; border-radius:8px; padding:0.6rem 1.4rem; box-shadow:0 2px 8px #3a86ff22;">
                <i class="fas fa-arrow-left"></i> Back to Dashboard
            </a>
            </div>
        <?php endif; ?>
        
    </div>
</div>
<script>
    document.getElementById('showLeaveForm')?.addEventListener('click', function(e) {
        e.preventDefault();
        document.getElementById('leaveModal').style.display = 'flex';
    });
    document.getElementById('closeModalBtn')?.addEventListener('click', function() {
        document.getElementById('leaveModal').style.display = 'none';
    });

    // AJAX submit for leave form
    document.getElementById('leaveForm')?.addEventListener('submit', function(e) {
        e.preventDefault();
        var form = this;
        var formData = new FormData(form);
        var xhr = new XMLHttpRequest();
        xhr.open('POST', '', true);
        xhr.onload = function() {
            if (xhr.status === 200) {
                // Hide modal, show success modal
                document.getElementById('leaveModal').style.display = 'none';
                document.getElementById('successModal').style.display = 'flex';
            }
        };
        xhr.send(formData);
    });

    // Success modal close
    document.getElementById('closeSuccessBtn')?.addEventListener('click', function() {
        document.getElementById('successModal').style.display = 'none';
        // Optionally reload the page or update the leave table here
        // location.reload();
    });
</script>
<div id="successModal" class="modal" style="display:none; position:fixed; top:0; left:0; width:100vw; height:100vh; background:rgba(0,0,0,0.35); z-index:9999; align-items:center; justify-content:center;">
    <div style="background:#fff; border-radius:16px; max-width:420px; width:90vw; padding:2rem; box-shadow:0 8px 32px #23d16055; position:relative; text-align:center;">
        <h3 style="color:#23d160; font-weight:700; margin-bottom:1.2rem;"><i class="fas fa-check-circle"></i> Leave Application Submitted!</h3>
        <p style="color:#222; font-size:1.1rem; margin-bottom:2rem;">Your leave application has been accepted.</p>
        <button type="button" class="btn" id="closeSuccessBtn" style="background:#3a86ff; color:#fff;"><i class="fas fa-arrow-left"></i> Back</button>
    </div>
</div>
</body>
</html>