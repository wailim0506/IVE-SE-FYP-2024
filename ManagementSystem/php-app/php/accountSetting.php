<?php
global $conn;
include 'databaseConnection.php';
include 'aes_gcm_utils.php';

// Handle form submissions
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    if (isset($_POST['action'])) {
        switch ($_POST['action']) {
            case 'updatePassword':
                handlePasswordUpdate();
                break;
            case 'updatePreferences':
                handlePreferencesUpdate();
                break;
        }
    }
}

// Get current user settings
// $username = 'admin';
// $sql = "SELECT * FROM admin WHERE UserName = ?";
// $stmt = $conn->prepare($sql);
// $stmt->bind_param("s", $username);
// $stmt->execute();
// $user = $stmt->get_result()->fetch_assoc();

// Handle alerts
if (isset($_GET['alert'])) {
    $alert = $_GET['alert'];
    if ($alert == 'success') {
        echo "<div class='alert alert-success alert-dismissible fade show ms-1 me-1 text-center' role='alert' style='position: fixed; bottom: 0; left: 50%; transform: translateX(-50%); width: 80%; z-index: 100;'>";
        echo "Password updated successfully!";
        echo "<button type='button' class='btn-close d-none' data-bs-dismiss='alert' aria-label='Close'></button></div>";
    } else if ($alert == 'error') {
        $type = $_GET['type'];
        echo "<div class='alert alert-danger alert-dismissible fade show ms-1 me-1 text-center' role='alert' style='position: fixed; bottom: 0; left: 50%; transform: translateX(-50%); width: 80%; z-index: 100;'>";
        if ($type == 'current') {
            echo "Current password is incorrect!";
        } else if ($type == 'match') {
            echo "New passwords do not match!";
        } else {
            echo "Error updating password!";
        }
        echo "<button type='button' class='btn-close d-none' data-bs-dismiss='alert' aria-label='Close'></button></div>";
    }
    echo "<script>
            setTimeout(function() {
                document.querySelector('.alert').classList.remove('show');
            }, 1500);
        </script>";
}
?>

<!DOCTYPE html>
<html id="html" lang="en" data-bs-theme="light">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>AR Geospatial Management System - Account Settings</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">
    <link rel="stylesheet" href="../css/styles.css">
    <link rel="stylesheet" href="../css/shared-styles.css">
    <link rel="icon" type="image/x-icon" href="/favicon.ico">
    <style>
        .settings-card {
            background: rgba(255, 255, 255, 0.9);
            backdrop-filter: blur(10px);
            border-radius: 15px;
            padding: 2rem;
            box-shadow: 0 8px 32px 0 rgba(31, 38, 135, 0.17);
            border: 1px solid rgba(255, 255, 255, 0.18);
            margin-top: 2rem;
        }
        .nav-pills .nav-link.active {
            background-color: #0d6efd;
            color: white;
        }
        .nav-pills .nav-link {
            color: #0d6efd;
        }
    </style>
</head>

<body>
<?php include 'components/navbar.php'; ?>

<div class="main">
    <div class="container">
        <div class="row animated-fade">
            <div class="col-md-3">
                <div class="settings-card">
                    <div class="nav flex-column nav-pills" role="tablist">
                        <button class="nav-link active" data-bs-toggle="pill" data-bs-target="#security">Change Password</button>
                        <button class="nav-link" data-bs-toggle="pill" data-bs-target="#preferences">Preferences</button>
                    </div>
                </div>
            </div>
            
            <div class="col-md-9">
                <div class="tab-content">
                    <!-- Security Tab -->
                    <div class="tab-pane fade show active" id="security">
                        <div class="settings-card">
                            <h4 class="mb-4">Change Password</h4>
                            <form id="passwordForm" method="POST" action="accountSetting.php" onsubmit="return validateForm()">
                                <input type="hidden" name="action" value="updatePassword">
                                <div class="mb-3">
                                    <label for="currentPassword" class="form-label">Current Password</label>
                                    <div class="input-group">
                                        <input type="password" class="form-control" id="currentPassword" name="currentPassword" required>
                                        <span class="input-group-text password-toggle" onclick="togglePassword('currentPassword')">
                                            <i class="material-icons">visibility_off</i>
                                        </span>
                                    </div>
                                </div>
                                <div class="mb-3">
                                    <label for="newPassword" class="form-label">New Password</label>
                                    <div class="input-group">
                                        <input type="password" class="form-control" id="newPassword" name="newPassword" required>
                                        <span class="input-group-text password-toggle" onclick="togglePassword('newPassword')">
                                            <i class="material-icons">visibility_off</i>
                                        </span>
                                    </div>
                                </div>
                                <div class="mb-4">
                                    <label for="confirmPassword" class="form-label">Confirm New Password</label>
                                    <div class="input-group">
                                        <input type="password" class="form-control" id="confirmPassword" name="confirmPassword" required>
                                        <span class="input-group-text password-toggle" onclick="togglePassword('confirmPassword')">
                                            <i class="material-icons">visibility_off</i>
                                        </span>
                                    </div>
                                </div>
                                <div class="d-grid">
                                    <button type="submit" class="btn btn-primary">Update Password</button>
                                </div>
                            </form>
                        </div>
                    </div>

                    <!-- Preferences Tab -->
                    <div class="tab-pane fade" id="preferences">
                        <div class="settings-card">
                            <h4 class="mb-4">Preferences</h4>
                            <form method="POST" action="accountSetting.php">
                                <input type="hidden" name="action" value="updatePreferences">
                                <div class="mb-3">
                                    <label class="form-label">Theme</label>
                                    <select class="form-select" name="theme" onchange="setTheme(this.value)">
                                        <option value="light">Light</option>
                                        <option value="dark">Dark</option>
                                    </select>
                                </div>
                                <!-- <button type="submit" class="btn btn-primary">Save Preferences</button> -->
                            </form>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<?php include 'components/footer.php'; ?>

<script>
function togglePassword(inputId) {
    const input = document.getElementById(inputId);
    const icon = input.nextElementSibling.querySelector('i');
    
    if (input.type === 'password') {
        input.type = 'text';
        icon.textContent = 'visibility';
    } else {
        input.type = 'password';
        icon.textContent = 'visibility_off';
    }
}

function validateForm() {
    const newPassword = document.getElementById('newPassword').value;
    const confirmPassword = document.getElementById('confirmPassword').value;
    
    if (newPassword !== confirmPassword) {
        alert('New passwords do not match!');
        return false;
    }
    
    if (newPassword.length < 6) {
        alert('Password must be at least 6 characters long!');
        return false;
    }
    
    return true;
}

// Theme switching with persistence
function setTheme(theme) {
    const html = document.getElementById('html');
    html.setAttribute('data-bs-theme', theme);
    localStorage.setItem('theme', theme);
}

// Initialize theme
document.addEventListener('DOMContentLoaded', function() {
    const savedTheme = localStorage.getItem('theme') || 'light';
    setTheme(savedTheme);
    document.querySelector('select[name="theme"]').value = savedTheme;
});
</script>

</body>
</html>
