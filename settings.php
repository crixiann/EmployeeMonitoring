<?php
session_start();
if (!isset($_SESSION['username'])) {
    header('Location: login.php');
    exit();
}
include 'db.php';

// Only allow admin
if (!isset($_SESSION['role']) || $_SESSION['role'] !== 'admin') {
    echo '<!DOCTYPE html><html lang="en"><head><meta charset="UTF-8"><title>Access Denied</title><link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css"><style>body{font-family:Inter,sans-serif;background:#f5f7fb;display:flex;align-items:center;justify-content:center;height:100vh;margin:0;} .denied{background:#fff3f3;padding:2rem 3rem;border-radius:12px;box-shadow:0 8px 32px #23294622;text-align:center;} .denied i{color:#ff3860;font-size:2rem;margin-bottom:1rem;} .denied h2{color:#ff3860;margin-bottom:0.5rem;} </style></head><body><div class="denied"><i class="fas fa-ban"></i><h2>Access Denied</h2><p>Only administrators can access this page.</p></div></body></html>';
    exit();
}

// Ensure settings table exists
$conn->query("CREATE TABLE IF NOT EXISTS settings (id INT PRIMARY KEY AUTO_INCREMENT, two_factor_enabled TINYINT(1) DEFAULT 0)");

// Get current 2FA setting
$settings = $conn->query("SELECT * FROM settings LIMIT 1");
if ($settings && $settings->num_rows > 0) {
    $row = $settings->fetch_assoc();
    $two_factor_enabled = (bool)$row['two_factor_enabled'];
    $settings_id = $row['id'];
} else {
    $conn->query("INSERT INTO settings (two_factor_enabled) VALUES (0)");
    $two_factor_enabled = false;
    $settings_id = $conn->insert_id;
}

// Handle toggle
if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['toggle_2fa'])) {
    $new_value = ($_POST['toggle_2fa'] == '1') ? 1 : 0;
    $conn->query("UPDATE settings SET two_factor_enabled = $new_value WHERE id = $settings_id");
    $two_factor_enabled = (bool)$new_value;
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Settings | Employee Monitoring System</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="assets/css/dashboard.css">
    <style>
        .main-content { 
            flex: 1; 
            padding: 2rem;
            width: calc(100% - 250px);
        }
        .container { 
            max-width: 480px; 
            margin: 0 auto; 
            background: #fff; 
            border-radius: 12px; 
            box-shadow: 0 8px 32px #23294622; 
            padding: 2rem; 
        }
        h2 { 
            color: #4361ee; 
            text-align: center; 
            margin-bottom: 2rem; 
        }
        .setting-row { 
            display: flex; 
            align-items: center; 
            justify-content: space-between; 
            margin-bottom: 2rem; 
        }
        .setting-label { 
            font-size: 1.1rem; 
            font-weight: 500; 
            color: #222; 
        }
        .toggle-switch { 
            position: relative; 
            width: 54px; 
            height: 30px; 
            display: inline-block; 
            vertical-align: middle; 
            background: #eee; 
            border-radius: 34px; 
            border: 1px solid #ccc; 
        }
        .toggle-switch input { 
            opacity: 0; 
            width: 0; 
            height: 0; 
        }
        .slider { 
            position: absolute; 
            cursor: pointer; 
            top: 0; 
            left: 0; 
            right: 0; 
            bottom: 0; 
            background: #ccc; 
            border-radius: 34px; 
            transition: .4s; 
            height: 30px; 
        }
        .slider:before { 
            position: absolute; 
            content: ""; 
            height: 22px; 
            width: 22px; 
            left: 4px; 
            bottom: 4px; 
            background: white; 
            border-radius: 50%; 
            transition: .4s; 
        }
        input:checked + .slider { 
            background: #4361ee; 
        }
        input:checked + .slider:before { 
            transform: translateX(22px); 
        }
        .slider:after { 
            content: attr(data-label); 
            position: absolute; 
            right: 10px; 
            top: 50%; 
            transform: translateY(-50%); 
            color: #fff; 
            font-size: 0.8rem; 
        }
        .toggle-label-fallback { 
            margin-left: 12px; 
            font-size: 1rem; 
            color: #4361ee; 
            font-weight: 500; 
            vertical-align: middle; 
        }
        .save-msg { 
            color: #23d160; 
            text-align: center; 
            margin-bottom: 1rem; 
            font-weight: 500; 
        }
    </style>
    </head>
<body>
    <div class="dashboard">
        <?php include 'sidebar.php'; ?>
        <main class="main-content">
            <div class="container">
                <h2><i class="fas fa-cog"></i> Settings</h2>
                <?php if ($_SERVER['REQUEST_METHOD'] === 'POST'): ?>
                    <div class="save-msg">Settings updated!</div>
                <?php endif; ?>
                <form method="POST">
                    <div class="setting-row">
                        <span class="setting-label"><i class="fas fa-shield-alt"></i> Two-Factor Authentication</span>
                        <label class="toggle-switch">
                            <input type="hidden" name="toggle_2fa" value="0">
                            <input type="checkbox" name="toggle_2fa" value="1" onchange="this.form.submit()" <?= $two_factor_enabled ? 'checked' : '' ?>>
                            <span class="slider" data-label="<?= $two_factor_enabled ? 'On' : 'Off' ?>"></span>
                        </label>
                        <span class="toggle-label-fallback"><?= $two_factor_enabled ? 'On' : 'Off' ?></span>
                    </div>
                </form>
            </div>
        </main>
    </div>
</body>
</html>