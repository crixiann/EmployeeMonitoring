<?php
session_start();
include 'db.php';

$id = $_GET['id'];

// Get user info before deleting
$result = $conn->query("SELECT username FROM users WHERE id = $id");
$user = $result->fetch_assoc();


if ($user) {
    // Delete related attendance records
    $conn->query("DELETE FROM attendance WHERE user_id = $id");
    // Delete related leaves records (if any)
    $conn->query("DELETE FROM leaves WHERE user_id = $id");
    // Delete related notifications (if any)
    $conn->query("DELETE FROM notifications WHERE user_id = $id");
    // Delete related login_history (if any)
    $conn->query("DELETE FROM login_history WHERE user_id = $id");
    // SOFT DELETE: Set is_deleted=1 instead of deleting the user
    if ($conn->query("UPDATE users SET is_deleted = 1 WHERE id = $id")) {
        // Log the deletion
        log_action(
            $conn,
            $_SESSION['username'],
            'Success',
            'Delete User',
            "Deleted user '{$user['username']}' (ID: $id)"
        );
    } else {
        // Log the failure
        log_action($conn, $_SESSION['username'], 'Failed', 'Delete User', "Failed to delete user '{$user['username']}' (ID: $id): " . $conn->error);
    }
}

header("Location: view.php");
exit();
?>