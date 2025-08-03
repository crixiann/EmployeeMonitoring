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

$tasks = $conn->query("SELECT t.*, u.username as assigned_to, ab.username as assigned_by_name FROM tasks t JOIN users u ON t.user_id = u.id JOIN users ab ON t.assigned_by = ab.id ORDER BY t.status, t.due_date");

use PhpOffice\PhpWord\PhpWord;
use PhpOffice\PhpWord\IOFactory;

$phpWord = new PhpWord();
$section = $phpWord->addSection();
$section->addText('Task List', ['bold' => true, 'size' => 16, 'color' => '3a86ff']);

$table = $section->addTable(['borderSize' => 6, 'borderColor' => '999999', 'cellMargin' => 80]);
$header = ['ID', 'Title', 'Description', 'Assigned To', 'Assigned By', 'Start Date', 'Due Date', 'Status'];
$table->addRow();
foreach ($header as $col) {
    $table->addCell(2000, ['bgColor' => '3a86ff'])->addText($col, ['bold' => true, 'color' => 'FFFFFF']);
}

if ($tasks && $tasks->num_rows > 0) {
    foreach ($tasks as $task) {
        $table->addRow();
        $table->addCell(2000)->addText($task['id']);
        $table->addCell(2000)->addText($task['title']);
        $table->addCell(2000)->addText($task['description']);
        $table->addCell(2000)->addText($task['assigned_to']);
        $table->addCell(2000)->addText($task['assigned_by_name']);
        $table->addCell(2000)->addText($task['start_date']);
        $table->addCell(2000)->addText($task['due_date']);
        $table->addCell(2000)->addText($task['status']);
    }
} else {
    $table->addRow();
    $table->addCell(2000, ['gridSpan' => 8])->addText('No tasks found.', ['italic' => true]);
}

header('Content-Type: application/vnd.openxmlformats-officedocument.wordprocessingml.document');
header('Content-Disposition: attachment;filename="Task_List.docx"');
header('Cache-Control: max-age=0');
$writer = IOFactory::createWriter($phpWord, 'Word2007');
$writer->save('php://output');
exit;
