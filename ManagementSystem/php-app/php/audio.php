<?php
global $conn;
include 'databaseConnection.php';
include 'controllers/audioController.php';
require_once '../vendor/james-heinrich/getid3/getid3/getid3.php'; //Library to get audio file information https://github.com/JamesHeinrich/getID3
// Check if user is logged in
session_start();
if (!isset($_SESSION['uname']) || empty($_SESSION['uname'])) {
    header('Location: ../index.php');
    exit();
}

$audioController = new controllers\audioController($conn);
?>

<?php
if (isset($_POST['audioTitle']) && isset($_FILES['audioFile'])) {
    $newID = $audioController->getNewAudioID();
    $audioController->addAudio($newID, $_FILES['audioFile']['tmp_name'], $_FILES['audioFile']['name'], $_POST['audioTitle'], $_POST['audioDescription']);
} else if (isset($_POST['editAudioID']) && isset($_POST['editAudioTitle'])) {
    $id = $_POST['editAudioID'];
    $title = mysqli_real_escape_string($conn, $_POST['editAudioTitle']);

    // Check if new audio file is uploaded
    if (isset($_FILES['editAudioFile']) && $_FILES['editAudioFile']['size'] > 0) {
        $audioController->editAudioNew($id, $title, $_FILES['editAudioFile']['tmp_name'], $_FILES['editAudioFile']['name'], $_POST['editAudioDescription']);
    } else {
        // Just rename the existing file
        $audioController->renameAudio($id, $title, $_POST['editAudioDescription']);
    }
} // Add this delete handler section
else if (isset($_GET['del'])) {
    $id = $_GET['del'];
    $audioController->delAudio($id);
} else if (isset($_GET['alert'])) {
    $alert = $_GET['alert'];
    $id = $_GET['id'];

    if ($alert == 'delSuccess') {
        echo "<div class='alert alert-danger alert-dismissible fade show ms-1 me-1 text-center' role='alert' 
              style='position: fixed; bottom: 0; left: 50%; transform: translateX(-50%); width: 80%; z-index: 100;'>";
        echo "Audio {$id} deleted successfully!";
        echo "<button type='button' class='btn-close d-none' data-bs-dismiss='alert' aria-label='Close'></button></div>";
        echo "<script>
                setTimeout(function() {
                    document.querySelector('.alert').classList.remove('show');
                }, 1500);
            </script>";
    } // Add this case to your existing alert handler
    else if ($alert == 'editSuccess') {
        echo "<div class='alert alert-success alert-dismissible fade show ms-1 me-1 text-center' role='alert' 
              style='position: fixed; bottom: 0; left: 50%; transform: translateX(-50%); width: 80%; z-index: 100;'>";
        echo "Audio {$id} updated successfully!";
        echo "<button type='button' class='btn-close d-none' data-bs-dismiss='alert' aria-label='Close'></button></div>";
        echo "<script>
                setTimeout(function() {
                    document.querySelector('.alert').classList.remove('show');
                }, 1500);
            </script>";
    }
}
?>

<!DOCTYPE html>
<html id="html" lang="en" data-bs-theme="light">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>AR Geospatial Management System - Audio</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">
    <link rel="stylesheet" href="../css/styles.css">
    <link rel="stylesheet" href="../css/shared-styles.css">
    <link rel="icon" type="image/x-icon" href="/favicon.ico">
    <script src="../js/audio.js"></script>
    <script src="../js/tooltip.js"></script>
</head>
<body>
<?php include 'components/header.php'; ?>
<?php include 'components/navbar.php'; ?>

