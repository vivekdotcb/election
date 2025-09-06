<?php
session_start();
if(!isset($_SESSION['admin'])){ header("Location: login.php"); exit(); }
include("../config.php");

header('Content-Type: text/csv; charset=utf-8');
header('Content-Disposition: attachment; filename=users_list.csv');
$output = fopen('php://output', 'w');
fputcsv($output, ['ID','AC Name','District','Designation','Name','Email','Phone','Batch','Signature','Photo']);
$result = $conn->query("SELECT * FROM users");
while($row=$result->fetch_assoc()){
    fputcsv($output, [
        $row['id'],$row['ac_name'],$row['district'],$row['designation'],
        $row['name'],$row['email'],$row['phone'],$row['batch'],
        $row['signature'] ? "http://localhost/election/uploads/".$row['signature'] : "",
        $row['photo'] ? "http://localhost/election/uploads/".$row['photo'] : ""
    ]);
}
fclose($output);
exit();
?>
