<?php
include 'db.php';
if (session_status() === PHP_SESSION_NONE) {
    session_start();
}

date_default_timezone_set('Asia/Manila');
$user_id = $_SESSION['user_id'];
$today = date('Y-m-d');

// Fetch today's attendance
$stmt = $conn->prepare("SELECT * FROM attendance WHERE user_id = ? AND date = ?");
$stmt->bind_param("is", $user_id, $today);
$stmt->execute();
$attendance = $stmt->get_result()->fetch_assoc();
?>
<style>
    .attendance-widget {
        background: linear-gradient(135deg, #212529 60%, #3a86ff 100%);
        color: #fff;
        border-radius: 16px;
        box-shadow: 0 8px 32px 0 #3a86ff55, 0 1.5px 8px 0 #0008;
        padding: 2rem 1.5rem 1.5rem 1.5rem;
        margin-bottom: 2rem;
        max-width: 400px;
        margin-left: auto;
        margin-right: auto;
        text-align: center;
    }

    .attendance-widget h3 {
        font-size: 1.3rem;
        font-weight: 700;
        margin-bottom: 1.2rem;
        letter-spacing: 1px;
        text-shadow: 0 4px 24px #3a86ff99, 0 1px 0 #222;
    }

    .attendance-btn {
        display: inline-block;
        padding: 0.75rem 2.2rem;
        border-radius: 50px;
        font-size: 1.1rem;
        font-weight: 600;
        border: none;
        background: linear-gradient(90deg, #3a86ff 0%, #00c6ff 100%);
        color: #fff;
        box-shadow: 0 2px 12px #3a86ff44;
        cursor: pointer;
        margin-top: 1rem;
        margin-bottom: 0.5rem;
        transition: background 0.2s, transform 0.2s;
    }

    .attendance-btn:hover:not(:disabled) {
        background: linear-gradient(90deg, #4361ee 0%, #3a86ff 100%);
        transform: translateY(-2px) scale(1.04);
    }

    .attendance-btn:disabled {
        background: #888;
        color: #eee;
        cursor: not-allowed;
        opacity: 0.7;
    }

    .attendance-widget p {
        margin: 0.5rem 0 0.5rem 0;
        font-size: 1rem;
        color: #e0e7ff;
    }
</style>
<div class="attendance-widget">
    <h3>Attendance for <?= date('F d, Y') ?></h3>
    <form method="post">
        <?php if (!$attendance): ?>
            <button type="submit" name="time_in" class="attendance-btn">🟢 Time In</button>
        <?php elseif ($attendance && !$attendance['time_out']): ?>
            <p>Time In: <?= date('h:i A', strtotime($attendance['time_in'])) ?></p>
            <button type="submit" name="time_out" class="attendance-btn">🔴 Time Out</button>
        <?php else: ?>
            <p>Time In: <?= date('h:i A', strtotime($attendance['time_in'])) ?></p>
            <p>Time Out: <?= date('h:i A', strtotime($attendance['time_out'])) ?></p>
            <button type="button" class="attendance-btn" disabled>Attendance Complete</button>
        <?php endif; ?>
    </form>
</div>