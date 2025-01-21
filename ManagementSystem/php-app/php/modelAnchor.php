<?php
    include 'databaseConnection.php';
?>

<?php
    if(isset($_POST['addArContent']) && isset($_POST['addAnchor'])){
        $sql = "SELECT COUNT(ModelAnchorID) AS total FROM model_anchor";
        $result = mysqli_query($conn, $sql);
        $row = mysqli_fetch_assoc($result);
        $newRecordID = $row['total'] + 1;
        $newRecordID = "MA".str_pad($newRecordID, 5, "0", STR_PAD_LEFT);

        $modelID = $_POST['addArContent'];
        $anchorID = $_POST['addAnchor'];
        $sql = "INSERT INTO model_anchor (ModelAnchorID, AnchorID, ModelID) VALUES ('$newRecordID','$anchorID', '$modelID')";
        if(mysqli_query($conn, $sql)){
            echo "<script>window.location.href='modelAnchor.php?alert=addSuccess&id={$newRecordID}';</script>";
        }else{
            echo "<script>window.location.href='modelAnchor.php';</script>";
        }
    }elseif(isset($_POST['editRecordID']) && isset($_POST['editArContent']) && isset($_POST['editAnchor'])){
        $recordID = $_POST['editRecordID'];
        $modelID = $_POST['editArContent'];
        $anchorID = $_POST['editAnchor'];
        $sql = "UPDATE model_anchor SET AnchorID = '$anchorID', ModelID = '$modelID' WHERE ModelAnchorID = '$recordID'";
        if(mysqli_query($conn, $sql)){
            echo "<script>window.location.href='modelAnchor.php?alert=editSuccess&id={$recordID}';</script>";
        }else{
            echo "<script>window.location.href='modelAnchor.php';</script>";
        }
    }elseif(isset($_GET['del'])){
        $recordID = $_GET['del'];
        $sql = "UPDATE model_anchor SET Status = 'deleted' WHERE ModelAnchorID = '$recordID'";
        if(mysqli_query($conn, $sql)){
            echo "<script>window.location.href='modelAnchor.php?alert=delSuccess&id={$recordID}';</script>";
        }else{
            echo '<script>alert("Failed to delete record");</script>';
            echo "<script>window.location.href='modelAnchor.php';</script>";
        }
    }else if (isset($_GET['alert'])){
        $alert = $_GET['alert'];
        $id = $_GET['id'];
        if ($alert == 'editSuccess') {
            echo "<div class='alert alert-success alert-dismissible fade show ms-1 me-1 text-center' role='alert' style='position: fixed; bottom: 0; left: 50%; transform: translateX(-50%); width: 80%; z-index: 100;'>";
            echo " Model's Anchor {$id} updated successfully!";
        }else if($alert == 'delSuccess'){
            echo "<div class='alert alert-danger alert-dismissible fade show ms-1 me-1 text-center' role='alert' style='position: fixed; bottom: 0; left: 50%; transform: translateX(-50%); width: 80%; z-index: 100;'>";
            echo " Model's Anchor {$id} deleted successfully!";
        }else if($alert == 'addSuccess'){
            echo "<div class='alert alert-success alert-dismissible fade show ms-1 me-1 text-center' role='alert' style='position: fixed; bottom: 0; left: 50%; transform: translateX(-50%); width: 80%; z-index: 100;'>";
            echo " Model's Anchor {$id} added successfully!";
        }
        echo  "<button type='button' class='btn-close' data-bs-dismiss='alert' aria-label='Close'></button></div>";
    }

?>

