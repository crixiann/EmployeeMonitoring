<?php
function getUserIP() {
    if (!empty($_SERVER['HTTP_CLIENT_IP'])) return $_SERVER['HTTP_CLIENT_IP'];
    elseif (!empty($_SERVER['HTTP_X_FORWARDED_FOR'])) return $_SERVER['HTTP_X_FORWARDED_FOR'];
    else return $_SERVER['REMOTE_ADDR'];
}

function detectPlatform($userAgent) {
    $ua = strtolower($userAgent);
    if (strpos($ua, 'windows') !== false) return 'Windows';
    if (strpos($ua, 'mac') !== false) return 'MacOS';
    if (strpos($ua, 'android') !== false) return 'Android';
    if (strpos($ua, 'iphone') !== false || strpos($ua, 'ios') !== false) return 'iOS';
    return 'Other';
}

function logGeoIP($conn, $user_id) {
    $ip = getUserIP();
    $platform = detectPlatform($_SERVER['HTTP_USER_AGENT']);
    $apiURL = "http://ip-api.com/json/{$ip}";
    $response = file_get_contents($apiURL);
    $data = json_decode($response, true);

    $country = $data['country'] ?? 'Unknown';
    $region = $data['regionName'] ?? 'Unknown';
    $city = $data['city'] ?? 'Unknown';
    $isp = $data['isp'] ?? 'Unknown';

    $stmt = $conn->prepare("INSERT INTO geo_logs (user_id, ip, country, region, city, isp, platform) VALUES (?, ?, ?, ?, ?, ?, ?)");
    $stmt->bind_param("issssss", $user_id, $ip, $country, $region, $city, $isp, $platform);
    $stmt->execute();
}
?>
