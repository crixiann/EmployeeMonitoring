<?php
require 'db.php';
$conn->query('TRUNCATE TABLE attendance');
echo 'Attendance table truncated.';
