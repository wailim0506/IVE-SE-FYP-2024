<?php
// Start session at the beginning
session_start();

global $conn;
include 'databaseConnection.php';
include 'aes_gcm_utils.php';

// Check if user is logged in
if (!isset($_SESSION['uname']) || empty($_SESSION['uname'])) {
    header('Location: ../index.php');
    exit();
}

if (isset($_POST['action'])) {
    $action = $_POST['action'];
    if ($action == 'updatePassword') {
        $currentPassword = $_POST['currentPassword'];
        $newPassword = $_POST['newPassword'];
        $confirmPassword = $_POST['confirmPassword'];
        $username = $_SESSION['uname'];

        $sql = "SELECT Password FROM admin WHERE UserName = ?";
        $stmt = $conn->prepare($sql);
        $stmt->bind_param('s', $username);
        $stmt->execute();
        $result = $stmt->get_result();
        
        if ($result->num_rows > 0) {
            $row = $result->fetch_assoc();
            $password = $row['Password'];

            if (decryptData('key', $password) === $currentPassword) {
                if ($newPassword === $confirmPassword) {
                    $hashedPassword = encryptData('key', $newPassword);
                    $updateSql = "UPDATE admin SET Password = ? WHERE UserName = ?";
                    $updateStmt = $conn->prepare($updateSql);
                    $updateStmt->bind_param('ss', $hashedPassword, $username);
                    $updateStmt->execute();
                    header('Location: accountSetting.php?alert=success');
                    exit();
                } else {
                    header('Location: accountSetting.php?alert=error&type=match');
                    exit();
                }
            } else {
                header('Location: accountSetting.php?alert=error&type=current');
                exit();
            }
        } else {
            header('Location: accountSetting.php?alert=error&type=user');
            exit();
        }
    } else if ($action == 'addAdmin') {
        $newAdminUsername = $_POST['newAdminUsername'];
        $adminEmail = $_POST['adminEmail'];
        $adminPassword = $_POST['adminPassword'];
        $confirmAdminPassword = $_POST['confirmAdminPassword'];
        
        if ($adminPassword === $confirmAdminPassword) {
            // Check if username already exists
            $checkSql = "SELECT * FROM admin WHERE UserName = ? OR Email = ?";
            $checkStmt = $conn->prepare($checkSql);
            $checkStmt->bind_param('ss', $newAdminUsername, $adminEmail);
            $checkStmt->execute();
            $checkResult = $checkStmt->get_result();
            
            if ($checkResult->num_rows == 0) {
                // Get the next AdminID
                $idSql = "SELECT AdminID FROM admin ORDER BY AdminID DESC LIMIT 1";
                $idResult = $conn->query($idSql);
                
                if ($idResult->num_rows > 0) {
                    $lastId = $idResult->fetch_assoc()['AdminID'];
                    $numPart = intval(substr($lastId, 1));
                    $nextId = 'A' . str_pad($numPart + 1, 5, '0', STR_PAD_LEFT);
                } else {
                    $nextId = 'A00001';
                }
                
                $hashedPassword = encryptData('key', $adminPassword);
                $addSql = "INSERT INTO admin (AdminID, UserName, Email, Password) VALUES (?, ?, ?, ?)";
                $addStmt = $conn->prepare($addSql);
                $addStmt->bind_param('ssss', $nextId, $newAdminUsername, $adminEmail, $hashedPassword);
                $addStmt->execute();
                header('Location: accountSetting.php?alert=success&type=adminadded');
                exit();
            } else {
                header('Location: accountSetting.php?alert=error&type=userexists');
                exit();
            }
        } else {
            header('Location: accountSetting.php?alert=error&type=match');
            exit();
        }
    }
}

// Handle alerts
if (isset($_GET['alert'])) {
    $alert = $_GET['alert'];
    if ($alert == 'success') {
        echo "<div class='alert alert-success alert-dismissible fade show ms-1 me-1 text-center' role='alert' style='position: fixed; bottom: 0; left: 50%; transform: translateX(-50%); width: 80%; z-index: 100;'>";
        $type = isset($_GET['type']) ? $_GET['type'] : '';
        if ($type == 'adminadded') {
            echo "New admin account created successfully!";
        } else {
            echo "Password updated successfully!";
        }
        echo "<button type='button' class='btn-close d-none' data-bs-dismiss='alert' aria-label='Close'></button></div>";
    } else if ($alert == 'error') {
        $type = $_GET['type'];
        echo "<div class='alert alert-danger alert-dismissible fade show ms-1 me-1 text-center' role='alert' style='position: fixed; bottom: 0; left: 50%; transform: translateX(-50%); width: 80%; z-index: 100;'>";
        if ($type == 'current') {
            echo "Current password is incorrect!";
        } else if ($type == 'match') {
            echo "New passwords do not match!";
        } else if ($type == 'userexists') {
            echo "Username already exists!";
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
                        <button class="nav-link" data-bs-toggle="pill" data-bs-target="#addAdmin">Add Admin Account</button>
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

                    <!-- Add Admin Tab -->
                    <div class="tab-pane fade" id="addAdmin">
                        <div class="settings-card">
                            <h4 class="mb-4">Add New Admin Account</h4>
                            <form method="POST" action="accountSetting.php" onsubmit="return validateAdminForm()">
                                <input type="hidden" name="action" value="addAdmin">
                                <div class="mb-3">
                                    <label for="newAdminUsername" class="form-label">Username</label>
                                    <input type="text" class="form-control" id="newAdminUsername" name="newAdminUsername" required>
                                </div>
                                <div class="mb-3">
                                    <label for="adminEmail" class="form-label">Email</label>
                                    <input type="email" class="form-control" id="adminEmail" name="adminEmail" required>
                                </div>
                                <div class="mb-3">
                                    <label for="adminPassword" class="form-label">Password</label>
                                    <div class="input-group">
                                        <input type="password" class="form-control" id="adminPassword" name="adminPassword" required>
                                        <span class="input-group-text password-toggle" onclick="togglePassword('adminPassword')">
                                            <i class="material-icons">visibility_off</i>
                                        </span>
                                    </div>
                                </div>
                                <div class="mb-4">
                                    <label for="confirmAdminPassword" class="form-label">Confirm Password</label>
                                    <div class="input-group">
                                        <input type="password" class="form-control" id="confirmAdminPassword" name="confirmAdminPassword" required>
                                        <span class="input-group-text password-toggle" onclick="togglePassword('confirmAdminPassword')">
                                            <i class="material-icons">visibility_off</i>
                                        </span>
                                    </div>
                                </div>
                                <div class="d-grid">
                                    <button type="submit" class="btn btn-primary">Create Admin Account</button>
                                </div>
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

function validateAdminForm() {
    const adminPassword = document.getElementById('adminPassword').value;
    const confirmAdminPassword = document.getElementById('confirmAdminPassword').value;
    const adminEmail = document.getElementById('adminEmail').value;
    
    // Email validation
    const emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    if (!emailPattern.test(adminEmail)) {
        alert('Please enter a valid email address!');
        return false;
    }
    
    if (adminPassword !== confirmAdminPassword) {
        alert('Passwords do not match!');
        return false;
    }
    
    if (adminPassword.length < 6) {
        alert('Password must be at least 6 characters long!');
        return false;
    }
    
    return true;
}
</script>

</body>
</html>
