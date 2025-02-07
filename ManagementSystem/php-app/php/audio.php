<?php
include 'databaseConnection.php';
require_once '../vendor/james-heinrich/getid3/getid3/getid3.php'; //Library to get audio file information https://github.com/JamesHeinrich/getID3

if (isset($_POST['audioTitle']) && isset($_FILES['audioFile'])) {
    $sql = "SELECT COUNT(AudioID) AS total FROM audio";
    $result = mysqli_query($conn, $sql);
    $row = mysqli_fetch_assoc($result);
    $newID = $row['total'] + 1;
    $newID = "A" . str_pad($newID, 5, "0", STR_PAD_LEFT);

    $uploads_dir = '../uploads/Audio';
    $tmp_name = $_FILES['audioFile']['tmp_name'];
    $file_extension = pathinfo($_FILES['audioFile']['name'], PATHINFO_EXTENSION);
    $file_name = $newID . "_" . $_POST['audioTitle'] . "." . $file_extension;
    $target_path = "$uploads_dir/$file_name";
    
    if (move_uploaded_file($tmp_name, $target_path)) {
        // Initialize getID3 class
        $getID3 = new getID3();
        
        // Analyze file
        $fileInfo = $getID3->analyze($target_path);
        
        // Get duration in seconds
        $duration = isset($fileInfo['playtime_seconds']) ? round($fileInfo['playtime_seconds']) : 0;
        
        $title = mysqli_real_escape_string($conn, $_POST['audioTitle']);
        $fileSize = filesize($target_path);
        
        $sql = "INSERT INTO audio (AudioID, Title, FileName, FileSize, Duration, UploadDate) 
                VALUES ('$newID', '$title', '$file_name', '$fileSize', '$duration', NOW())";
        
        if (mysqli_query($conn, $sql)) {
            echo "<script>location.href='audio.php?alert=addSuccess&id={$newID}';</script>";
        }
    }
} 
// Add edit handler section
else if(isset($_POST['editAudioID']) && isset($_POST['editAudioTitle'])) {
    $id = $_POST['editAudioID'];
    $title = mysqli_real_escape_string($conn, $_POST['editAudioTitle']);
    
    // Get current file info
    $sql = "SELECT FileName FROM audio WHERE AudioID = '$id'";
    $result = mysqli_query($conn, $sql);
    $row = mysqli_fetch_assoc($result);
    $old_file = '../uploads/Audio/' . $row['FileName'];
    $file_extension = pathinfo($old_file, PATHINFO_EXTENSION);
    
    // Check if new audio file is uploaded
    if(isset($_FILES['editAudioFile']) && $_FILES['editAudioFile']['size'] > 0) {
        // Delete old file
        if (file_exists($old_file)) {
            unlink($old_file);
        }
        
        // Upload new file
        $uploads_dir = '../uploads/Audio';
        $tmp_name = $_FILES['editAudioFile']['tmp_name'];
        $file_extension = pathinfo($_FILES['editAudioFile']['name'], PATHINFO_EXTENSION);
        $file_name = $id . "_" . $title . "." . $file_extension;
        $target_path = "$uploads_dir/$file_name";
        
        if (move_uploaded_file($tmp_name, $target_path)) {
            // Get new file details using getID3
            $getID3 = new getID3();
            $fileInfo = $getID3->analyze($target_path);
            $duration = isset($fileInfo['playtime_seconds']) ? round($fileInfo['playtime_seconds']) : 0;
            $fileSize = filesize($target_path);
            
            // Update database with new file info
            $sql = "UPDATE audio SET 
                    Title = '$title',
                    FileName = '$file_name',
                    FileSize = '$fileSize',
                    Duration = '$duration'
                    WHERE AudioID = '$id'";
        }
    } else {
        // Just rename the existing file
        $new_file_name = $id . "_" . $title . "." . $file_extension;
        $new_file_path = '../uploads/Audio/' . $new_file_name;
        
        if (rename($old_file, $new_file_path)) {
            // Update database with new filename
            $sql = "UPDATE audio SET 
                    Title = '$title',
                    FileName = '$new_file_name'
                    WHERE AudioID = '$id'";
        } else {
            echo "<script>console.log('Failed to rename audio file!');</script>";
        }
    }
    
    if (mysqli_query($conn, $sql)) {
        echo "<script>location.href='audio.php?alert=editSuccess&id={$id}';</script>";
    } else {
        echo "<script>console.log('Failed to update audio!');</script>";
    }
}
// Add this delete handler section
else if(isset($_GET['del'])) {
    $id = $_GET['del'];
    
    // Get file name before deleting record
    $sql = "SELECT FileName FROM audio WHERE AudioID = '$id'";
    $result = mysqli_query($conn, $sql);
    $row = mysqli_fetch_assoc($result);
    
    // Delete physical file
    $uploads_dir = '../uploads/Audio';
    $file_path = "$uploads_dir/" . $row['FileName'];
    if (file_exists($file_path)) {
        if (unlink($file_path)) {
            echo "<script>console.log('Audio file deleted successfully!');</script>";
        } else {
            echo "<script>console.log('Failed to delete audio file!');</script>";
        }
    }
    
    // Delete database record
    $sql = "DELETE FROM audio WHERE AudioID = '$id'";
    if (mysqli_query($conn, $sql)) {
        echo "<script>location.href='audio.php?alert=delSuccess&id={$id}';</script>";
    } else {
        echo "<script>console.log('Failed to delete audio record!');</script>";
    }
}
// Add this to your existing alert handler section
else if(isset($_GET['alert'])) {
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
    }
    // Add this case to your existing alert handler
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

