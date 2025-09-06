<?php
include("config.php");
if($_SERVER['REQUEST_METHOD'] == "POST"){

    $ac_name     = $_POST['ac_name'];
    $district    = $_POST['district'];
    $designation = $_POST['designation'];
    $name        = $_POST['name'];
    $email       = $_POST['email'];
    $phone       = $_POST['phone'];

    // Check Duplicate Email
    $checkEmail = $conn->prepare("SELECT id FROM users WHERE email=? LIMIT 1");
    $checkEmail->bind_param("s", $email);
    $checkEmail->execute();
    $checkEmail->store_result();

    if($checkEmail->num_rows > 0){
        die("<h3 style='color:red;text-align:center;'>❌ Email already exists! Please use another email.</h3>");
    }

    // Check Duplicate Phone
    $checkPhone = $conn->prepare("SELECT id FROM users WHERE phone=? LIMIT 1");
    $checkPhone->bind_param("s", $phone);
    $checkPhone->execute();
    $checkPhone->store_result();

    if($checkPhone->num_rows > 0){
        die("<h3 style='color:red;text-align:center;'>❌ Phone number already exists! Please use another phone.</h3>");
    }

    // Signature Upload
    $signatureName = "";
    if(!empty($_FILES['signature']['name'])){
        $signatureName = time()."_".$_FILES['signature']['name'];
        move_uploaded_file($_FILES['signature']['tmp_name'], "uploads/".$signatureName);
    }

    // Cropped Photo Upload
    $photoName = "";
    if(!empty($_POST['cropped_photo'])){
        $img = $_POST['cropped_photo'];
        $img = str_replace('data:image/png;base64,', '', $img);
        $img = str_replace(' ', '+', $img);
        $data = base64_decode($img);
        $photoName = time()."_photo.png";
        file_put_contents("uploads/".$photoName, $data);
    }

    // Insert into DB
    $stmt = $conn->prepare("INSERT INTO users (ac_name, district, designation, name, email, phone, signature, photo) VALUES (?,?,?,?,?,?,?,?)");
    $stmt->bind_param("ssssssss", $ac_name, $district, $designation, $name, $email, $phone, $signatureName, $photoName);

    if($stmt->execute()){
        header("Location: success.php");
        exit;
    } else {
        echo "Error: " . $stmt->error;
    }
}
?>
