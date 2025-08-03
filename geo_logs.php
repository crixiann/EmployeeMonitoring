<?php
include 'db.php';
$result = $conn->query("SELECT * FROM geo_logs ORDER BY logged_at DESC");

echo "<table border='1'>
<tr><th>User ID</th><th>IP</th><th>Location</th><th>Platform</th><th>Time</th></tr>";
while ($row = $result->fetch_assoc()) {
    echo "<tr>
        <td>{$row['user_id']}</td>
        <td>{$row['ip']}</td>
        <td>{$row['city']}, {$row['region']}, {$row['country']}</td>
        <td>{$row['platform']}</td>
        <td>{$row['logged_at']}</td>
    </tr>";
}
echo "</table>";
?>
