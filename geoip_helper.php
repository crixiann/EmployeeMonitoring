<?php
function get_geoip_location($ip)
{
    if ($ip === '127.0.0.1' || $ip === '::1')
        return 'Localhost (No Location)';
    // Use a free API to get location from IP
    $url = "http://ip-api.com/json/" . $ip;
    $response = @file_get_contents($url);
    if ($response === FALSE)
        return 'Unknown';
    $data = json_decode($response, true);
    if ($data && $data['status'] === 'success') {
        $details = $data['city'] . ', ' . $data['regionName'] . ', ' . $data['country'];
        $details .= ' (Lat: ' . $data['lat'] . ', Lon: ' . $data['lon'] . ')';
        return $details;
    }
    return 'Unknown';
}
?>