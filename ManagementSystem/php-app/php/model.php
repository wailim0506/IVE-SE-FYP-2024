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
    }else if(isset($_POST['modelID']) && isset($_POST['editName']) && isset($_FILES['editModel']) && isset($_FILES['editPreview'])){
        $id = $_POST['modelID'];
        $name = mysqli_real_escape_string($conn, $_POST['editName']);

        $uploads_dir = '../uploads/Model/Model';
        $file_name = "";
        $tmp_name = $_FILES['editModel']['tmp_name'];
        $file_extension = pathinfo($_FILES['editModel']['name'], PATHINFO_EXTENSION);
        $file_name = $id . "_" . $name . "." . $file_extension;
        $target_path = "$uploads_dir/$file_name";
        if (move_uploaded_file($tmp_name, $target_path)) {
            echo "<script>console.log('File uploaded successfully!');</script>";
        } else {
            echo "<script>console.log('Failed to upload file!');</script>";
        }

        $uploads_dir = '../uploads/Model/Preview';
        $preview_name = $id . "_" . $name . "." . pathinfo($_FILES['editPreview']['name'], PATHINFO_EXTENSION);
        $target_path = "$uploads_dir/$preview_name";
        if (move_uploaded_file($_FILES['editPreview']['tmp_name'], $target_path)) {
            echo "<script>console.log('File uploaded successfully!');</script>";
        } else {
            echo "<script>console.log('Failed to upload file!');</script>";
            echo "<script>console.log('Error: ".print_r($_FILES['editImage']['error'], true)."');</script>";
        }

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

        $sql = "UPDATE model SET ModelName = '$name', ModelFileName = '$file_name', PreviewImgName = '$preview_name' WHERE ModelID = '$id'";
        if (mysqli_query($conn, $sql)) {
            echo "<script>console.log('Model updated successfully!');</script>";
        } else {
            echo "<script>console.log('Failed to update model!');</script>";
        }
        echo "<script>location.href='model.php?alert=editSuccess&id={$id}';</script>";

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
        echo  "<button type='button' class='btn-close' data-bs-dismiss='alert' aria-label='Close'></button></div>";
    }
?>

<!DOCTYPE html>
<html id="html" lang="en" data-bs-theme="light">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>AR Geospatial Anchor Manager - Anchor</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
    <link rel="stylesheet" href="anchor.css">
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">
    <script src="../js/darkModeControl.js"></script>
    <script src="../js/model.js"></script>
</head>

<body>
    <nav class="navbar navbar-expand-lg navbar-light bg-light">
        <div class="container">
            <a class="navbar-brand" href="#">AR Geospatial Management System</a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav"
                aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto mb-2 mb-lg-0">
                    <li class="nav-item">
                        <a class="nav-link" href="../index.html">Home</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="modelAnchor.php">Model's Anchor</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="anchor.php">Anchor</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link active" aria-current="page" href="model.php">Model</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="hotSpot.php">Hot Spot</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="user.php">User</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="userVisitingHistory.php">User Visit History</a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>


    <div class="container mt-4 mb-3" style="min-height: 85vh">
        <div class="row">
            <div class="col-md-12">
                <div class="card">
                    <div class="card-header d-flex justify-content-between">
                        <h5>Model List</h5>
                        <div class="d-flex">
                            <button class="btn btn-primary btn-sm" data-bs-toggle="modal" data-bs-target="#AddModal">Add
                                Model<i class='material-icons'
                                style='font-size:inherit;position:relative;top:3px'>add</i></button>
                            <button class="btn btn-sm ms-1 text-light d-flex align-item-center"
                                onclick="location.href='model.php'" style="background-color:teal">Refresh<i
                                    class='material-icons ms-1'
                                    style='font-size:inherit;position:relative;top:4px'>refresh</i></button>
                        </div>
                    </div>
                    <div class="card-body">
                        <div class="table-responsive">
                            <table class="table table-striped">
                                <thead>
                                    <tr>
                                        <th class="text-center" style="width: 10%">Model ID</th>
                                        <th class="text-center" style="width: 10%">Model Name</th>
                                        <th class="text-center" style="width: 10%">Preview</th>
                                        <th class="text-center" style="width: 30%">Actions</th>
                                    </tr>
                                </thead>
                                <tbody id="anchorList">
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
                                                echo "<button class='btn btn-warning btn-sm me-1 editBtn' data-bs-toggle='modal' data-bs-target='#EditModal'>Edit Model<i class='material-icons ms-1' style='font-size:inherit;position:relative;top:2px'>edit</i></button>";
                                                echo "<button class='btn btn-danger btn-sm delBtn'>Delete Model<i class='material-icons ms-1' style='font-size:inherit;position:relative;top:2px'>delete</i></button>";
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
                            <div class="card-header">
                                <h5>Add New Model</h5>
                            </div>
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
                            <div class="card-header">
                                <h5>Edit Model</h5>
                            </div>
                            <div class="card-body">
                                <form id="editModelForm" enctype="multipart/form-data" method="post" action="model.php">
                                    <div class="mb-3">
                                        <label for="modelID" class="form-label">Model ID</label>
                                        <input type="text" class="form-control" id="modelID" readonly
                                            data-bs-toggle="tooltip" title="Read Only" name="modelID">
                                    </div>
                                    <div class="mb-3">
                                        <label for="editName" class="form-label">Model Name</label>
                                        <input type="text" step="any" class="form-control" id="editName" name="editName"
                                            required>
                                    </div>
                                    <div class="mb-3">
                                        <label for="editModel" class="form-label">Model File (USDZ, GLTF, GLB, FBX, OBJ or DAE)</label>
                                        <input type="file" class="form-control" id="editModel" name="editModel"
                                            required accept=".usdz, .gltf, .glb, .fbx, .obj, .dae">
                                    </div>
                                    <div id="editModelFileNames" class="mt-2"></div>
                                    <div class="mb-3">
                                        <label for="editPreview" class="form-label">Preview Image (JPEG, JPG, PNG or SVG)</label>
                                        <input type="file" class="form-control" id="editPreview" name="editPreview"
                                            required accept=".jpeg,.jpg,.png,.svg">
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

    <div class="container">
        <footer class="py-3 my-4">
            <ul class="nav justify-content-center border-bottom pb-3 mb-3">
                <li class="nav-item"><a href="../index.html" class="nav-link px-2 text-body-secondary">Home</a></li>
                <li class="nav-item"><a href="modelAnchor.php" class="nav-link px-2 text-body-secondary">Model's Anchor</a></li>
                <li class="nav-item"><a href="anchor.php" class="nav-link px-2 text-body-secondary">Anchor</a></li>
                <li class="nav-item"><a href="model.php" class="nav-link px-2 text-body-secondary">Model</a></li>
                <li class="nav-item"><a href="hotSpot.php" class="nav-link px-2 text-body-secondary">Hot Spot</a></li>
                <li class="nav-item"><a href="user.php" class="nav-link px-2 text-body-secondary">User</a></li>
                <li class="nav-item"><a href="userVisitingHistory.php" class="nav-link px-2 text-body-secondary">User Visit History</a></li>
            </ul>
            <p class="text-center text-body-secondary">© 2025 STSE FYP</p>
        </footer>
    </div>

    <i id="darkModeToogle" class="material-icons"
        style="position:fixed; bottom: 10px; right: 10px; cursor: pointer;">wb_sunny</i>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
</body>

</html>