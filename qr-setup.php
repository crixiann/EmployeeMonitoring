<?php
require 'vendor/autoload.php';
require 'db.php';

use RobThree\Auth\TwoFactorAuth;
use RobThree\Auth\Providers\Qr\QRServerProvider;
use RobThree\Auth\Algorithm;

$tfa = new TwoFactorAuth(
    new QRServerProvider(), // QR code provider
    'AuditSystem',         // Issuer
    6,                     // Digits
    30,                    // Period
    Algorithm::Sha1        // Algorithm
);

$username = 'admin';

// Fetch user role
$stmt = $conn->prepare("SELECT role FROM users WHERE username = ?");
$stmt->bind_param("s", $username);
$stmt->execute();
$result = $stmt->get_result();
$user = $result->fetch_assoc();

if ($user && $user['role'] === 'staff') {
    echo '<h2>2FA is not required for staff users.</h2>';
    exit();
}

$secret = $tfa->createSecret();

// Save to DB
$stmt = $conn->prepare("UPDATE users SET otp_secret = ? WHERE username = ?");
$stmt->bind_param("ss", $secret, $username);
$stmt->execute();

$qrCode = $tfa->getQRCodeImageAsDataUri($username, $secret);
?>

<h2>Scan this QR Code in Google Authenticator:</h2>
<img src="<?= $qrCode ?>"><br>
<p>Secret: <?= $secret ?></p>