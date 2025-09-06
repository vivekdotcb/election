<?php
session_start();
include("../config.php");

$msg = "";
if(isset($_POST['login'])){
    $username = $_POST['username'];
    $password = $_POST['password'];

    $result = $conn->query("SELECT * FROM admin_users WHERE username='$username' AND password='$password'");
    if($result->num_rows > 0){
        $_SESSION['admin'] = $username;
        header("Location: dashboard.php");
        exit();
    }else{
        $msg = "❌ Invalid Username or Password!";
    }
}
?>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Login</title>
    <style>
        body { font-family: Arial; background:linear-gradient(135deg,#007bff,#6c63ff); height:100vh; display:flex; justify-content:center; align-items:center; }
        .login-box { width:350px; background:white; padding:25px; border-radius:12px; box-shadow:0px 6px 20px rgba(0,0,0,0.2); }
        h2 { text-align:center; margin-bottom:20px; }
        input { width:100%; padding:12px; margin:5px 0; border:1px solid #ccc; border-radius:6px; }
        button { width:100%; padding:12px; background:#007bff; color:white; border:none; border-radius:6px; cursor:pointer; }
        button:hover { background:#0056b3; }
        .msg { color:red; text-align:center; }
    </style>
</head>
<body>
<div class="login-box">
    <h2>🔒 Admin Login</h2>
    <?php if($msg){ echo "<p class='msg'>$msg</p>"; } ?>
    <form method="post">
        <input type="text" name="username" placeholder="Username" required>
        <input type="password" name="password" placeholder="Password" required>
        <button type="submit" name="login">Login</button>
    </form>
</div>
</body>
</html>
