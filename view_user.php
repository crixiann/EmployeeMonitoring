<?php
session_start();

// Check login
if (!isset($_SESSION['username'])) {
    header("Location: login.php");
    exit();
}

// Check if user has 'read' permission
if (!in_array('read', $_SESSION['permissions'] ?? [])) {
    echo "<h3 style='text-align:center; color:red;'>❌ Access denied. You do not have permission to view user details.</h3>";
    exit();
}

include 'db.php';

$id = $_GET['id'] ?? 0;

$stmt = $conn->prepare("SELECT * FROM users WHERE id = ?");
$stmt->bind_param("i", $id);
$stmt->execute();
$result = $stmt->get_result();
$user = $result->fetch_assoc();
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>View Employee | Employee Monitoring System</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary: #4361ee;
            --dark: #212529;
            --light: #f8f9fa;
            --gray: #6c757d;
            --gray-light: #e9ecef;
        }
        
        body {
            font-family: 'Inter', sans-serif;
            background-color: #f5f7fb;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            margin: 0;
            padding: 1rem;
        }
        
        .card {
            background: linear-gradient(135deg, #212529 60%, #4361ee 100%);
            color: white;
            border-radius: 16px;
            box-shadow: 0 8px 32px 0 #4361ee55, 0 1.5px 8px 0 #0008;
            padding: 2rem;
            width: 100%;
            max-width: 440px;
            animation: fadeIn 0.4s ease;
            border: 1.5px solid #4361ee33;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-10px); }
            to { opacity: 1; transform: translateY(0); }
        }
        
        .card-title {
            font-size: 1.7rem;
            font-weight: 700;
            margin-bottom: 1.5rem;
            text-align: center;
            color: #fff;
            letter-spacing: 1px;
            text-shadow: 0 4px 24px #4361ee99, 0 1px 0 #222;
            position: relative;
            z-index: 1;
        }
        .card-title::after {
            content: '';
            display: block;
            width: 70px;
            height: 5px;
            background: linear-gradient(90deg, #4361ee 0%, #00c6ff 100%);
            border-radius: 3px;
            margin: 16px auto 0 auto;
            box-shadow: 0 2px 12px #4361ee55;
        }
        
        .info-row {
            display: flex;
            margin-bottom: 1rem;
            padding-bottom: 1rem;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
        }
        
        .info-label {
            width: 120px;
            font-weight: 500;
            color: rgba(255, 255, 255, 0.7);
        }
        
        .info-value {
            flex: 1;
            font-weight: 400;
            word-break: break-word;
        }
        
        .not-found {
            text-align: center;
            color: #ff6b6b;
            margin: 1rem 0;
        }
        
        .btn-back {
            display: inline-block;
            width: 100%;
            padding: 0.75rem;
            margin-top: 1rem;
            background-color: var(--primary);
            color: white;
            text-align: center;
            text-decoration: none;
            border-radius: 8px;
            font-weight: 500;
            transition: background-color 0.2s;
        }
        
        .btn-back:hover {
            background-color: #3a56d4;
        }
        
        .permission-badge {
            display: inline-block;
            padding: 0.25rem 0.5rem;
            background-color: rgba(67, 97, 238, 0.2);
            border-radius: 4px;
            margin-right: 0.5rem;
            margin-bottom: 0.5rem;
            font-size: 0.8rem;
        }
    </style>
</head>
<body>
    <div class="card">
        <?php if ($user && !empty($user['profile_image'])): ?>
            <div style="display:flex; justify-content:center; margin-bottom:1.5rem;">
                <img src="uploads/<?= htmlspecialchars($user['profile_image']) ?>" alt="Profile Image" style="width:110px; height:110px; object-fit:cover; border-radius:50%; border:3px solid #fff; box-shadow:0 2px 12px #4361ee55; background:#eee;">
            </div>
        <?php endif; ?>
        <h2 class="card-title">Employee Details</h2>

        <?php if ($user): ?>
            <div class="info-row">
                <div class="info-label">Username</div>
                <div class="info-value"><?= htmlspecialchars($user['username']) ?></div>
            </div>

            <div class="info-row">
                <div class="info-label">First Name</div>
                <div class="info-value"><?= htmlspecialchars($user['first_name'] ?? '') ?></div>
            </div>

            <div class="info-row">
                <div class="info-label">Last Name</div>
                <div class="info-value"><?= htmlspecialchars($user['last_name'] ?? '') ?></div>
            </div>

            <div class="info-row">
                <div class="info-label">Department</div>
                <div class="info-value"><?= htmlspecialchars($user['department'] ?? '') ?></div>
            </div>

            <div class="info-row">
                <div class="info-label">Email</div>
                <div class="info-value"><?= htmlspecialchars($user['email'] ?? '') ?></div>
            </div>

            <div class="info-row">
                <div class="info-label">Contact Number</div>
                <div class="info-value"><?= htmlspecialchars($user['contact_number'] ?? '') ?></div>
            </div>

            <div class="info-row">
                <div class="info-label">Role</div>
                <div class="info-value">
                    <?php
                        if ($user['role'] === 'employee' || $user['role'] === 'staff') {
                            echo 'Employee';
                        } elseif ($user['role'] === 'manager') {
                            echo 'Manager';
                        } elseif ($user['role'] === 'admin') {
                            echo 'Admin';
                        } else {
                            echo htmlspecialchars(ucfirst($user['role']));
                        }
                    ?>
                </div>
            </div>

            <div class="info-row">
                <div class="info-label">Permissions</div>
                <div class="info-value">
                    <?php if ($user['permissions']): ?>
                        <?php foreach(explode(',', $user['permissions']) as $perm): ?>
                            <span class="permission-badge"><?= htmlspecialchars($perm) ?></span>
                        <?php endforeach; ?>
                    <?php else: ?>
                        None
                    <?php endif; ?>
                </div>
            </div>

            <div class="info-row">
                <div class="info-label">Added By</div>
                <div class="info-value"><?= htmlspecialchars($user['created_by'] ?? 'System') ?></div>
            </div>

            <div class="info-row" style="border-bottom: none;">
                <div class="info-label">Added At</div>
                <div class="info-value"><?= htmlspecialchars($user['created_at'] ?? 'N/A') ?></div>
            </div>
        <?php else: ?>
            <p class="not-found">❌ Employee not found</p>
        <?php endif; ?>

        <a href="dashboard.php" class="btn-back">Back to Dashboard</a>
    </div>
</body>
</html>