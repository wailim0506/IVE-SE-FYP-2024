<?php
include 'databaseConnection.php';
?>

<?php 
    if (isset($_POST['addName']) && isset($_FILES['addModel']) && isset($_FILES['addPreview'])) {
        $sql = "SELECT COUNT(ModelID) AS total FROM model";
        $result = mysqli_query($conn, $sql);
        $row = mysqli_fetch_assoc($result);
        $newID = $row['total'] + 1;
        $newID = "M" . str_pad($newID, 5, "0", STR_PAD_LEFT);

        $uploads_dir = '../uploads/Model/Model';
        $file_name = "";
        $tmp_name = $_FILES['addModel']['tmp_name'][0];
        $file_extension = pathinfo($_FILES['addModel']['name'][0], PATHINFO_EXTENSION);
        $file_name = $newID . "_" . $_POST['addName'] . "." . $file_extension;
        $target_path = "$uploads_dir/$file_name";
        if (move_uploaded_file($tmp_name, $target_path)) {
            echo "<script>console.log('File uploaded successfully!');</script>";
        } else {
            echo "<script>console.log('Failed to upload file!');</script>";
        }

        $uploads_dir = '../uploads/Model/Preview';
        $preview_name = $newID . "_" . $_POST['addName'] . "." . pathinfo($_FILES['addPreview']['name'], PATHINFO_EXTENSION);
        $target_path = "$uploads_dir/$preview_name";
        if (move_uploaded_file($_FILES['addPreview']['tmp_name'], $target_path)) {
            echo "<script>console.log('File uploaded successfully!');</script>";
        } else {
            echo "<script>console.log('Failed to upload file!');</script>";
            echo "<script>console.log('Error: ".print_r($_FILES['addImage']['error'], true)."');</script>";
        }

        $name = mysqli_real_escape_string($conn, $_POST['addName']);
        
        $sql = "INSERT INTO model (ModelID, ModelName, ModelFileName, PreviewImgName) VALUES ('$newID', '$name', '$file_name', '$preview_name')";
        if (mysqli_query($conn, $sql)) {
            echo "<script>console.log('Hot Spot added successfully!');</script>";
            echo "<script>location.href='model.php?alert=addSuccess&id={$newID}';</script>";
        } else {
            echo "<script>console.log('Failed to add tourist place!');</script>";
        }
    }else if(isset($_POST['modelID']) && isset($_POST['editName'])){
        $id = $_POST['modelID'];
        $name = mysqli_real_escape_string($conn, $_POST['editName']);

        // Get current file info
        $sql = "SELECT ModelFileName, PreviewImgName FROM model WHERE ModelID = '$id'";
        $result = mysqli_query($conn, $sql);
        $row = mysqli_fetch_assoc($result);
        $current_model = $row['ModelFileName'];
        $current_preview = $row['PreviewImgName'];

        $model_changed = false;
        $preview_changed = false;
        $file_name = $current_model;
        $preview_name = $current_preview;

        // Handle model file if uploaded
        if (isset($_FILES['editModel']) && $_FILES['editModel']['size'] > 0) {
            $model_changed = true;
            $uploads_dir = '../uploads/Model/Model';
            $tmp_name = $_FILES['editModel']['tmp_name'];
            $file_extension = pathinfo($_FILES['editModel']['name'], PATHINFO_EXTENSION);
            $file_name = $id . "_" . $name . "." . $file_extension;
            $target_path = "$uploads_dir/$file_name";

            // Delete old model file
            $old_model_path = "$uploads_dir/$current_model";
            if (file_exists($old_model_path)) {
                unlink($old_model_path);
            }

            if (!move_uploaded_file($tmp_name, $target_path)) {
                echo "<script>console.log('Failed to upload new model file!');</script>";
                exit;
            }
        }

        // Handle preview image if uploaded
        if (isset($_FILES['editPreview']) && $_FILES['editPreview']['size'] > 0) {
            $preview_changed = true;
            $uploads_dir = '../uploads/Model/Preview';
            $preview_extension = pathinfo($_FILES['editPreview']['name'], PATHINFO_EXTENSION);
            $preview_name = $id . "_" . $name . "." . $preview_extension;
            $target_path = "$uploads_dir/$preview_name";

            // Delete old preview file
            $old_preview_path = "$uploads_dir/$current_preview";
            if (file_exists($old_preview_path)) {
                unlink($old_preview_path);
            }

            if (!move_uploaded_file($_FILES['editPreview']['tmp_name'], $target_path)) {
                echo "<script>console.log('Failed to upload new preview image!');</script>";
                exit;
            }
        }

        // If only the name changed but files remain the same, rename the existing files
        if (!$model_changed) {
            $old_model_path = "../uploads/Model/Model/$current_model";
            $new_model_name = $id . "_" . $name . "." . pathinfo($current_model, PATHINFO_EXTENSION);
            $new_model_path = "../uploads/Model/Model/$new_model_name";
            if (file_exists($old_model_path)) {
                rename($old_model_path, $new_model_path);
                $file_name = $new_model_name;
            }
        }

        if (!$preview_changed) {
            $old_preview_path = "../uploads/Model/Preview/$current_preview";
            $new_preview_name = $id . "_" . $name . "." . pathinfo($current_preview, PATHINFO_EXTENSION);
            $new_preview_path = "../uploads/Model/Preview/$new_preview_name";
            if (file_exists($old_preview_path)) {
                rename($old_preview_path, $new_preview_path);
                $preview_name = $new_preview_name;
            }
        }

        // Update database
        $sql = "UPDATE model SET ModelName = '$name', ModelFileName = '$file_name', PreviewImgName = '$preview_name' WHERE ModelID = '$id'";
        if (mysqli_query($conn, $sql)) {
            echo "<script>location.href='model.php?alert=editSuccess&id={$id}';</script>";
        } else {
            echo "<script>console.log('Failed to update model!');</script>";
        }
    }else if(isset($_GET['del'])){
        $id = $_GET['del'];
        $sql = "SELECT ModelFileName, PreviewImgName FROM model WHERE ModelID = '$id'";
        $result = mysqli_query($conn, $sql);
        $row = mysqli_fetch_assoc($result);
        $uploads_dir = '../uploads/Model/Model';
        $file_path = "$uploads_dir/" . $row['ModelFileName'];
        if (unlink($file_path)) {
            echo "<script>console.log('File deleted successfully!');</script>";
        } else {
            echo "<script>console.log('Failed to delete file!');</script>";
        }

        $uploads_dir = '../uploads/Model/Preview';
        $file_path = "$uploads_dir/" . $row['PreviewImgName'];
        if (unlink($file_path)) {
            echo "<script>console.log('File deleted successfully!');</script>";
        } else {
            echo "<script>console.log('Failed to delete file!');</script>";
        }

        $sql = "DELETE FROM model WHERE ModelID = '$id'";
        if (mysqli_query($conn, $sql)) {
            echo "<script>console.log('Model deleted successfully!');</script>";
        } else {
            echo "<script>console.log('Failed to delete model!');</script>";
        }
        echo "<script>location.href='model.php?alert=delSuccess&id={$id}';</script>";
    }else if(isset($_GET['alert'])){
        $alert = $_GET['alert'];
        $id = $_GET['id'];
        if ($alert == 'editSuccess') {
            echo "<div class='alert alert-success alert-dismissible fade show ms-1 me-1 text-center' role='alert' style='position: fixed; bottom: 0; left: 50%; transform: translateX(-50%); width: 80%; z-index: 100;'>";
            echo "Model {$id} updated successfully!";
        }else if($alert == 'delSuccess'){
            echo "<div class='alert alert-danger alert-dismissible fade show ms-1 me-1 text-center' role='alert' style='position: fixed; bottom: 0; left: 50%; transform: translateX(-50%); width: 80%; z-index: 100;'>";
            echo "Model {$id} deleted successfully!";
        }else if($alert == 'addSuccess'){
            echo "<div class='alert alert-success alert-dismissible fade show ms-1 me-1 text-center' role='alert' style='position: fixed; bottom: 0; left: 50%; transform: translateX(-50%); width: 80%; z-index: 100;'>";
            echo "Model {$id} added successfully!";
        }
        echo  "<button type='button' class='btn-close d-none' data-bs-dismiss='alert' aria-label='Close'></button></div>";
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
    <title>AR Geospatial Management System - Model</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">
    <script src="../js/model.js"></script>
    <link rel="stylesheet" href="../css/styles.css">
    <link rel="stylesheet" href="../css/shared-styles.css">
    <link rel="stylesheet" href="../css/model.css">
    <link rel="icon" type="image/x-icon" href="/favicon.ico">
    <script src="../js/tooltip.js"></script>

</head>

<body>
    <?php include 'components/navbar.php'; ?>

    <div class="main">
        <div class="container">
            <div class="row animated-fade">
                <div class="col-md-12">
                    <div class="card">
                        <div class="card-header d-flex justify-content-between align-items-center">
                            <h5 class="mb-0">Model List</h5>
                            <div class="d-flex align-items-center gap-2">
                                <button class="btn btn-primary btn-sm d-flex align-items-center" data-bs-toggle="modal" data-bs-target="#AddModal">
                                    <i class="material-icons">add</i>Add Model
                                </button>
                                <button class="btn btn-info btn-sm d-flex align-items-center" onclick="location.href='model.php'">
                                    <i class="material-icons">refresh</i>Refresh
                                </button>
                            </div>
                        </div>
                        <div class="card-body">
                            <div class="table-responsive">
                                <table class="table">
                                    <thead>
                                        <tr>
                                            <th class="text-center" style="width: 15%">Model ID</th>
                                            <th class="text-center" style="width: 20%">Model Name</th>
                                            <th class="text-center" style="width: 25%">Preview</th>
                                            <th class="text-center" style="width: 40%">Actions</th>
                                        </tr>
                                    </thead>
                                    <tbody id="modelList">
                                        <?php
                                            $sql = "SELECT * FROM model";
                                            $result = mysqli_query($conn, $sql);
                                            if (mysqli_num_rows($result) > 0) {
                                                while ($row = mysqli_fetch_assoc($result)) {
                                                    echo "<tr>";
                                                    echo "<td class='id align-middle text-center'>" . $row['ModelID'] . "</td>";
                                                    echo "<td class='align-middle text-center name'>" . $row['ModelName'] . "</td>";
                                                    echo "<td class='preview text-center'><img style='height: 90px' src='../uploads/Model/Preview/" . $row['PreviewImgName'] . "'></td>";
                                                    echo "<td class='align-middle text-center'>";
                                                    echo "<div class='action-buttons'>";
                                                    echo "<button class='btn btn-warning btn-sm editBtn' data-bs-toggle='modal' data-bs-target='#EditModal'>Edit<i class='material-icons'>edit</i></button>";
                                                    echo "<button class='btn btn-danger btn-sm delBtn'>Delete<i class='material-icons'>delete</i></button>";
                                                    echo "</div>";
                                                    echo "</td>";
                                                    echo "</tr>";
                                                }
                                            } else {
                                                echo "<tr><td colspan='4' class='text-center'>No models found</td></tr>";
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

    <div class="modal fade" id="AddModal">
        <div class="modal-dialog modal-lg modal-dialog-centered">
            <div class="modal-content">

                <!-- Modal Header -->
                <div class="modal-header">
                    <h4 class="modal-title">Add Model</h4>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>

                <!-- Modal body -->
                <div class="modal-body">
                    <div class="col-md-12">
                        <div class="">
                            <div class="card-body">
                                <form id="addModelForm" enctype="multipart/form-data" method="post" action="model.php"> 
                                    <div class="mb-3">
                                        <label for="addName" class="form-label">Model Name</label>
                                        <input type="text" step="any" class="form-control" id="addName" name="addName"
                                            required>
                                    </div>
                                    <div class="mb-3">
                                        <label for="addModel" class="form-label">Model File (USDZ, GLTF, GLB, FBX, OBJ or DAE)</label>
                                        <input type="file" class="form-control" id="addModel" name="addModel[]" required accept=".usdz, .gltf, .glb, .fbx, .obj, .dae">
                                    </div>
                                    <div id="addModelFileNames" class="mt-2"></div>
                                    <div class="mb-3">
                                        <label for="addPreview" class="form-label">Preview Image (JPEG, JPG, PNG or SVG)</label>
                                        <input type="file" class="form-control" id="addPreview" name="addPreview"
                                            required accept=".jpeg,.jpg,.png,.svg">
                                    </div>
                                    <div id="addImageFileNames" class="mt-2"></div>
                                    <div class="d-flex justify-content-end">
                                        <button type="submit" class="btn btn-primary">Add Model</button>
                                    </div>
                                </form>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <div class="modal fade" id="EditModal">
        <div class="modal-dialog modal-lg modal-dialog-centered">
            <div class="modal-content">

                <!-- Modal Header -->
                <div class="modal-header">
                    <h4 class="modal-title">Edit Model</h4>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>

                <!-- Modal body -->
                <div class="modal-body">
                    <div class="col-md-12">
                        <div class="">
                            <div class="card-body">
                                <form id="editModelForm" enctype="multipart/form-data" method="post" action="model.php">
                                    <div class="mb-3">
                                        <label for="modelID" class="form-label">Model ID</label>
                                        <input type="text" class="form-control" id="modelID" readonly
                                            data-bs-toggle="tooltip" title="Read Only" name="modelID" style='background-color:#f0f0f0'>
                                    </div>
                                    <div class="mb-3">
                                        <label for="editName" class="form-label">Model Name</label>
                                        <input type="text" step="any" class="form-control" id="editName" name="editName"
                                            required>
                                    </div>
                                    <div class="mb-3">
                                        <label for="editModel" class="form-label">Model File (Optional - USDZ, GLTF, GLB, FBX, OBJ or DAE)</label>
                                        <input type="file" class="form-control" id="editModel" name="editModel" accept=".usdz, .gltf, .glb, .fbx, .obj, .dae">
                                        <small class="form-text text-muted">Leave empty to keep the existing model file</small>
                                    </div>
                                    <div id="editModelFileNames" class="mt-2"></div>
                                    <div class="mb-3">
                                        <label for="editPreview" class="form-label">Preview Image (Optional - JPEG, JPG, PNG or SVG)</label>
                                        <input type="file" class="form-control" id="editPreview" name="editPreview" accept=".jpeg,.jpg,.png,.svg">
                                        <small class="form-text text-muted">Leave empty to keep the existing preview image</small>
                                    </div>
                                    </div>
                                    <div id="editImageFileNames" class="mt-2"></div>
                                    <div class="d-flex justify-content-end">
                                        <button type="submit" class="btn btn-primary">Save Changes</button>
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


    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
</body>

</html>