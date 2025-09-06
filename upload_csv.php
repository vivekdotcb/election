<?php
include("config.php");
$message = "";

if (isset($_POST["upload"])) {
    if (is_uploaded_file($_FILES['csv_file']['tmp_name'])) {
        $filename = $_FILES['csv_file']['tmp_name'];
        $table = $_POST['table']; // user select karega kis table me import karna hai

        $handle = fopen($filename, "r");
        $row = 0;
        while (($data = fgetcsv($handle, 1000, ",")) !== FALSE) {
            $row++;
            if ($row == 1) continue; // header skip karo

            if ($table == "ac_master") {
                // CSV: ac_name,district
                $ac_name = $data[0];
                $district = $data[1];
                $stmt = $conn->prepare("INSERT INTO ac_master (ac_name, district) VALUES (?, ?)");
                $stmt->bind_param("ss", $ac_name, $district);
                $stmt->execute();
            }

            if ($table == "designation_master") {
                // CSV: designation
                $designation = $data[0];
                $stmt = $conn->prepare("INSERT INTO designation_master (designation) VALUES (?)");
                $stmt->bind_param("s", $designation);
                $stmt->execute();
            }
        }
        fclose($handle);
        $message = "<div class='alert alert-success'>CSV Data Imported Successfully into <b>$table</b>!</div>";
    } else {
        $message = "<div class='alert alert-danger'>Please upload a valid CSV file.</div>";
    }
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>CSV Upload</title>
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <!-- Bootstrap -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<div class="container my-5">
  <div class="card shadow p-4">
    <h3 class="mb-3">Upload CSV Data</h3>
    <?= $message; ?>
    <form method="POST" enctype="multipart/form-data">
      <div class="mb-3">
        <label class="form-label">Select Table</label>
        <select name="table" class="form-control" required>
          <option value="">-- Select Table --</option>
          <option value="ac_master">AC Master</option>
          <option value="designation_master">Designation Master</option>
        </select>
      </div>
      <div class="mb-3">
        <label class="form-label">Upload CSV File</label>
        <input type="file" name="csv_file" class="form-control" accept=".csv" required>
      </div>
      <button type="submit" name="upload" class="btn btn-primary">Upload</button>
    </form>
  </div>
</div>
</body>
</html>