// Get audio list for display
$sql = "SELECT * FROM audio ";
$result = mysqli_query($conn, $sql);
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
                                <button class="btn btn-primary btn-sm d-flex align-items-center" data-bs-toggle="modal" data-bs-target="#AddAudioModal">
                                    Add Audio<i class='material-icons ms-1' style='font-size:inherit'>add</i>
                                </button>
                                <button class="btn btn-sm ms-2 text-light d-flex align-items-center" onclick="location.href='audio.php'" style="background-color:teal">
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
                                            <th class="text-center">Upload Date</th>
                                            <th class="text-center">Size</th>
                                            <th class="text-center">Actions</th>
                                        </tr>
                                    </thead>
                                    <tbody id="audioList">
                                        <?php
                                        if (mysqli_num_rows($result) > 0) {
                                            while ($row = mysqli_fetch_assoc($result)) {
                                                $duration = gmdate("i:s", $row['Duration']);
                                                $size = number_format($row['FileSize'] / (1024 * 1024), 2) . ' MB';
                                                $uploadDate = date('Y-m-d', strtotime($row['UploadDate']));
                                                
                                                echo "<tr class='align-middle'>";
                                                echo "<td class='text-center'>" . $row['AudioID'] . "</td>";
                                                echo "<td class='text-center'>" . $row['Title'] . "</td>";
                                                echo "<td class='text-center'>" . $duration . "</td>";
                                                echo "<td class='text-center'>" . $uploadDate . "</td>";
                                                echo "<td class='text-center'>" . $size . "</td>";
                                                echo "<td class='text-center'>
                                                        <div class='action-buttons'>
                                                            <button class='btn btn-info btn-sm playBtn' data-file='" . $row['FileName'] . "'>
                                                                Play<i class='material-icons'>play_arrow</i>
                                                            </button>
                                                            <button class='btn btn-warning btn-sm editBtn' data-bs-toggle='modal' data-bs-target='#EditAudioModal'>
                                                                Edit<i class='material-icons'>edit</i>
                                                            </button>
                                                            <button class='btn btn-danger btn-sm delBtn'>
                                                                Delete<i class='material-icons'>delete</i>
                                                            </button>
                                                        </div>
                                                      </td>";
                                                echo "</tr>";
                                            }
                                        } else {
                                            echo "<tr><td colspan='6' class='text-center'>No audio files found</td></tr>";
                                        }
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
                            <input type="file" class="form-control" id="audioFile" name="audioFile" accept=".mp3,.wav" required>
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
                            <input style='background-color:#f0f0f0' type="text" class="form-control" id="editAudioID" name="editAudioID" readonly data-bs-toggle="tooltip" title="Read Only">
                        </div>
                        <div class="mb-3">
                            <label for="editAudioTitle" class="form-label">Audio Title</label>
                            <input type="text" class="form-control" id="editAudioTitle" name="editAudioTitle" required>
                        </div>
                        <div class="mb-3">
                            <label for="editAudioFile" class="form-label">Audio File (Optional, MP3, WAV)</label>
                            <input type="file" class="form-control" id="editAudioFile" name="editAudioFile" accept=".mp3,.wav">
                            <small class="form-text text-muted">Leave empty to keep the existing audio file</small>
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