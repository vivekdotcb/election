<?php
include("config.php");
$districts = $conn->query("SELECT DISTINCT district FROM ac_master ORDER BY district");

// Get designations
$designations = $conn->query("SELECT * FROM designation_master");
?>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <title>Election Form</title>
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <!-- Bootstrap -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
  <!-- CropperJS -->
  <link href="https://cdnjs.cloudflare.com/ajax/libs/cropperjs/1.5.13/cropper.min.css" rel="stylesheet" />
  <style>
    body {
      background: #f0f2f5;
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
      min-height: 100vh;
      display: flex;
      align-items: center;
      justify-content: center;
      padding: 20px;
    }
    .form-container {
      max-width: 720px;
      width: 100%;
      background: #fff;
      padding: 30px 40px;
      border-radius: 20px;
      box-shadow: 0 8px 25px rgba(0, 0, 0, 0.12);
      transition: box-shadow 0.3s ease;
    }
    .form-container:hover {
      box-shadow: 0 12px 40px rgba(0, 0, 0, 0.18);
    }
    .header-row {
      display: flex;
      align-items: center;
      gap: 20px;
      margin-bottom: 30px;
      border-bottom: 2px solid #007bff;
      padding-bottom: 15px;
    }
    .logo {
      width: 90px;
      height: 90px;
      border-radius: 50%;
      object-fit: contain;
      border: 2px solid #007bff;
      padding: 5px;
      background: #fff;
      box-shadow: 0 2px 8px rgba(0,0,0,0.1);
    }
    .form-title {
      font-size: 1.6rem;
      font-weight: 700;
      color: #007bff;
      text-transform: uppercase;
      line-height: 1.3;
      user-select: none;
    }
    label.form-label {
      font-weight: 600;
      color: #333;
    }
    select.form-control,
    input.form-control {
      border-radius: 8px;
      border: 1.8px solid #ced4da;
      transition: border-color 0.3s ease;
    }
    select.form-control:focus,
    input.form-control:focus {
      border-color: #007bff;
      box-shadow: 0 0 8px rgba(0, 123, 255, 0.25);
      outline: none;
    }
    .crop-area {
      max-height: 400px;
      overflow: hidden;
      text-align: center;
      border: 2px dashed #007bff;
      border-radius: 12px;
      padding: 10px;
      background: #f9fbff;
      box-shadow: inset 0 0 10px rgba(0, 123, 255, 0.1);
    }
    #previewImage {
      max-width: 100%;
      max-height: 350px;
      border-radius: 12px;
      box-shadow: 0 4px 12px rgba(0,0,0,0.1);
      cursor: grab;
      user-select: none;
    }
    #croppedCanvas {
      margin-top: 15px;
      border-radius: 12px;
      box-shadow: 0 4px 15px rgba(0, 123, 255, 0.3);
      max-width: 100%;
      display: block;
      margin-left: auto;
      margin-right: auto;
    }
    .btn-primary {
      background: #007bff;
      border: none;
      font-weight: 600;
      padding: 12px 40px;
      border-radius: 50px;
      transition: background-color 0.3s ease;
      box-shadow: 0 6px 15px rgba(0, 123, 255, 0.3);
    }
    .btn-primary:hover {
      background: #0056b3;
      box-shadow: 0 8px 20px rgba(0, 86, 179, 0.5);
    }
    /* Responsive tweaks */
    @media (max-width: 576px) {
      .form-container {
        padding: 25px 20px;
      }
      .header-row {
        flex-direction: column;
        gap: 10px;
        text-align: center;
      }
      .form-title {
        font-size: 1.3rem;
      }
      .logo {
        width: 70px;
        height: 70px;
      }
    }
  </style>
