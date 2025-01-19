<?php
    include 'databaseConnection.php';
?>

<?php
    if(isset($_POST['addName']) && isset($_POST['addLatitude']) && isset($_POST['addLongitude']) && isset($_POST['addAltitude'])) {
        $sql = "SELECT COUNT(AnchorID) AS total FROM anchor";
        $result = mysqli_query($conn, $sql);
        $row = mysqli_fetch_assoc($result);
        $newAnchorID = $row['total'] + 1;

        $newAnchorID = "A".str_pad($newAnchorID, 5, "0", STR_PAD_LEFT);
        
        $name = $_POST['addName'];
        $latitude = $_POST['addLatitude'];
        $longitude = $_POST['addLongitude'];
        $altitude = $_POST['addAltitude'];

        $sql = "INSERT INTO anchor (AnchorID, AnchorName, Latitude, Longitude, Altitude) VALUES ('$newAnchorID', '$name', '$latitude', '$longitude', '$altitude')";
        $result = mysqli_query($conn, $sql);
        if ($result) {
            echo "<script>console.log('Anchor added successfully!');</script>";
            echo "<script>location.href='anchor.php?alert=addSuccess&id={$newAnchorID}';</script>";
        } else {
            echo "<script>console.log('Failed to add anchor!');</script>";
        }
    }elseif (isset($_POST['editID']) && isset($_POST['editName']) && isset($_POST['editLatitude']) && isset($_POST['editLongitude']) && isset($_POST['editAltitude'])) {
        $id = $_POST['editID'];
        $name = $_POST['editName'];
        $latitude = $_POST['editLatitude'];
        $longitude = $_POST['editLongitude'];
        $altitude = $_POST['editAltitude'];

        $sql = "UPDATE anchor SET AnchorName='$name', Latitude='$latitude', Longitude='$longitude', Altitude='$altitude' WHERE AnchorID='$id'";
        $result = mysqli_query($conn, $sql);
        if ($result) {
            echo "<script>console.log('Anchor updated successfully!');</script>";
            echo "<script>location.href='anchor.php?alert=editSuccess&id={$id}';</script>";
        } else {
            echo "<script>console.log('Failed to update anchor!');</script>";
        }
    }elseif (isset($_GET['del'])) {
        $id = $_GET['del'];
        $sql = "UPDATE anchor SET status='deleted' WHERE AnchorID='$id'";
        $result = mysqli_query($conn, $sql);
        if ($result) {
            echo "<script>console.log('Anchor deleted successfully!');</script>";
            echo "<script>location.href='anchor.php?alert=delSuccess&id={$id}';</script>";
        } else {
            echo "<script>console.log('Failed to delete anchor!');</script>";
        }
    }else if (isset($_GET['alert'])) {
        $alert = $_GET['alert'];
        $id = $_GET['id'];
        if ($alert == 'editSuccess') {
            echo "<div class='alert alert-success alert-dismissible fade show ms-1 me-1 text-center' role='alert' style='position: fixed; bottom: 0; left: 50%; transform: translateX(-50%); width: 80%; z-index: 100;'>";
            echo "Anchor {$id} updated successfully!";
        } else if ($alert == 'delSuccess') {
            echo "<div class='alert alert-danger alert-dismissible fade show ms-1 me-1 text-center' role='alert' style='position: fixed; bottom: 0; left: 50%; transform: translateX(-50%); width: 80%; z-index: 100;'>";
            echo "Anchor {$id} deleted successfully!";
        } else if ($alert == 'addSuccess') {
            echo "<div class='alert alert-success alert-dismissible fade show ms-1 me-1 text-center' role='alert' style='position: fixed; bottom: 0; left: 50%; transform: translateX(-50%); width: 80%; z-index: 100;'>";
            echo "Anchor {$id} added successfully!";
        }
        echo "<button type='button' class='btn-close' data-bs-dismiss='alert' aria-label='Close'></button></div>";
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
    <script src="../js/anchor.js"></script>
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
                        <a class="nav-link active" aria-current="page" href="anchor.php">Anchor</a>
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

    <div class="container mt-4">
        <div class="row">
            <div class="col-md-12">
                <div class="card">
                    <div class="card-header d-flex justify-content-between">
                        <h5>Anchor List</h5>
                        <div class="d-flex">
                            <button class="btn btn-primary btn-sm d-flex align-item-center" data-bs-toggle="modal" data-bs-target="#AddModal">Add
                                Anchor<i class='material-icons' style='font-size:inherit;position:relative;top:4px'>add</i></button>
                            <button class="btn btn-sm ms-1 text-light d-flex align-item-center" onclick="location.href='anchor.php'" style="background-color:teal">Refresh<i class='material-icons ms-1' style='font-size:inherit;position:relative;top:4px'>refresh</i></button>
                        </div>
                    </div>
                    <div class="card-body">
                        <div class="d-flex justify-content-center">
                            <div id="map" style="height: 390px; margin-bottom: 20px;">
                                <iframe id="mapFrame" width="550" height="400" style="border:0;" loading="lazy"
                                    allowfullscreen referrerpolicy="no-referrer-when-downgrade" src="https://www.google.com/maps/embed/v1/place?key=AIzaSyAp6s5-r-447AdmXd1qHWEYmz1iaMizPEg
    &q=22.390793979100643, 114.19849634931023&language=en">
                                </iframe>
                            </div>
                        </div>
                        <div class="table-responsive">
                            <table class="table table-striped">
                                <thead>
                                    <tr>
                                        <th class="text-center">Anchor ID</th>
                                        <th class="text-center">Anchor Name</th>
                                        <th class="text-center">Latitude</th>
                                        <th class="text-center">Longitude</th>
                                        <th class="text-center">Altitude</th>
                                        <th class="text-center">Actions</th>
                                    </tr>
                                </thead>
                                <tbody id="anchorList">
                                    <?php 
                                        $sql = "SELECT * FROM anchor Where status = 'active'";
                                        $result = mysqli_query($conn, $sql);
                                        $resultCheck = mysqli_num_rows($result);
                                        if ($resultCheck > 0) {
                                            while ($row = mysqli_fetch_assoc($result)) {
                                                echo "<tr>";
                                                echo "<td class='id text-center'>".$row['AnchorID']."</td>";
                                                echo "<td class='name text-center'>".$row['AnchorName']."</td>";
                                                echo "<td class='lat text-center'>".$row['Latitude']."</td>";
                                                echo "<td class='long text-center'>".$row['Longitude']."</td>";
                                                echo "<td class='latlong text-center d-none'>".$row['Latitude'].", ".$row['Longitude']."</td>";
                                                echo "<td class='alt text-center'>".$row['Altitude']."</td>";
                                                echo "<td class='text-center'>";
                                                echo "<button class='btn btn-primary btn-sm me-1 viewBtn'>View on Map<i class='material-icons ms-1' style='font-size:inherit;position:relative;top:2px'>visibility</i></button>";
                                                echo "<button class='btn btn-warning btn-sm me-1 editBtn' data-bs-toggle='modal' data-bs-target='#EditModal'>Edit Anchor<i class='material-icons ms-1' style='font-size:inherit;position:relative;top:2px'>edit</i></button>";
                                                echo "<button class='btn btn-danger btn-sm delBtn'>Delete Anchor<i class='material-icons ms-1' style='font-size:inherit;position:relative;top:2px'>delete</i></button>";
                                                echo "</td>";
                                                echo "</tr>";
                                            }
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
                    <h4 class="modal-title">Add Anchor</h4>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <!-- Modal body -->
                <div class="modal-body">
                    <div class="col-md-12">
                        <div class="">
                            <div class="card-header">
                                <h5>Add New Anchor</h5>
                            </div>
                            <div class="card-body">
                                <form id="anchorForm" method="POST" action="anchor.php">
                                    <div class="mb-3">
                                        <label for="addName" class="form-label">Anchor Name</label>
                                        <input type="text" class="form-control" id="addName" name="addName" required>
                                    </div>
                                    <div class="mb-3">
                                        <label for="addLatitude" class="form-label">Latitude</label>
                                        <input type="number" step="any" class="form-control" id="addLatitude"
                                            name="addLatitude" required>
                                    </div>
                                    <div class="mb-3">
                                        <label for="addLongitude" class="form-label">Longitude</label>
                                        <input type="number" step="any" class="form-control" id="addLongitude"
                                            name="addLongitude" required>
                                    </div>
                                    <div class="mb-3">
                                        <label for="addAltitude" class="form-label">Altitude (meters)</label>
                                        <input type="number" step="any" class="form-control" id="addAltitude"
                                            name="addAltitude" required>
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
                    <h4 class="modal-title">Edit Anchor</h4>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <!-- Modal body -->
                <div class="modal-body">
                    <div class="col-md-12">
                        <div class="">
                            <div class="card-header">
                                <h5>Edit Anchor</h5>
                            </div>
                            <div class="card-body">
                                <form id="editAnchorForm" method="POST" action="anchor.php">
                                    <div class="mb-3">
                                        <label for="editID" class="form-label">Anchor ID</label>
                                        <input type="text" step="any" class="form-control" id="editID" name="editID"
                                            readonly data-bs-toggle="tooltip" title="Read Only">
                                    </div>
                                    <div class="mb-3">
                                        <label for="editName" class="form-label">Anchor Name</label>
                                        <input type="text" class="form-control" id="editName" name="editName" required>
                                    </div>
                                    <div class="mb-3">
                                        <label for="editLatitude" class="form-label">Latitude</label>
                                        <input type="number" step="any" class="form-control" id="editLatitude"
                                            name="editLatitude" required>
                                    </div>
                                    <div class="mb-3">
                                        <label for="editLongitude" class="form-label">Longitude</label>
                                        <input type="number" step="any" class="form-control" id="editLongitude"
                                            name="editLongitude" required>
                                    </div>
                                    <div class="mb-3">
                                        <label for="editAltitude" class="form-label">Altitude (meters)</label>
                                        <input type="number" step="any" class="form-control" id="editAltitude"
                                            name="editAltitude" required>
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