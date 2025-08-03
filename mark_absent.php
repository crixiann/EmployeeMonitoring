<?php
// This script marks all employees and managers as absent if they have no attendance record for today
include_once 'db.php';
date_default_timezone_set('Asia/Manila');
$today = date('Y-m-d');

// Get all employees and managers
$sql = "SELECT id FROM users WHERE role IN ('employee', 'manager')";
$res = $conn->query($sql);
if ($res) {
    while ($row = $res->fetch_assoc()) {
        $user_id = $row['id'];
        // Check if user already has attendance for today
        $check = $conn->prepare("SELECT id FROM attendance WHERE user_id = ? AND date = ?");
        $check->bind_param("is", $user_id, $today);
        $check->execute();
        $result = $check->get_result();
        if ($result->num_rows === 0) {
            // Mark as absent
            $stmt = $conn->prepare("INSERT INTO attendance (user_id, date, status) VALUES (?, ?, 'Absent')");
            $stmt->bind_param("is", $user_id, $today);
            $stmt->execute();
        }
    }
}
echo "Absent marking complete.";
