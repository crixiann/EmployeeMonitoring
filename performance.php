<?php
session_start();
include 'db.php';

// Handle new record submission
if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['task_name'])) {
    if ($_SESSION['role'] == 'admin' && isset($_POST['employee_id'])) {
        $user_id = intval($_POST['employee_id']);
    } else {
        $user_id = $_SESSION['user_id'];
    }
    $task_name = $_POST['task_name'];
    $status = $_POST['status'];
    $time_spent = intval($_POST['time_spent_minutes']);
    $date_logged = $_POST['date_logged'];
    $rating = intval($_POST['rating']);
    $remarks = $_POST['remarks'];

    $stmt = $conn->prepare("INSERT INTO performance (user_id, task_name, status, time_spent_minutes, date_logged, rating, remarks) VALUES (?, ?, ?, ?, ?, ?, ?)");
    $stmt->bind_param("issiiss", $user_id, $task_name, $status, $time_spent, $date_logged, $rating, $remarks);
    $stmt->execute();

    // Notify the user about their performance rating
    $notif_msg = "You have received a new performance rating for task: $task_name. Rating: $rating. Remarks: $remarks";
    $conn->query("INSERT INTO notifications (user_id, message, created_at) VALUES ($user_id, '" . $conn->real_escape_string($notif_msg) . "', NOW())");
}

// Fetch performance records
$user_id = $_SESSION['user_id'];

