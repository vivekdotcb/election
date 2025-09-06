<?php
session_start();
if(!isset($_SESSION['admin'])){ header("Location: login.php"); exit(); }
include("../config.php");

// record लाना
$id = $_GET['id'];
$result = $conn->query("SELECT * FROM users WHERE id=$id");
$user = $result->fetch_assoc();

// ac_master aur designation_master se data
$ac_names = $conn->query("SELECT * FROM ac_master");
$designations = $conn->query("SELECT * FROM designation_master");

// update logic
if(isset($_POST['update'])){
    $ac_name    = $_POST['ac_name'];
    $district   = $_POST['district'];
    $designation= $_POST['designation'];
    $name       = $_POST['name'];
    $email      = $_POST['email'];
    $phone      = $_POST['phone'];
    $batch      = $_POST['batch'];

    // Signature update
    $signatureName = $user['signature'];
    if(isset($_FILES['signature']['name']) && $_FILES['signature']['name'] != ""){
        $signatureName = time()."_".$_FILES['signature']['name'];
        move_uploaded_file($_FILES['signature']['tmp_name'], "../uploads/".$signatureName);
    }

    // Photo update
    $photoName = $user['photo'];
    if(isset($_FILES['photo']['name']) && $_FILES['photo']['name'] != ""){
        $photoName = time()."_".$_FILES['photo']['name'];
        move_uploaded_file($_FILES['photo']['tmp_name'], "../uploads/".$photoName);
    }

    $stmt = $conn->prepare("UPDATE users SET ac_name=?, district=?, designation=?, name=?, email=?, phone=?, batch=?, signature=?, photo=? WHERE id=?");
    $stmt->bind_param("sssssssssi", $ac_name,$district,$designation,$name,$email,$phone,$batch,$signatureName,$photoName,$id);

    if($stmt->execute()){
        header("Location: dashboard.php?msg=updated");
        exit();
    }else{
        echo "Error: ".$stmt->error;
    }
}
?>
<!DOCTYPE html>
<html>
<head>
    <title>Edit User</title>
    <style>
        body { font-family: Arial, sans-serif; background:#f4f6f9; }
        .form-box { width:600px; margin:30px auto; background:white; padding:25px; border-radius:12px; box-shadow:0px 6px 20px rgba(0,0,0,0.2); }
        h2 { text-align:center; color:#333; }
        label { font-weight:bold; display:block; margin-top:10px; }
        input, select { width:100%; padding:10px; margin:5px 0; border:1px solid #ccc; border-radius:6px; }
        button { margin-top:15px; background:#28a745; color:white; border:none; padding:12px; width:100%; border-radius:6px; cursor:pointer; }
        button:hover { background:#218838; }
        img { margin-top:10px; border:1px solid #ddd; border-radius:6px; }
        .back { display:block; text-align:center; margin-top:15px; text-decoration:none; color:#007bff; }
    </style>
</head>
<body>
    <div class="form-box">
        <h2>✏ Edit User</h2>
        <form method="post" enctype="multipart/form-data">

            <label>AC Name</label>
            <select name="ac_name" required>
                <option value="">-- Select AC --</option>
                <?php while($row = $ac_names->fetch_assoc()){ ?>
                    <option value="<?= $row['ac_name'] ?>" <?= ($row['ac_name']==$user['ac_name'])?"selected":"" ?>>
                        <?= $row['ac_name'] ?>
                    </option>
                <?php } ?>
            </select>

            <label>District</label>
            <input type="text" name="district" value="<?= $user['district'] ?>" required>

            <label>Designation</label>
            <select name="designation" required>
                <option value="">-- Select Designation --</option>
                <?php while($row = $designations->fetch_assoc()){ ?>
                    <option value="<?= $row['designation'] ?>" <?= ($row['designation']==$user['designation'])?"selected":"" ?>>
                        <?= $row['designation'] ?>
                    </option>
                <?php } ?>
            </select>

            <label>Name</label>
            <input type="text" name="name" value="<?= $user['name'] ?>" required>

            <label>Email</label>
            <input type="email" name="email" value="<?= $user['email'] ?>" required>

            <label>Phone</label>
            <input type="text" name="phone" value="<?= $user['phone'] ?>" required pattern="[0-9]{10}" title="Enter 10 digit phone">

            <label>Batch</label>
            <input type="text" name="batch" value="<?= $user['batch'] ?>" required>

            <label>Signature</label>
            <input type="file" name="signature">
            <?php if($user['signature']){ ?><br><img src="../uploads/<?= $user['signature'] ?>" width="100"><?php } ?>

            <label>Photo</label>
            <input type="file" name="photo">
            <?php if($user['photo']){ ?><br><img src="../uploads/<?= $user['photo'] ?>" width="100"><?php } ?>

            <button type="submit" name="update">Update</button>
        </form>
        <a href="dashboard.php" class="back">⬅ Back to Dashboard</a>
    </div>
</body>
</html>
