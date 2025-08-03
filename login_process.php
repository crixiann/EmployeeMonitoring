<?php
session_start();

include 'db.php';
require_once 'vendor/autoload.php';
require_once 'log_event.php';
require_once 'geoip_helper.php';
use RobThree\Auth\TwoFactorAuth;
use RobThree\Auth\Providers\Qr\QRServerProvider;

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $username = $_POST['username'];
    $password = $_POST['password'] ?? null;
    $otp = $_POST['otp'] ?? null;


    // Check if user is currently locked out
    if (isset($_SESSION['lockout_time']) && time() < $_SESSION['lockout_time']) {
        $_SESSION['error'] = "Too many failed attempts. Please wait before trying again.";
        header("Location: login.php");
        exit();
    }

    // Check if system-wide 2FA is enabled
    $settings_result = $conn->query("SELECT two_factor_enabled FROM settings LIMIT 1");
    $system_2fa_enabled = false;
    if ($settings_result && $settings_result->num_rows > 0) {
        $system_2fa_enabled = (bool)$settings_result->fetch_assoc()['two_factor_enabled'];
    }

    $stmt = $conn->prepare("SELECT * FROM users WHERE username = ?");
    $stmt->bind_param("s", $username);
    $stmt->execute();
    $result = $stmt->get_result();

    if ($result->num_rows > 0) {
        $user = $result->fetch_assoc();

        // If OTP is not set, check password first
        if ($otp === null) {
            // Check password
            if (password_verify($password, $user['password'])) {
                // Only require OTP if system-wide 2FA is enabled and user has a secret and is not staff
                if ($system_2fa_enabled && !empty($user['otp_secret']) && $user['role'] !== 'staff') {
                    log_action($conn, $username, 'Success', 'Login', 'Password correct, OTP required');
                    header("Location: login.php?otp=1&username=" . urlencode($username));
                    exit();
                }
                // Reset attempts on successful login
                if (isset($_SESSION['login_attempts'])) {
                    unset($_SESSION['login_attempts']);
                }
                if (isset($_SESSION['lockout_time'])) {
                    unset($_SESSION['lockout_time']);
                }
                // Also reset database failed attempts
                $reset = $conn->prepare("UPDATE users SET failed_attempts = 0, last_failed_login = NULL WHERE id = ?");
                $reset->bind_param("i", $user['id']);
                $reset->execute();
                $_SESSION['username'] = $user['username'];
                $_SESSION['role'] = $user['role'];
                $_SESSION['permissions'] = explode(',', $user['permissions']);
                log_action($conn, $username, 'Success', 'Login', 'User logged in successfully');
                $ip = $_SERVER['REMOTE_ADDR'] ?? 'unknown';
                $location = get_geoip_location($ip);
                $event_type = ($user['role'] === 'admin') ? 'Admin_login_attempt' : 'User_login_attempt';
                log_event($conn, $event_type, $username, $location);
                header("Location: dashboard.php");
                exit();
            } else {
                // Increment failed attempts
                if (!isset($_SESSION['login_attempts'])) {
                    $_SESSION['login_attempts'] = 0;
                }
                $_SESSION['login_attempts']++;
                // Update database failed attempts
                $update = $conn->prepare("UPDATE users SET failed_attempts = failed_attempts + 1, last_failed_login = NOW() WHERE id = ?");
                $update->bind_param("i", $user['id']);
                $update->execute();
                log_action($conn, $username, 'Failed', 'Login', 'Invalid password attempt');
                $ip = $_SERVER['REMOTE_ADDR'] ?? 'unknown';
                $location = get_geoip_location($ip);
                $event_type = ($user['role'] === 'admin') ? 'Admin_login_attempt' : 'User_login_attempt';
                log_event($conn, $event_type, $username, $location);
                if ($_SESSION['login_attempts'] >= 3) {
                    $_SESSION['lockout_time'] = time() + 60; // 1 minute lockout
                    $_SESSION['error'] = "Too many failed attempts. Please wait 1 minute before trying again.";
                } else {
                    $remaining = 3 - $_SESSION['login_attempts'];
                    $_SESSION['error'] = "Invalid username or password. You have $remaining attempts remaining.";
                }
                header("Location: login.php");
                exit();
            }
        } else {
            // OTP is set, verify it
            $tfa = new TwoFactorAuth(new QRServerProvider(), 'AuditSystem');
            $secret = $user['otp_secret'];

            // Debug logging - place it here where variables are defined
            error_log("OTP Debug - Username: " . $username);
            error_log("OTP Debug - OTP entered: " . $otp);
            error_log("OTP Debug - Secret from DB: " . $secret);
            error_log("OTP Debug - Secret length: " . strlen($secret));

            // Try with increased time tolerance to handle clock drift
            if ($tfa->verifyCode($secret, $otp, 4)) { // 4 = ±120 seconds tolerance
                // OTP correct, log in
                if (isset($_SESSION['login_attempts'])) {
                    unset($_SESSION['login_attempts']);
                }
                if (isset($_SESSION['lockout_time'])) {
                    unset($_SESSION['lockout_time']);
                }
                $reset = $conn->prepare("UPDATE users SET failed_attempts = 0, last_failed_login = NULL WHERE id = ?");
                $reset->bind_param("i", $user['id']);
                $reset->execute();
                $_SESSION['username'] = $user['username'];
                $_SESSION['role'] = $user['role'];
                $_SESSION['permissions'] = explode(',', $user['permissions']);
                log_action($conn, $username, 'Success', 'Login', 'User logged in with OTP');
                $ip = $_SERVER['REMOTE_ADDR'] ?? 'unknown';
                $location = get_geoip_location($ip);
                $event_type = ($user['role'] === 'admin') ? 'Admin_login_attempt' : 'User_login_attempt';
                log_event($conn, $event_type, $username, $location);
                header("Location: dashboard.php");
                exit();
            } else {
                error_log("OTP verification failed for user: " . $username);
                log_action($conn, $username, 'Failed', 'Login', 'Invalid OTP attempt');
                $ip = $_SERVER['REMOTE_ADDR'] ?? 'unknown';
                $location = get_geoip_location($ip);
                $event_type = ($user['role'] === 'admin') ? 'Admin_login_attempt' : 'User_login_attempt';
                log_event($conn, $event_type, $username, $location);
                $_SESSION['error'] = "Invalid authentication code.";
                header("Location: login.php?otp=1&username=" . urlencode($username));
                exit();
            }
        }
    } else {
        // User not found, but we'll still count this as a failed attempt
        $event_type = 'User_login_attempt';
        log_event($conn, $event_type, $username);
        if (!isset($_SESSION['login_attempts'])) {
            $_SESSION['login_attempts'] = 0;
        }
        $_SESSION['login_attempts']++;
        log_action($conn, $username, 'Failed', 'Login', 'User not found');
        if ($_SESSION['login_attempts'] >= 3) {
            $_SESSION['lockout_time'] = time() + 60; // 1 minute lockout
            $_SESSION['error'] = "Too many failed attempts. Please wait 1 minute before trying again.";
        } else {
            $remaining = 3 - $_SESSION['login_attempts'];
            $_SESSION['error'] = "User not found. You have $remaining attempts remaining.";
        }
        header("Location: login.php");
        exit();
    }
}
?>