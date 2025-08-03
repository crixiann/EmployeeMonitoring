<?php
session_start();
include 'db.php';
if (!isset($_SESSION['username']) || $_SESSION['role'] !== 'admin') {
    header('Location: login.php');
    exit();
}
$platformData = [];
$result = $conn->query("SELECT platform_name, user_count FROM platform_usage");
while ($row = $result->fetch_assoc()) {
    $platformData[] = $row;
}
?>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <title>Analytics - Platform Usage</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="assets/css/dashboard.css">
</head>

<body>
     <div class="dashboard">
        <?php include 'sidebar.php'; ?>

       
    <div class="main-content">
        <?php
        // Total users
        $total_users = $conn->query("SELECT COUNT(*) as total FROM users WHERE is_deleted = 0")->fetch_assoc()['total'];
        // Expired passwords (assuming a 'password_expired' column or event log)
        $expired_passwords = 0;
        if ($conn->query("SHOW COLUMNS FROM users LIKE 'password_expired' ")->num_rows > 0) {
            $expired_passwords = $conn->query("SELECT COUNT(*) as total FROM users WHERE password_expired = 1")->fetch_assoc()['total'];
        } else {
            // Fallback: count from event_logs
            $expired_passwords = $conn->query("SELECT COUNT(*) as total FROM event_logs WHERE event_type = 'User_password_expired'")->fetch_assoc()['total'];
        }
        // Scheduled for suspension (assuming a 'suspend_at' column in users table)
        $scheduled_suspension = 0;
        if ($conn->query("SHOW COLUMNS FROM users LIKE 'suspend_at' ")->num_rows > 0) {
            $scheduled_suspension = $conn->query("SELECT COUNT(*) as total FROM users WHERE suspend_at IS NOT NULL AND suspend_at > NOW() AND is_deleted = 0")->fetch_assoc()['total'];
        } else {
            // Fallback: count from event_logs
            $scheduled_suspension = $conn->query("SELECT COUNT(*) as total FROM event_logs WHERE event_type = 'User_account_expire'")->fetch_assoc()['total'];
        }
        // New users in last 7 days
        $new_users = $conn->query("SELECT COUNT(*) as total FROM users WHERE is_deleted = 0 AND created_at >= DATE_SUB(NOW(), INTERVAL 7 DAY)")->fetch_assoc()['total'];
        ?>
        <div style="display:flex; gap:1.5rem; flex-wrap:wrap; margin-bottom:2rem;">
            <div class="card" style="flex:1 1 220px; min-width:220px; background:linear-gradient(135deg,#3a86ff 60%,#00c6ff 100%); color:#fff;">
                <div class="card-header"><h3><i class="fas fa-users"></i> Total Users</h3></div>
                <div class="card-body" style="font-size:2rem; font-weight:700; text-align:center;"> <?= $total_users ?> </div>
            </div>
            <div class="card" style="flex:1 1 220px; min-width:220px; background:linear-gradient(135deg,#ff3860 60%,#ffb3b3 100%); color:#fff;">
                <div class="card-header"><h3><i class="fas fa-key"></i> Expired Passwords</h3></div>
                <div class="card-body" style="font-size:2rem; font-weight:700; text-align:center;"> <?= $expired_passwords ?> </div>
            </div>
            <div class="card" style="flex:1 1 220px; min-width:220px; background:linear-gradient(135deg,#ffdd57 60%,#ffe9a7 100%); color:#222;">
                <div class="card-header"><h3><i class="fas fa-user-slash"></i> Scheduled for Suspension</h3></div>
                <div class="card-body" style="font-size:2rem; font-weight:700; text-align:center;"> <?= $scheduled_suspension ?> </div>
            </div>
            <div class="card" style="flex:1 1 220px; min-width:220px; background:linear-gradient(135deg,#23d160 60%,#b2f7c1 100%); color:#fff;">
                <div class="card-header"><h3><i class="fas fa-user-plus"></i> New Users</h3></div>
                <div class="card-body" style="font-size:2rem; font-weight:700; text-align:center;"> <?= $new_users ?> </div>
            </div>
        </div>

        <div class="card" style="margin-bottom:2rem;">
            <div class="card-header">
                <h2><i class="fas fa-chart-bar"></i> Platform Usage</h2>
            </div>
            <div class="card-body" style="display: flex; flex-wrap: wrap; gap: 2rem; justify-content: center; align-items: flex-start;">
                <div style="flex:1 1 340px; min-width:340px; max-width:400px; display:flex; flex-direction:column; align-items:center;">
                    <canvas id="platformChart" width="340" height="340" style="max-width:340px; max-height:340px;"></canvas>
                </div>
                <div style="flex:1 1 340px; min-width:340px; max-width:400px; display:flex; flex-direction:column; align-items:center;">
                    <canvas id="platformPie" width="340" height="340" style="max-width:340px; max-height:340px;"></canvas>
                </div>
            </div><br><br>
          
        </div>
    </div>
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <script>
        const platformData = <?php echo json_encode($platformData); ?>;
        const labels = platformData.map(row => row.platform_name);
        const data = platformData.map(row => parseInt(row.user_count));
        const ctxBar = document.getElementById('platformChart').getContext('2d');
        new Chart(ctxBar, {
            type: 'bar',
            data: {
                labels: labels,
                datasets: [{
                    label: 'Users',
                    data: data,
                    backgroundColor: '#3a86ff',
                    radius: '10px',
                }]
            },
            options: {
                responsive: true,
                plugins: { legend: { display: false } }
            }
        });

        // Pie chart
        const ctxPie = document.getElementById('platformPie').getContext('2d');
        new Chart(ctxPie, {
            type: 'pie',
            data: {
                labels: labels,
                datasets: [{
                    label: 'Users',
                    data: data,
                    backgroundColor: [
                        '#3a86ff', '#ff3860', '#ffdd57', '#23d160', '#00c6ff', '#b2f7c1', '#ffb3b3', '#ffe9a7', '#b2f7c1', '#8884ff'
                    ],
                }]
            },
            options: {
                responsive: true,
                plugins: { legend: { display: true, position: 'bottom' } }
            }
        });
    </script>
</body>

</html>