<!DOCTYPE html>
<html id="html" lang="en" data-bs-theme="light">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>AR Geospatial Anchor Manager</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
    <link rel="stylesheet" href="../css/modelAnchor.css">
    <script src="../js/viewOnMap.js"></script>
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">
    <script src="../js/darkModeControl.js"></script>
    <script src="../js/modelAnchor.js"></script>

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
                        <a class="nav-link active" aria-current="page" href="modelAnchor.php">Model's Anchor</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="anchor.php">Anchor</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="model.php">Model</a>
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


    <div class="container mt-4" style="min-height: 85vh;">
        <div class="row">
            <div class="col-md-12">
                <div class="card">
                    <div class="card-header d-flex justify-content-between">
                        <h5>Model's Anchor List</h5>
                        <div class="d-flex">
                            <button class="btn btn-primary btn-sm" data-bs-toggle="modal" data-bs-target="#AddModal">Add
                                Model's
                                Anchor<i class='material-icons'
                                    style='font-size:inherit;position:relative;top:3px'>add</i>
                            </button>
                            <button class="btn btn-sm ms-1 text-light d-flex align-item-center"
                                onclick="location.href='modelAnchor.php'" style="background-color:teal">Refresh<i
                                    class='material-icons ms-1'
                                    style='font-size:inherit;position:relative;top:4px'>refresh</i></button>
                        </div>
                    </div>
                    <div class="card-body">
                        <div class="d-flex justify-content-center">
                            <div id="map" style="height: 390px; margin-bottom: 20px;">
                                <iframe id="mapFrame" width="550" height="400" style="border:0" loading="lazy"
                                    allowfullscreen referrerpolicy="no-referrer-when-downgrade" src="https://www.google.com/maps/embed/v1/place?key=AIzaSyAp6s5-r-447AdmXd1qHWEYmz1iaMizPEg
    &q=22.390793979100643, 114.19849634931023&language=en">
                                </iframe>
                            </div>
                        </div>
                        <div class="table-responsive">
                            <table class="table table-striped">
                                <thead>
                                    <tr>
                                        <th class="text-center">ID</th>
                                        <th class="text-center">Anchor ID</th>
                                        <th class="text-center">Model ID</th>
                                        <th class="text-center">Location (Latitude, Longitude, Altitude)</th>
                                        <th class="text-center">Actions</th>
                                    </tr>
                                </thead>
                                <tbody id="anchorList">
                                    <?php
                                        $sql = "SELECT * FROM model_anchor WHERE Status = 'active'";
                                        $result = mysqli_query($conn, $sql);
                                        while($row = mysqli_fetch_assoc($result)){
                                            echo "<tr>";
                                            echo "<td class='id text-center'>{$row['ModelAnchorID']}</td>";
                                            echo "<td class='text-center aID'>{$row['AnchorID']}</td>";
                                            echo "<td class='text-center mId'>{$row['ModelID']}</td>";
                                            //retrieve latlong form anchor table
                                            $sql2 = "SELECT * FROM anchor WHERE AnchorID = '{$row['AnchorID']}'";
                                            $result2 = mysqli_query($conn, $sql2);
                                            $row2 = mysqli_fetch_assoc($result2);
                                            echo "<td class='latlong text-center'>{$row2['Latitude']}, {$row2['Longitude']}, {$row2['Altitude']}</td>";
                                            echo "<td class='text-center'>";
                                            echo "<button class='btn btn-primary btn-sm me-1 viewBtn'>View on Map<i class='material-icons ms-1' style='font-size:inherit;position:relative;top:2px'>visibility</i></button>";
                                            echo "<button class='btn btn-warning btn-sm me-1 editBtn' data-bs-toggle='modal' data-bs-target='#EditModal'>Edit<i class='material-icons ms-1' style='font-size:inherit;position:relative;top:2px'>edit</i></button>";
                                            echo "<button class='btn btn-danger btn-sm me-1 delBtn'>Delete<i class='material-icons ms-1' style='font-size:inherit;position:relative;top:2px'>delete</i></button>";
                                            echo "</td>";
                                            echo "</tr>";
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
                    <h4 class="modal-title">Add Model's Anchor</h4>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>

                <!-- Modal body -->
                <div class="modal-body">
                    <div class="col-md-12">
                        <div class="">
                            <div class="card-header">
                                <h5>Add New Model's Anchor</h5>
                            </div>
                            <div class="card-body">
                                <form id="anchorForm" method="POST" action="modelAnchor.php">
                                    <div class="mb-3">
                                        <label for="addArContent" class="form-label">Select Model for this
                                            anchor</label>
                                        <select class="form-select" id="addArContent" required name="addArContent">
                                            <option value="">Select Model</option>
                                            <?php 
                                                $sql = "SELECT * FROM model";
                                                $result = mysqli_query($conn, $sql);
                                                while($row = mysqli_fetch_assoc($result)){
                                                    echo "<option value='{$row['ModelID']}'>{$row['ModelID']} - {$row['ModelName']}</option>";
                                                }
                                            ?>
                                        </select>
                                    </div>
                                    <div class="mb-3">
                                        <label for="addAnchor" class="form-label">Select Anchor</label>
                                        <select class="form-select" id="addAnchor" required name="addAnchor">
                                            <option value="">Select Anchor</option>
                                            <?php 
                                                $sql = "SELECT * FROM anchor";
                                                $result = mysqli_query($conn, $sql);
                                                while($row = mysqli_fetch_assoc($result)){
                                                    echo "<option value='{$row['AnchorID']}'>{$row['AnchorID']} - {$row['AnchorName']}</option>";
                                                }
                                            ?>
                                        </select>
                                    </div>
                                    <div class="d-flex justify-content-end">
                                        <button type="submit" class="btn btn-primary">Add Anchor</button>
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
                    <h4 class="modal-title">Edit Model's Anchor</h4>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>

                <!-- Modal body -->
                <div class="modal-body">
                    <div class="col-md-12">
                        <div class="">
                            <div class="card-header">
                                <h5>Edit Model's Anchor</h5>
                            </div>
                            <div class="card-body">
                                <form id="editAnchorForm" method="POST" action="modelAnchor.php">
                                    <div class="mb-3">
                                        <label for="editReocrdID" class="form-label">User ID</label>
                                        <input type="text" class="form-control" id="editRecordID" readonly
                                               data-bs-toggle="tooltip" title="Read Only" name="editRecordID">
                                    </div>
                                    <div class="mb-3">
                                        <label for="editArContent" class="form-label">Select Model</label>
                                        <select class="form-select" id="editArContent" required name="editArContent">
                                            <option value="">Select Model</option>
                                            <?php 
                                                $sql = "SELECT * FROM model";
                                                $result = mysqli_query($conn, $sql);
                                                while($row = mysqli_fetch_assoc($result)){
                                                    echo "<option value='{$row['ModelID']}'>{$row['ModelID']} - {$row['ModelName']}</option>";
                                                }
                                            ?>
                                        </select>
                                    </div>
                                    <div class="mb-3">
                                        <label for="editAnchor" class="form-label">Select Anchor</label>
                                        <select class="form-select" id="editAnchor" required name="editAnchor">
                                            <option value="">Select Anchor</option>
                                            <?php 
                                                $sql = "SELECT * FROM anchor";
                                                $result = mysqli_query($conn, $sql);
                                                while($row = mysqli_fetch_assoc($result)){
                                                    echo "<option value='{$row['AnchorID']}'>{$row['AnchorID']} - {$row['AnchorName']}</option>";
                                                }
                                            ?>
                                        </select>
                                    </div>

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