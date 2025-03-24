<?php
include 'Tool/aes_gcm_utils.php';
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Password Encryption Tool</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
</head>
<body>
<div class="container mt-5">
    <h2>Password Encryption Tool</h2>
    <form method="POST" action="">
        <div class="mb-3">
            <label for="password" class="form-label">Password</label>
            <input type="text" class="form-control" id="password" name="password" required>
        </div>
        <button type="submit" class="btn btn-primary">Encrypt</button>
    </form>

    <form method="POST" action="">
        <div class="mb-3">
            <label for="dpassword" class="form-label">Encrypted Password</label>
            <input type="text" class="form-control" id="dpassword" name="dpassword" required>
        </div>
        <button type="submit" class="btn btn-primary">Decrypt</button>
    </form>

    <?php
    if ($_SERVER['REQUEST_METHOD'] == 'POST') {
        if (!empty($_POST['password'])) {
            $password = $_POST['password'];
            $encrypted = encryptData('key', $password);
            echo "<div class='mt-4'>";
            echo "<h4>Results:</h4>";
            echo "<p><strong>Encrypted:</strong> $encrypted</p>";
            echo "</div>";
        } elseif (!empty($_POST['dpassword'])) {
            $dpassword = $_POST['dpassword'];
            $decrypted = decryptData('key', $dpassword);
            echo "<div class='mt-4'>";
            echo "<h4>Results:</h4>";
            echo "<p><strong>Decrypted:</strong> $decrypted</p>";
            echo "</div>";
        }
    }

    ?>
</div>
</body>
</html>