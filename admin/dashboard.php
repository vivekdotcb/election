<?php
session_start();
if(!isset($_SESSION['admin'])){ header("Location: login.php"); exit(); }
include("../config.php");
$result = $conn->query("SELECT * FROM users");
?>
<!DOCTYPE html>
<html>
<head>
<title>Admin Dashboard</title>
<style>
body { font-family: Arial; background:#f4f6f9; }
h2 { text-align:center; margin:20px 0; }
table { border-collapse:collapse; width:95%; margin:auto; background:white; }
th,td { border:1px solid #ddd; padding:8px; text-align:center; }
th { background:#007bff; color:white; }
tr:nth-child(even){ background:#f9f9f9; }
a.btn { padding:6px 12px; border-radius:5px; text-decoration:none; }
.edit { background:orange; color:white; }
.delete { background:red; color:white; }
.export { background:green; color:white; padding:8px 14px; border-radius:5px; text-decoration:none; }
.logout { float:right; margin:20px; background:#dc3545; color:white; padding:8px 14px; border-radius:5px; text-decoration:none; }
</style>
</head>
<body>
<a href="logout.php" class="logout">Logout</a>
<h2>Admin Dashboard</h2>
<div style="text-align:center;">
<a href="export.php" class="export">⬇ Export CSV</a>
</div>
<table>
<tr>
<th>ID</th><th>AC Name</th><th>District</th><th>Designation</th>
<th>Name</th><th>Email</th><th>Phone</th><th>Batch</th>
<th>Signature</th><th>Photo</th><th>Action</th>
</tr>
<?php while($row=$result->fetch_assoc()){ ?>
<tr>
<td><?= $row['id'] ?></td>
<td><?= $row['ac_name'] ?></td>
<td><?= $row['district'] ?></td>
<td><?= $row['designation'] ?></td>
<td><?= $row['name'] ?></td>
<td><?= $row['email'] ?></td>
<td><?= $row['phone'] ?></td>
<td><?= $row['batch'] ?></td>
<td><?php if($row['signature']){ ?><img src="../uploads/<?= $row['signature'] ?>" width="60"><?php } ?></td>
<td><?php if($row['photo']){ ?><img src="../uploads/<?= $row['photo'] ?>" width="60"><?php } ?></td>
<td>
<a href="edit.php?id=<?= $row['id'] ?>" class="btn edit">Edit</a>
<a href="delete.php?id=<?= $row['id'] ?>" class="btn delete" onclick="return confirm('Delete this record?')">Delete</a>
</td>
</tr>
<?php } ?>
</table>
</body>
</html>
