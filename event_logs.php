<?php
session_start();
include 'db.php';
require_once 'log_event.php';

if (!isset($_SESSION['role']) || $_SESSION['role'] !== 'admin') {
    echo '<div class="empty-state"><i class="fas fa-lock"></i><h3>Access Denied</h3></div>';
    exit;
}

// Event types for filter
$event_types = [
    'Admin_login_attempt',
    'User_login_attempt',
    'Admin_password_change',
    'User_password_change',
    'User_password_expired',
    'User_account_expire'
];

// Filter logic for multiple event types (robust)
$selected_types = isset($_GET['event_types']) ? $_GET['event_types'] : [];
if (!is_array($selected_types)) {
    $selected_types = [$selected_types];
}
// If 'all' is checked or nothing is selected, show all
$show_all = (empty($selected_types) || in_array('all', $selected_types));
$filtered_types = array_intersect($selected_types, $event_types);
$where = '';
if (!$show_all && count($filtered_types) > 0) {
    $escaped_types = array_map(function($type) use ($conn) {
        return "'" . $conn->real_escape_string($type) . "'";
    }, $filtered_types);
    $where = "WHERE event_type IN (" . implode(',', $escaped_types) . ")";
}
$sql = "SELECT * FROM event_logs $where ORDER BY timestamp DESC";
$result = $conn->query($sql);
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Event Logs</title>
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
            --shadow: 0 10px 15px -3px rgba(0,0,0,0.1), 0 4px 6px -2px rgba(0,0,0,0.05);
            --transition: all 0.3s cubic-bezier(0.25,0.8,0.25,1);
        }
        
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Inter', sans-serif; background-color: white; color: #333; line-height: 1.6; }
        .dashboard { display: flex; min-height: 100vh; }
        .main-content { flex: 1; padding: 2rem; max-width: calc(100% - 250px); }
        .content-wrapper { max-width: 1100px; margin: 0 auto; background: #fff; border-radius: var(--border-radius); box-shadow: var(--shadow); padding: 2rem; }
        h2 { color: var(--primary); margin-bottom: 1.5rem; font-weight: 700; }
        .filter-form { margin-bottom: 1.5rem; }
        .form-label { font-weight: 500; margin-right: 0.5rem; }
        .form-control { padding: 0.5rem; border-radius: 6px; border: 1px solid #ccc; }
        .btn { background: var(--primary); color: #fff; border: none; padding: 0.5rem 1.2rem; border-radius: var(--border-radius); font-weight: 500; cursor: pointer; transition: var(--transition); display: inline-flex; align-items: center; }
        .btn:hover { background: #2a75e6; transform: translateY(-2px); }
        .card { background: linear-gradient(135deg, #212529 60%, #3a86ff 100%); color: rgba(255,255,255,0.95); border-radius: var(--border-radius); padding: 1.5rem; margin-bottom: 1.5rem; box-shadow: 0 8px 32px 0 #3a86ff55, 0 1.5px 8px 0 #0008; border: 1.5px solid #3a86ff33; }
        .card-header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 1.5rem; padding-bottom: 1rem; border-bottom: 1px solid rgba(255,255,255,0.1); }
        .card-header h2 { font-weight: 600; font-size: 1.25rem; color: white; }
        .card-body { overflow-x: auto; }
        table { width: 100%; border-collapse: collapse; }
        th, td { padding: 1rem; text-align: left; border-bottom: 1px solid rgba(255,255,255,0.1); color: rgba(255,255,255,0.9); }
        th { font-weight: 500; color: rgba(255,255,255,0.7); text-transform: uppercase; font-size: 0.75rem; letter-spacing: 0.5px; }
        tr:hover td { background-color: rgba(255,255,255,0.05); color: white; }
        .empty-state { text-align: center; color: #888; padding: 2rem; }
    </style>
</head>
<body>
    <div class="dashboard">
        <?php include 'sidebar.php'; ?>

        <div class="main-content">
            <div class="content-wrapper">
                <h2><i class="fas fa-clipboard-list"></i> Event Logs</h2>
               
                <form class="filter-form" method="GET" id="eventTypeForm" style="position:relative; max-width:350px;">
                    <label class="form-label">Filter by Event Type:</label>
                    <div style="position:relative;">
                        <div id="dropdownBtn" style="width:100%; background:#fff; border:1px solid #ccc; border-radius:6px; padding:0.5rem; cursor:pointer; display:flex; align-items:center; justify-content:space-between;">
                            <span id="dropdownLabel">All</span>
                            <i class="fas fa-chevron-down"></i>
                        </div>
                        <div id="eventTypeDropdown" style="display:none; position:absolute; top:110%; left:0; width:100%; background:#fff; border:1px solid #ccc; border-radius:6px; box-shadow:0 2px 12px #3a86ff22; z-index:10; max-height:220px; overflow-y:auto;">
                            <label style="display:block; padding:0.5rem 1rem; cursor:pointer;">
                                <input type="checkbox" name="event_types[]" value="all" id="allCheckbox" <?= $show_all ? 'checked' : '' ?>> All
                            </label>
                            <?php foreach ($event_types as $type): ?>
                                <label style="display:block; padding:0.5rem 1rem; cursor:pointer;">
                                    <input type="checkbox" name="event_types[]" value="<?= $type ?>" class="eventTypeBox" <?= (in_array($type, $filtered_types)) ? 'checked' : '' ?>> <?= $type ?>
                                </label>
                            <?php endforeach; ?>
                        </div>
                    </div>
                    <noscript><button type="submit" class="btn">Filter</button></noscript>
                </form>
                <script>
                // Dropdown toggle and close on outside click
                document.getElementById('dropdownBtn').addEventListener('click', function(e) {
                    e.preventDefault();
                    e.stopPropagation();
                    var dropdown = document.getElementById('eventTypeDropdown');
                    dropdown.style.display = dropdown.style.display === 'block' ? 'none' : 'block';
                });
                document.getElementById('eventTypeDropdown').addEventListener('click', function(e) {
                    e.stopPropagation();
                });
                document.addEventListener('click', function(e) {
                    var dropdown = document.getElementById('eventTypeDropdown');
                    dropdown.style.display = 'none';
                });
                // Select all logic and robust filter UI
                function updateDropdownLabel() {
                    var checked = Array.from(document.querySelectorAll('#eventTypeDropdown input[type=checkbox]:not(#allCheckbox)')).filter(cb => cb.checked);
                    var label = document.getElementById('dropdownLabel');
                    if (checked.length === 0) label.textContent = 'All';
                    else if (checked.length === 1) label.textContent = checked[0].value;
                    else label.textContent = checked.length + ' selected';
                }
                function handleCheckboxChange(e) {
                    var allBox = document.getElementById('allCheckbox');
                    var boxes = document.querySelectorAll('.eventTypeBox');
                    if (e.target === allBox) {
                        if (allBox.checked) {
                            boxes.forEach(function(box) { box.checked = false; });
                        }
                    } else {
                        if (e.target.checked) {
                            allBox.checked = false;
                        }
                        // If none checked, check 'All'
                        var anyChecked = Array.from(boxes).some(function(box) { return box.checked; });
                        if (!anyChecked) allBox.checked = true;
                    }
                    updateDropdownLabel();
                    setTimeout(function() {
                        document.getElementById('eventTypeForm').submit();
                    }, 100);
                }
                document.getElementById('allCheckbox').addEventListener('change', handleCheckboxChange);
                document.querySelectorAll('.eventTypeBox').forEach(function(cb) {
                    cb.addEventListener('change', handleCheckboxChange);
                });
                updateDropdownLabel();
                </script>
                <div class="card">
                <table>
                    <thead>
                        <tr>
                            <th>Timestamp</th>
                            <th>Event Type</th>
                            <th>Initiated By</th>
                            <th>GeoIp</th>
                        </tr>
                    </thead>
                    <tbody>
                        <?php if ($result && $result->num_rows > 0): ?>
                            <?php while($row = $result->fetch_assoc()): ?>
                                <tr>
                                    <td><?= htmlspecialchars($row['timestamp']) ?></td>
                                    <td><?= htmlspecialchars($row['event_type']) ?></td>
                                    <td><?= htmlspecialchars($row['initiated_by']) ?></td>
                                    <td><?= htmlspecialchars($row['geoip']) ?></td>
                                </tr>
                            <?php endwhile; ?>
                        <?php else: ?>
                            <tr><td colspan="4" class="empty-state">No event logs found.</td></tr>
                        <?php endif; ?>
                    </tbody>
                </table>
                </div>
                <a href="dashboard.php" class="btn" style="margin-bottom:1.2rem; display:inline-block; background:#3a86ff; color:#fff; text-decoration:none; font-weight:600; border-radius:8px; padding:0.6rem 1.4rem; box-shadow:0 2px 8px #3a86ff22;">
                    <i class="fas fa-arrow-left"></i> Back to Dashboard
                </a>
            </div>
        </div>
    </div>
</body>
</html>