<div class="main">
    <div class="container mt-4">
        <div class="row animated-fade">
            <div class="col-md-12">
                <div class="card">
                    <div class="card-header d-flex justify-content-between align-items-center">
                        <h5 class="mb-0">Audio Management</h5>
                        <div class="d-flex">
                            <select class="form-select form-select-sm me-2" id="audioFilter" style="width: 106px;">
                                <option value="all" selected>All</option>
                                <option value="active">Active</option>
                                <option value="deleted">Deleted</option>
                            </select>
                            <button class="btn btn-primary btn-sm d-flex align-items-center" data-bs-toggle="modal"
                                    data-bs-target="#AddAudioModal">
                                Add Audio<i class='material-icons ms-1' style='font-size:inherit'>add</i>
                            </button>
                            <button class="btn btn-sm ms-2 text-light d-flex align-items-center"
                                    onclick="location.href='audio.php'" style="background-color:teal">
                                Refresh<i class='material-icons ms-1' style='font-size:inherit'>refresh</i>
                            </button>
                        </div>
                    </div>
                    <div class="card-body">
                        <div class="table-responsive">
                            <table class="table table-striped">
                                <thead>
                                <tr>
                                    <th class="text-center">Audio ID</th>
                                    <th class="text-center">Title</th>
                                    <th class="text-center">Duration</th>
                                    <!--                                    <th class="text-center">Upload Date</th>-->
                                    <th class="text-center">Size</th>
                                    <th class="text-center">Description</th>
                                    <th class="text-center">Actions</th>
                                </tr>
                                </thead>
                                <tbody id="audioList">
                                <?php
                                $audioController->displayAudio();
                                ?>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Add Audio Modal -->
<div class="modal fade" id="AddAudioModal">
    <div class="modal-dialog modal-lg modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header">
                <h4 class="modal-title">Add New Audio</h4>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <form id="audioForm" method="POST" action="audio.php" enctype="multipart/form-data">
                    <div class="mb-3">
                        <label for="audioTitle" class="form-label">Audio Title</label>
                        <input type="text" class="form-control" id="audioTitle" name="audioTitle" required>
                    </div>
                    <div class="mb-3">
                        <label for="audioFile" class="form-label">Audio File (MP3, WAV)</label>
                        <input type="file" class="form-control" id="audioFile" name="audioFile" accept=".mp3,.wav"
                               required>
                    </div>
                    <div class="mb-3">
                        <label for="audioDescription" class="form-label">Description</label>
                        <textarea class="form-control" id="audioDescription" name="audioDescription"
                                  rows="3"></textarea>
                    </div>
                    <div class="d-flex justify-content-end">
                        <button type="submit" class="btn btn-primary">Upload Audio</button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

<!-- Edit Audio Modal -->
<div class="modal fade" id="EditAudioModal">
    <div class="modal-dialog modal-lg modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header">
                <h4 class="modal-title">Edit Audio</h4>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <form id="editAudioForm" method="POST" action="audio.php" enctype="multipart/form-data">
                    <div class="mb-3">
                        <label for="editAudioID" class="form-label">Audio ID</label>
                        <input style='background-color:#f0f0f0' type="text" class="form-control" id="editAudioID"
                               name="editAudioID" readonly data-bs-toggle="tooltip" title="Read Only">
                    </div>
                    <div class="mb-3">
                        <label for="editAudioTitle" class="form-label">Audio Title</label>
                        <input type="text" class="form-control" id="editAudioTitle" name="editAudioTitle" required>
                    </div>
                    <div class="mb-3">
                        <label for="editAudioFile" class="form-label">Audio File (Optional, MP3, WAV)</label>
                        <input type="file" class="form-control" id="editAudioFile" name="editAudioFile"
                               accept=".mp3,.wav">
                        <small class="form-text text-muted">Leave empty to keep the existing audio file</small>
                    </div>
                    <div class="mb-3">
                        <label for="editAudioDescription" class="form-label">Description</label>
                        <textarea class="form-control" id="editAudioDescription" name="editAudioDescription"
                                  rows="3"></textarea>
                    </div>
                    <div class="d-flex justify-content-end">
                        <button type="submit" class="btn btn-primary">Save Changes</button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

<!-- Audio Player Modal -->
<div class="modal fade" id="AudioPlayerModal">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header">
                <h4 class="modal-title">Audio Player</h4>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body text-center">
                <audio id="audioPlayer" controls style="width: 100%;">
                    Your browser does not support the audio element.
                </audio>
            </div>
        </div>
    </div>
</div>

<?php include 'components/footer.php'; ?>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>