<?php
session_start();
if (!isset($_SESSION['role']) || !in_array($_SESSION['role'], ['admin', 'manager'])) {
    die('Access denied.');
}

// Password check
if (!isset($_POST['export_password']) || $_POST['export_password'] !== '12345') {
    echo '<form method="POST" style="margin:2rem auto;max-width:350px;text-align:center;">';
    echo '<h3>Enter Export Password</h3>';
    echo '<input type="password" name="export_password" style="padding:0.5rem 1rem;border-radius:6px;border:1px solid #ccc;width:100%;margin-bottom:1rem;">';
    echo '<br><button type="submit" style="padding:0.5rem 1.2rem;border-radius:6px;background:#3a86ff;color:#fff;border:none;">Submit</button>';
    echo '</form>';
    exit;
}

require_once __DIR__ . '/vendor/autoload.php';
include 'db.php';

$type = isset($_GET['type']) && in_array($_GET['type'], ['present', 'absent']) ? $_GET['type'] : 'present';
$today = date('Y-m-d');

if ($type === 'present') {
    $sql = "SELECT u.first_name, u.last_name, u.department, u.role, a.time_in, a.time_out FROM attendance a JOIN users u ON a.user_id = u.id WHERE a.date = '$today' AND a.status = 'Present' ORDER BY a.time_in DESC";
    $title = "Present Employees - $today";
} else {
    $sql = "SELECT u.first_name, u.last_name, u.department, u.role FROM attendance a JOIN users u ON a.user_id = u.id WHERE a.date = '$today' AND a.status = 'Absent' ORDER BY u.first_name ASC";
    $title = "Absent Employees - $today";
}

$result = $conn->query($sql);
$html = '<h2 style="color:#3a86ff;">' . $title . '</h2>';
$html .= '<table border="1" cellpadding="8" cellspacing="0" style="border-collapse:collapse;width:100%;">';
$html .= '<thead><tr>';
$html .= '<th>Name</th><th>Department</th><th>Role</th>';
if ($type === 'present') {
    $html .= '<th>Time In</th><th>Time Out</th>';
}
$html .= '</tr></thead><tbody>';
if ($result && $result->num_rows > 0) {
    while ($row = $result->fetch_assoc()) {
        $html .= '<tr>';
        $html .= '<td>' . htmlspecialchars($row['first_name'] . ' ' . $row['last_name']) . '</td>';
        $html .= '<td>' . htmlspecialchars($row['department']) . '</td>';
        $html .= '<td>' . htmlspecialchars(ucfirst($row['role'])) . '</td>';
        if ($type === 'present') {
            $html .= '<td>' . ($row['time_in'] ? htmlspecialchars(date('h:i A', strtotime($row['time_in']))) : '-') . '</td>';
            $html .= '<td>' . ($row['time_out'] ? htmlspecialchars(date('h:i A', strtotime($row['time_out']))) : '-') . '</td>';
        }
        $html .= '</tr>';
    }
} else {
    $html .= '<tr><td colspan="' . ($type === 'present' ? '5' : '3') . '" style="text-align:center;">No records found.</td></tr>';
}
$html .= '</tbody></table>';

// Export as Word (.docx) using PHPWord
require_once __DIR__ . '/vendor/autoload.php';
use PhpOffice\PhpWord\PhpWord;
use PhpOffice\PhpWord\IOFactory;

$phpWord = new PhpWord();
$section = $phpWord->addSection();
$section->addText($title, ['bold' => true, 'size' => 16, 'color' => '3a86ff']);

// Table header
$table = $section->addTable(['borderSize' => 6, 'borderColor' => '999999', 'cellMargin' => 80]);
$header = ['Name', 'Department', 'Role'];
if ($type === 'present') {
    $header[] = 'Time In';
    $header[] = 'Time Out';
}
$table->addRow();
foreach ($header as $col) {
    $table->addCell(2000, ['bgColor' => '3a86ff'])->addText($col, ['bold' => true, 'color' => 'FFFFFF']);
}

if ($result && $result->num_rows > 0) {
    foreach ($result as $row) {
        $table->addRow();
        $table->addCell(2000)->addText($row['first_name'] . ' ' . $row['last_name']);
        $table->addCell(2000)->addText($row['department']);
        $table->addCell(2000)->addText(ucfirst($row['role']));
        if ($type === 'present') {
            $table->addCell(2000)->addText($row['time_in'] ? date('h:i A', strtotime($row['time_in'])) : '-');
            $table->addCell(2000)->addText($row['time_out'] ? date('h:i A', strtotime($row['time_out'])) : '-');
        }
    }
} else {
    $table->addRow();
    $table->addCell(2000, ['gridSpan' => ($type === 'present' ? 5 : 3)])->addText('No records found.', ['italic' => true]);
}

header('Content-Type: application/vnd.openxmlformats-officedocument.wordprocessingml.document');
header('Content-Disposition: attachment;filename="' . $title . '.docx"');
header('Cache-Control: max-age=0');
$writer = IOFactory::createWriter($phpWord, 'Word2007');
$writer->save('php://output');
exit;
