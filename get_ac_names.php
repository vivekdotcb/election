<?php
include("config.php");
if(isset($_POST['district'])){
    $district = $_POST['district'];
    $result = $conn->query("SELECT ac_name FROM ac_master WHERE district='$district' ORDER BY ac_name");

    echo '<option value="">Select AC Name</option>';
    while($row = $result->fetch_assoc()){
        echo '<option value="'.$row['ac_name'].'">'.$row['ac_name'].'</option>';
    }
}
?>
