
<?php
session_start();
include 'db.php';

if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    $username = $_POST['username'];
    $password = password_hash($_POST['password'], PASSWORD_DEFAULT);
    $role = $_POST['role'];
    $created_by = $_SESSION['username'];
    $password_expiry = !empty($_POST['password_expiry']) ? $_POST['password_expiry'] : null;
    $account_expiry = !empty($_POST['account_expiry']) ? $_POST['account_expiry'] : null;
    $first_name = $_POST['first_name'] ?? '';
    $last_name = $_POST['last_name'] ?? '';
    $department = $_POST['department'] ?? '';
    $email = $_POST['email'] ?? '';
    $contact_number = $_POST['contact_number'] ?? '';

    // Handle profile image upload
    $profile_image = null;
    if (isset($_FILES['profile_image']) && $_FILES['profile_image']['error'] === UPLOAD_ERR_OK) {
        $imgTmp = $_FILES['profile_image']['tmp_name'];
        $imgName = basename($_FILES['profile_image']['name']);
        $imgExt = strtolower(pathinfo($imgName, PATHINFO_EXTENSION));
        $allowed = ['jpg', 'jpeg', 'png', 'gif'];
        if (in_array($imgExt, $allowed)) {
            $newName = uniqid('emp_', true) . '.' . $imgExt;
            if (!is_dir('uploads')) { mkdir('uploads', 0777, true); }
            move_uploaded_file($imgTmp, 'uploads/' . $newName);
            $profile_image = $newName;
        }
    }

    // Automatically set all permissions for admin
    if ($role == 'admin') {
        $permissions = 'create,read,update,delete';
    } elseif ($role == 'manager' && isset($_POST['permissions'])) {
        $permissions = implode(',', $_POST['permissions']);
    } elseif ($role == 'employee' && isset($_POST['permissions'])) {
        $permissions = implode(',', $_POST['permissions']);
    } else {
        $permissions = '';
    }

    // Ensure profile_image column exists
    $columns = $conn->query("SHOW COLUMNS FROM users LIKE 'profile_image'");
    if ($columns->num_rows == 0) {
        $conn->query("ALTER TABLE users ADD COLUMN profile_image VARCHAR(255) NULL");
    }

    $sql = "INSERT INTO users (username, password, role, created_by, permissions, password_expiry, account_expiry, first_name, last_name, department, email, contact_number, profile_image) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
    $stmt = $conn->prepare($sql);

    if (!$stmt) {
        die("SQL error: " . $conn->error);
    }

    $stmt->bind_param("sssssssssssss", $username, $password, $role, $created_by, $permissions, $password_expiry, $account_expiry, $first_name, $last_name, $department, $email, $contact_number, $profile_image);

    if ($stmt->execute()) {
        // Log the user creation
        log_action(
            $conn,
            $_SESSION['username'],
            'Success',
            'Create User',
            "Created new user '{$username}' with role '{$role}' and permissions: {$permissions}"
        );
        header("Location: dashboard.php");
        exit();
    } else {
        // Log the failure
        log_action($conn, $_SESSION['username'], 'Failed', 'Create User', "Failed to create user '{$username}': " . $conn->error);
        echo "Error: " . $conn->error;
    }
}
?>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add Employee | Employee Monitoring System</title>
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
            border: 1.5px solid #4361ee33;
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

        .form-group {
            margin-bottom: 1.25rem;
        }

        .form-label {
            display: block;
            margin-bottom: 0.5rem;
            font-weight: 500;
        }

        .form-control {
            width: 100%;
            padding: 0.75rem;
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 8px;
            font-size: 0.95rem;
            background-color: rgba(255, 255, 255, 0.05);
            color: white;
        }

        .form-control:focus {
            outline: none;
            border-color: var(--primary);
            box-shadow: 0 0 0 3px rgba(67, 97, 238, 0.3);
        }

        .checkbox-group {
            display: flex;
            flex-wrap: wrap;
            gap: 0.75rem;
            margin-top: 0.5rem;
        }

        .checkbox-item {
            display: flex;
            align-items: center;
            font-size: 0.9rem;
        }

        .checkbox-item input {
            margin-right: 0.5rem;
        }

        .btn {
            width: 100%;
            padding: 0.75rem;
            border-radius: 8px;
            font-weight: 500;
            cursor: pointer;
            border: none;
            background-color: var(--primary);
            color: white;
            margin-top: 0.5rem;
            transition: background-color 0.2s;
        }

        .btn:hover {
            background-color: #3a56d4;
        }

        .back-link {
            display: block;
            text-align: center;
            margin-top: 1rem;
            color: rgba(255, 255, 255, 0.7);
            font-size: 0.9rem;
            text-decoration: none;
        }

        .back-link:hover {
            color: white;
            text-decoration: underline;
        }

        .disabled-checkbox {
            opacity: 0.6;
            pointer-events: none;
        }
    </style>
