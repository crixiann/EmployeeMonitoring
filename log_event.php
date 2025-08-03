<?php
function log_event($conn, $event_type, $initiated_by, $geoip = null)
{
    $geoip = $geoip ?? ($_SERVER['REMOTE_ADDR'] ?? 'unknown');
    $stmt = $conn->prepare("INSERT INTO event_logs (event_type, initiated_by, geoip) VALUES (?, ?, ?)");
    $stmt->bind_param("sss", $event_type, $initiated_by, $geoip);
    $stmt->execute();
}
?>