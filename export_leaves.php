<?php
session_start();
if (!isset($_SESSION['role']) || $_SESSION['role'] !== 'admin') {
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

$leaves = $conn->query("SELECT l.*, u.username FROM leaves l JOIN users u ON l.user_id = u.id ORDER BY l.start_date DESC");

use PhpOffice\PhpWord\PhpWord;
use PhpOffice\PhpWord\IOFactory;

$phpWord = new PhpWord();
$section = $phpWord->addSection();
$section->addText('Leave Records', ['bold' => true, 'size' => 16, 'color' => '3a86ff']);

$table = $section->addTable(['borderSize' => 6, 'borderColor' => '999999', 'cellMargin' => 80]);
$header = ['User', 'Type', 'Start', 'End', 'Reason', 'Status'];
$table->addRow();
foreach ($header as $col) {
    $table->addCell(2000, ['bgColor' => '3a86ff'])->addText($col, ['bold' => true, 'color' => 'FFFFFF']);
}

if ($leaves && $leaves->num_rows > 0) {
    foreach ($leaves as $leave) {
        $table->addRow();
        $table->addCell(2000)->addText($leave['username']);
        $table->addCell(2000)->addText($leave['leave_type']);
        $table->addCell(2000)->addText($leave['start_date']);
        $table->addCell(2000)->addText($leave['end_date']);
        $table->addCell(2000)->addText($leave['reason']);
        $table->addCell(2000)->addText($leave['status']);
    }
} else {
    $table->addRow();
    $table->addCell(2000, ['gridSpan' => 6])->addText('No leave records found.', ['italic' => true]);
}

header('Content-Type: application/vnd.openxmlformats-officedocument.wordprocessingml.document');
header('Content-Disposition: attachment;filename="Leave_Records.docx"');
header('Cache-Control: max-age=0');
$writer = IOFactory::createWriter($phpWord, 'Word2007');
$writer->save('php://output');
exit;