</head>

<body>
    <div class="card">
        <h2 class="card-title">Add Employee</h2>

        <form method="POST" enctype="multipart/form-data">
            <div class="form-group">
                <label for="profile_image" class="form-label">Profile Image</label>
                <input type="file" id="profile_image" name="profile_image" class="form-control" accept="image/*">
            </div>
            <div class="form-group">
                <label for="username" class="form-label">Username</label>
                <input type="text" id="username" name="username" class="form-control" placeholder="Enter username"
                    required>
            </div>

            <div class="form-group">
                <label for="password" class="form-label">Password</label>
                <input type="password" id="password" name="password" class="form-control" placeholder="Enter password"
                    required>
            </div>

            <div class="form-group">
                <label for="first_name" class="form-label">First Name</label>
                <input type="text" id="first_name" name="first_name" class="form-control" placeholder="Enter first name"
                    required>
            </div>

            <div class="form-group">
                <label for="last_name" class="form-label">Last Name</label>
                <input type="text" id="last_name" name="last_name" class="form-control" placeholder="Enter last name"
                    required>
            </div>

            <div class="form-group">
                <label for="department" class="form-label">Department</label>
                <input type="text" id="department" name="department" class="form-control" placeholder="Enter department"
                    required>
            </div>

            <div class="form-group">
                <label for="email" class="form-label">Email</label>
                <input type="email" id="email" name="email" class="form-control" placeholder="Enter email" required>
            </div>

            <div class="form-group">
                <label for="contact_number" class="form-label">Contact Number</label>
                <input type="text" id="contact_number" name="contact_number" class="form-control"
                    placeholder="Enter contact number" required>
            </div>

            <div class="form-group">
                <label for="role" class="form-label">Role</label>
                <select id="role" name="role" class="form-control" required onchange="handleRoleChange()">
                    <option value="" disabled selected>Select Role</option>
                    <option value="admin">Admin</option>
                    <option value="manager">Manager</option>
                    <option value="employee">Employee</option>
                </select>
            </div>

            <div class="form-group">
                <label class="form-label">Permissions</label>
                <div class="checkbox-group" id="permissions-container">
                    <label class="checkbox-item">
                        <input type="checkbox" name="permissions[]" value="create" id="create"> Create
                    </label>
                    <label class="checkbox-item">
                        <input type="checkbox" name="permissions[]" value="read" id="read"> Read
                    </label>
                    <label class="checkbox-item">
                        <input type="checkbox" name="permissions[]" value="update" id="update"> Update
                    </label>
                    <label class="checkbox-item">
                        <input type="checkbox" name="permissions[]" value="delete" id="delete"> Delete
                    </label>
                </div>
            </div>

            <div class="form-group">
                <label for="password_expiry" class="form-label">Password Expiry</label>
                <input type="date" id="password_expiry" name="password_expiry" class="form-control"
                    placeholder="YYYY-MM-DD">
            </div>

            <div class="form-group">
                <label for="account_expiry" class="form-label">Account Expiry</label>
                <input type="date" id="account_expiry" name="account_expiry" class="form-control"
                    placeholder="YYYY-MM-DD">
            </div>

            <button type="submit" class="btn">Add Employee</button>
            <a href="dashboard.php" class="back-link">Back to Dashboard</a>
        </form>
    </div>

    <script>
        function handleRoleChange() {
            const roleSelect = document.getElementById('role');
            const checkboxes = document.querySelectorAll('#permissions-container input[type="checkbox"]');

            if (roleSelect.value === 'admin') {
                // Auto-check all permissions for admin and disable the checkboxes
                checkboxes.forEach(checkbox => {
                    checkbox.checked = true;
                    checkbox.classList.add('disabled-checkbox');
                });
            } else {
                // For staff, uncheck all and enable checkboxes
                checkboxes.forEach(checkbox => {
                    checkbox.checked = false;
                    checkbox.classList.remove('disabled-checkbox');
                });
            }
        }

        // Initialize on page load in case of form resubmission
        document.addEventListener('DOMContentLoaded', function () {
            handleRoleChange();
        });
    </script>
</body>

</html>