</head>
<body>
  <div class="form-container shadow-sm" style="margin-bottom: 75px;">
    <!-- Header with Logo Left and Title Right -->
    <div class="header-row">
      <img src="https://bipard.bihar.gov.in/static/media/logo1.9f844f1ad15da37b22f9.png" alt="Logo" class="logo" />
      <h3 class="form-title">
        2 Days Training Programme for AROS <br />
        Bihar Legislative Assembly Election - 2025
      </h3>
    </div>

    <form method="POST" action="save.php" enctype="multipart/form-data" novalidate>
      <!-- District -->
      <div class="mb-4">
        <label for="district" class="form-label">District</label>
        <select name="district" id="district" class="form-control" required>
          <option value="" disabled selected>Select District</option>
          <?php while($dist = $districts->fetch_assoc()){ ?>
            <option value="<?= htmlspecialchars($dist['district']); ?>"><?= htmlspecialchars($dist['district']); ?></option>
          <?php } ?>
        </select>
        <div class="invalid-feedback">Please select a district.</div>
      </div>

      <!-- AC Name -->
      <div class="mb-4">
        <label for="ac_name" class="form-label">AC Name</label>
        <select name="ac_name" id="ac_name" class="form-control" required>
          <option value="" disabled selected>Select AC Name</option>
        </select>
        <div class="invalid-feedback">Please select an AC Name.</div>
      </div>

      <!-- Designation -->
      <div class="mb-4">
        <label for="designation" class="form-label">Designation</label>
        <select name="designation" id="designation" class="form-control" required>
          <option value="" disabled selected>Select Designation</option>
          <?php while($des = $designations->fetch_assoc()){ ?>
            <option value="<?= htmlspecialchars($des['designation']); ?>"><?= htmlspecialchars($des['designation']); ?></option>
          <?php } ?>
        </select>
        <div class="invalid-feedback">Please select a designation.</div>
      </div>

      <!-- Name -->
      <div class="mb-4">
        <label for="name" class="form-label">Name</label>
        <input type="text" name="name" id="name" class="form-control" required placeholder="Enter your full name" />
        <div class="invalid-feedback">Please enter your name.</div>
      </div>

      <!-- Email -->
      <div class="mb-4">
        <label for="email" class="form-label">Email</label>
        <input type="email" name="email" id="email" class="form-control" required placeholder="example@mail.com" />
        <div class="invalid-feedback">Please enter a valid email address.</div>
      </div>

      <!-- Phone -->
      <div class="mb-4">
        <label for="phone" class="form-label">Phone</label>
        <input type="tel" name="phone" id="phone" class="form-control" pattern="[6-9]{1}[0-9]{9}" 
          title="Enter a valid 10 digit mobile number starting with 6-9" maxlength="10" required placeholder="9876XXXXXX" />
        <div class="invalid-feedback">Please enter a valid 10-digit mobile number starting with 6-9.</div>
      </div>

      <!-- Signature Upload -->
      <div class="mb-4">
        <label for="signature" class="form-label">Signature Upload</label>
        <input type="file" name="signature" id="signature" class="form-control" accept="image/*" required />
        <div class="form-text">Upload your scanned signature image (jpg, png, etc.)</div>
        <div class="invalid-feedback">Please upload your signature.</div>
      </div>

      <!-- Photo Capture + Crop -->
      <div class="mb-4">
        <label for="photoInput" class="form-label">Photo (Capture & Crop)</label>
        <input type="file" id="photoInput" class="form-control" accept="image/*" capture="environment" required />
        <div class="crop-area mt-3 rounded">
          <img id="previewImage" style="display:none;" alt="Preview" />
        </div>
        <canvas id="croppedCanvas" class="preview d-none rounded"></canvas>
        <input type="hidden" name="cropped_photo" id="cropped_photo" />
        <div class="form-text">Capture or upload your photo, then crop it before submitting.</div>
        <div class="invalid-feedback">Please capture and crop your photo.</div>
      </div>

      <div class="text-center mt-4">
        <button type="submit" class="btn btn-primary px-5">Submit</button>
      </div>
    </form>
  </div>



  <!-- JS -->
  <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
  <script src="https://cdnjs.cloudflare.com/ajax/libs/cropperjs/1.5.13/cropper.min.js"></script>
  <script>
    $(document).ready(function () {
      // Load AC Names on District change
      $("#district").change(function () {
        var district = $(this).val();
        if (district != "") {
          $.ajax({
            url: "get_ac_names.php",
            type: "POST",
            data: { district: district },
            success: function (data) {
              $("#ac_name").html(data);
            },
            error: function () {
              $("#ac_name").html('<option value="">Error loading AC Names</option>');
            }
          });
        } else {
          $("#ac_name").html('<option value="">Select AC Name</option>');
        }
      });

      // CropperJS setup
      let cropper;
      $("#photoInput").on("change", function (e) {
        const file = e.target.files[0];
        if (file) {
          const reader = new FileReader();
          reader.onload = function (event) {
            $("#previewImage").attr("src", event.target.result).show();
            if (cropper) cropper.destroy();
            cropper = new Cropper(document.getElementById("previewImage"), {
              aspectRatio: 1,
              viewMode: 1,
              movable: true,
              zoomable: true,
              scalable: true,
              background: false,
              autoCropArea: 1,
              responsive: true,
              cropBoxResizable: true,
              dragMode: 'move',
            });
          };
          reader.readAsDataURL(file);
        }
      });

      // Form validation and submit
      $("form").on("submit", function (e) {
        e.preventDefault();

        // Bootstrap custom validation
        let form = this;
        if (!form.checkValidity()) {
          e.stopPropagation();
          $(form).addClass('was-validated');
          return false;
        }

        if (cropper) {
          const canvas = cropper.getCroppedCanvas({ width: 300, height: 300 });
          if (!canvas) {
            alert("Please crop your photo before submitting.");
            return false;
          }
          $("#croppedCanvas").removeClass("d-none").attr("src", canvas.toDataURL("image/png"));
          $("#cropped_photo").val(canvas.toDataURL("image/png")); // save as hidden input
        } else {
          alert("Please select and crop your photo.");
          return false;
        }

        // Submit the form after setting cropped image
        form.submit();
      });
    });
  </script>
  <footer class="footer text-center">
    © 2025 BIPARD. Designed and Developed By <strong>Codebucket Solutions Private Limited</strong>.
  </footer>

  <style>
    .footer {
      width: 100%;
      padding: 15px 10px;
      background: #f8f9fa;
      border-top: 1px solid #ddd;
      font-size: 0.9rem;
      color: #555;
      text-align: center;
      position: fixed;
      bottom: 0;
      left: 0;
    }
  </style>
</body>

</html>