// Check if user is admin to show all records or just their own
if ($_SESSION['role'] == 'admin') {
    $result = $conn->query("SELECT p.*, u.first_name, u.last_name 
                          FROM performance p 
                          JOIN users u ON p.user_id = u.id 
                          ORDER BY p.date_logged DESC, p.created_at DESC");
    // Fetch employees for dropdown
    $employees = $conn->query("SELECT id, first_name, last_name FROM users WHERE (role = 'employee' OR role = 'staff') AND (is_deleted = 0 OR is_deleted IS NULL)");
} else {
    $result = $conn->query("SELECT p.*, u.first_name, u.last_name 
                          FROM performance p 
                          JOIN users u ON p.user_id = u.id 
                          WHERE p.user_id = $user_id 
                          ORDER BY p.date_logged DESC, p.created_at DESC");
}

// Calculate average rating for current user
$avg_rating_result = $conn->query("SELECT AVG(rating) as avg_rating FROM performance WHERE user_id = $user_id");
$avg_rating = $avg_rating_result->fetch_assoc()['avg_rating'];
?>

<!DOCTYPE html>
<html lang="en">

<head>
    <title>Performance Tracker</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css" rel="stylesheet">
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
        }
        
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Arial, sans-serif; background-color: white; color: #333; line-height: 1.6; }
        .dashboard { display: flex; min-height: 100vh; }
        .main-content { flex: 1; padding: 2rem; max-width: calc(100% - 250px); }
        .content-wrapper { max-width: 850px; margin: 0 auto; }
        
        .card {
            background: linear-gradient(135deg, #212529 60%, #3a86ff 100%);
            border-radius: 18px;
            box-shadow: 0 8px 32px #3a86ff33;
            padding: 2.5rem 2rem;
            margin-bottom: 2rem;
        }

        h2 {
            color: #f1f1f4;
            font-size: 2rem;
            font-weight: 700;
            margin-bottom: 2rem;
            letter-spacing: 1px;
        }

        .performance-summary {
            display: flex;
            justify-content: space-between;
            background: rgba(255,255,255,0.1);
            padding: 1.5rem;
            border-radius: 12px;
            margin-bottom: 2rem;
            color: white;
        }

        .summary-item {
            text-align: center;
        }

        .summary-value {
            font-size: 2.5rem;
            font-weight: 700;
            margin-bottom: 0.5rem;
        }

        .summary-label {
            font-size: 0.9rem;
            opacity: 0.8;
        }

        .rating-stars {
            color: #FFD700;
            font-size: 1.5rem;
        }

        form {
            display: flex;
            flex-wrap: wrap;
            gap: 1rem;
            align-items: flex-end;
            margin-bottom: 2.2rem;
            background: #f0f4fa;
            padding: 1.2rem 1rem;
            border-radius: 12px;
        }

        .form-group {
            display: flex;
            flex-direction: column;
        }

        .form-group label {
            margin-bottom: 0.5rem;
            font-weight: 600;
            font-size: 0.9rem;
        }

        form input,
        form select {
            padding: 0.7rem 1rem;
            border-radius: 8px;
            border: 1px solid #cfd8dc;
            font-size: 1rem;
            background: #fff;
        }

        form input[type="text"],
        form input[type="number"],
        form input[type="date"],
        form select {
            min-width: 160px;
        }

        .rating-input {
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .rating-input select {
            padding: 0.7rem 0.5rem;
        }

        form button {
            padding: 0.7rem 1.5rem;
            border-radius: 8px;
            background: #3a86ff;
            color: #fff;
            border: none;
            font-weight: 600;
            font-size: 1rem;
            cursor: pointer;
            transition: background 0.2s;
        }

        form button:hover {
            background: #2a75e6;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 1rem;
            background: #f8fbff;
            border-radius: 12px;
            overflow: hidden;
        }

        th,
        td {
            padding: 0.9rem 0.7rem;
            border-bottom: 1px solid #e3eaf3;
            text-align: left;
            font-size: 1rem;
        }

        th {
            background: #e3eaf3;
            color: #3a86ff;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        tr:last-child td {
            border-bottom: none;
        }

        .badge {
            padding: 0.35rem 0.9rem;
            border-radius: 8px;
            font-size: 0.98rem;
            font-weight: 600;
            display: inline-block;
        }

        .badge-pending {
            background: #ffe066;
            color: #947600;
        }

        .badge-in_progress {
            background: #ffd6e0;
            color: #d7263d;
        }

        .badge-completed {
            background: #23d16022;
            color: #23d160;
        }

        .task-rating {
            color: #FFD700;
        }

        .empty-row {
            text-align: center;
            color: #888;
            font-size: 1.1rem;
            padding: 2rem 0;
        }

        .btn {
            background: #3a86ff;
            color: #fff;
            text-decoration: none;
            font-weight: 600;
            border-radius: 8px;
            padding: 0.6rem 1.4rem;
            box-shadow: 0 2px 8px #3a86ff22;
            display: inline-block;
            margin-top: 1rem;
        }

        .btn:hover {
            background: #2a75e6;
        }

        @media (max-width: 700px) {
            .dashboard {
                flex-direction: column;
            }
            .main-content {
                max-width: 100%;
                padding: 1rem;
            }
            .card {
                padding: 1rem;
            }
            .performance-summary {
                flex-direction: column;
                gap: 1.5rem;
            }
            form {
                flex-direction: column;
                gap: 0.7rem;
            }
            form input,
            form select {
                min-width: 100%;
            }
        }
    </style>
</head>

<body>
    <div class="dashboard">
        <?php include 'sidebar.php'; ?>

        <div class="main-content">
            <div class="content-wrapper">
                <div class="card">
                    <h2><i class="fas fa-star"></i> Performance Evaluation</h2>
                    
                    <div class="performance-summary">
                        <div class="summary-item">
                            <div class="summary-value"><?= $result->num_rows ?></div>
                            <div class="summary-label">Tasks Logged</div>
                        </div>
                        <div class="summary-item">
                            <div class="summary-value">
                                <?= number_format($avg_rating, 1) ?>/5
                            </div>
                            <div class="summary-label">Average Rating</div>
                            <div class="rating-stars">
                                <?php 
                                $full_stars = floor($avg_rating);
                                $half_star = ($avg_rating - $full_stars) >= 0.5;
                                
                                for ($i = 1; $i <= 5; $i++) {
                                    if ($i <= $full_stars) {
                                        echo '<i class="fas fa-star"></i>';
                                    } elseif ($half_star && $i == $full_stars + 1) {
                                        echo '<i class="fas fa-star-half-alt"></i>';
                                    } else {
                                        echo '<i class="far fa-star"></i>';
                                    }
                                }
                                ?>
                            </div>
                        </div>
                    </div>
                    
                    <form method="POST">
                        <?php if ($_SESSION['role'] == 'admin'): ?>
                        <div class="form-group">
                            <label for="employee_id">Employee</label>
                            <select name="employee_id" required>
                                <option value="">Select Employee</option>
                                <?php if (isset($employees)) while ($emp = $employees->fetch_assoc()): ?>
                                    <option value="<?= $emp['id'] ?>">
                                        <?= htmlspecialchars($emp['first_name'] . ' ' . $emp['last_name']) ?>
                                    </option>
                                <?php endwhile; ?>
                            </select>
                        </div>
                        <?php endif; ?>
                        <div class="form-group">
                            <label for="task_name">Task Name</label>
                            <input type="text" name="task_name" placeholder="What did you work on?" required>
                        </div>
                        <div class="form-group">
                            <label for="status">Status</label>
                            <select name="status" id="statusSelect" required onchange="toggleRatingFields()">
                                <option value="pending">Pending</option>
                                <option value="in_progress">In Progress</option>
                                <option value="completed">Completed</option>
                            </select>
                        </div>
                        <div class="form-group">
                            <label for="time_spent_minutes">Time Spent (min)</label>
                            <input type="number" name="time_spent_minutes" placeholder="Minutes" min="0" required>
                        </div>
                        <div class="form-group">
                            <label for="date_logged">Date</label>
                            <input type="date" name="date_logged" value="<?= date('Y-m-d') ?>" required>
                        </div>
                        <div class="form-group">
                            <label for="rating">Rating</label>
                            <div class="rating-input">
                                <select name="rating" id="ratingSelect" required disabled>
                                    <option value="">Select rating</option>
                                    <option value="5">5 - Excellent</option>
                                    <option value="4">4 - Very Good</option>
                                    <option value="3">3 - Good</option>
                                    <option value="2">2 - Fair</option>
                                    <option value="1">1 - Poor</option>
                                </select>
                                <div class="task-rating" id="starPreview">
                                    <?php for ($i = 1; $i <= 5; $i++): ?>
                                        <i class="fas fa-star"></i>
                                    <?php endfor; ?>
                                </div>
                            </div>
                        </div>
                        <div class="form-group">
                            <label for="remarks">Remarks</label>
                            <input type="text" name="remarks" id="remarksInput" placeholder="Additional comments" disabled>
                        </div>
                        <button type="submit"><i class="fas fa-plus"></i> Add Record</button>
                    </form>
                    
                    <table>
                        <thead>
                            <tr>
                                <th>Employee</th>
                                <th>Task</th>
                                <th>Status</th>
                                <th>Time</th>
                                <th>Rating</th>
                                <th>Date</th>
                                <th>Remarks</th>
                            </tr>
                        </thead>
                        <tbody>
                            <?php if ($result && $result->num_rows > 0):
                                while ($row = $result->fetch_assoc()): ?>
                                    <tr>
                                        <td><?= htmlspecialchars($row['first_name']) ?><?= isset($row['last_name']) ? ' ' . htmlspecialchars($row['last_name']) : '' ?></td>
                                        <td><?= htmlspecialchars($row['task_name']) ?></td>
                                        <td>
                                            <span class="badge badge-<?= $row['status'] ?>">
                                                <?= ucfirst(str_replace('_', ' ', $row['status'])) ?>
                                            </span>
                                        </td>
                                        <td><?= intval($row['time_spent_minutes']) ?>m</td>
                                        <td>
                                            <div class="task-rating">
                                                <?php 
                                                $rating = intval($row['rating']);
                                                for ($i = 1; $i <= 5; $i++) {
                                                    if ($i <= $rating) {
                                                        echo '<i class="fas fa-star"></i>';
                                                    } else {
                                                        echo '<i class="far fa-star"></i>';
                                                    }
                                                }
                                                ?>
                                            </div>
                                        </td>
                                        <td><?= date('M j', strtotime($row['date_logged'])) ?></td>
                                        <td><?= htmlspecialchars($row['remarks']) ?></td>
                                    </tr>
                                <?php endwhile; else: ?>
                                <tr>
                                    <td colspan="7" class="empty-row">No performance records found.</td>
                                </tr>
                            <?php endif; ?>
                        </tbody>
                    </table>
                    
                    <br><br>
                    <a href="dashboard.php" class="btn">
                        <i class="fas fa-arrow-left"></i> Back to Dashboard
                    </a>
                </div>
            </div>
        </div>
    </div>
    
    <script>
        // Only enable rating/remarks if status is completed
        function toggleRatingFields() {
            var status = document.getElementById('statusSelect').value;
            var rating = document.getElementById('ratingSelect');
            var remarks = document.getElementById('remarksInput');
            if (status === 'completed') {
                rating.disabled = false;
                remarks.disabled = false;
            } else {
                rating.disabled = true;
                remarks.disabled = true;
                rating.value = '';
                remarks.value = '';
                document.getElementById('starPreview').innerHTML = '<i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i>';
            }
        }
        // Update star preview when rating changes
        document.getElementById('ratingSelect').addEventListener('change', function() {
            const rating = parseInt(this.value);
            const starsContainer = document.getElementById('starPreview');
            starsContainer.innerHTML = '';
            for (let i = 1; i <= 5; i++) {
                const star = document.createElement('i');
                star.className = i <= rating ? 'fas fa-star' : 'far fa-star';
                starsContainer.appendChild(star);
            }
        });
        // On page load, set initial state
        window.onload = function() {
            toggleRatingFields();
        };
    </script>
</body>
</html>