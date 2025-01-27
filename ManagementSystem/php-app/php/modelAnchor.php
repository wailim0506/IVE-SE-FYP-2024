<?php
    include 'databaseConnection.php';
?>

<?php
    if(isset($_POST['addArContent']) && isset($_POST['addLatitude']) && isset($_POST['addLongitude']) && isset($_POST['addAltitude'])){
        $sql = "SELECT COUNT(ModelAnchorID) AS total FROM model_anchor";
        $result = mysqli_query($conn, $sql);
        $row = mysqli_fetch_assoc($result);
        $newRecordID = $row['total'] + 1;
        $newRecordID = "MA".str_pad($newRecordID, 5, "0", STR_PAD_LEFT);

        $modelID = $_POST['addArContent'];
        $latitude = $_POST['addLatitude'];
        $longitude = $_POST['addLongitude'];
        $altitude = $_POST['addAltitude'];
        $sql = "INSERT INTO model_anchor (ModelAnchorID, ModelID, Latitude, Longitude, Altitude) VALUES ('$newRecordID', '$modelID', '$latitude', '$longitude', '$altitude')";
        if(mysqli_query($conn, $sql)){
            echo "<script>window.location.href='modelAnchor.php?alert=addSuccess&id={$newRecordID}';</script>";
        }else{
            echo "<script>window.location.href='modelAnchor.php';</script>";
        }
    }elseif(isset($_POST['editRecordID']) && isset($_POST['editArContent']) && isset($_POST['editLatitude']) && isset($_POST['editLongitude']) && isset($_POST['editAltitude'])){
        $recordID = $_POST['editRecordID'];
        $modelID = $_POST['editArContent'];
        $latitude = $_POST['editLatitude'];
        $longitude = $_POST['editLongitude'];
        $altitude = $_POST['editAltitude'];
        $sql = "UPDATE model_anchor SET ModelID = '$modelID', Latitude = '$latitude', Longitude = '$longitude', Altitude = '$altitude' WHERE ModelAnchorID = '$recordID'";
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
    <style>
        gmp-map-3d {
            height: 400px;
            width: 800px;
        }
        .vAygCK-api-load-alpha-banner { display: none; }
    </style>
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
                        <div class="d-flex justify-content-center mb-3">
                        </div>
                        <div id="mapContainer" class="d-flex justify-content-center">
                            <div id="map" style="height: 390px; margin-bottom: 20px;"></div>
                        </div>
                        <div class="table-responsive">
                            <table class="table table-striped">
                                <thead>
                                    <tr>
                                        <th class="text-center">ID</th>
                                        <th class="text-center">Model Name</th>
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
                                            $modelSql = "SELECT ModelName FROM model WHERE ModelID = '{$row['ModelID']}'";
                                            $modelResult = mysqli_query($conn, $modelSql);
                                            $modelRow = mysqli_fetch_assoc($modelResult);
                                            echo "<td class='text-center mId' data-modelId='{$row['ModelID']}'>{$modelRow['ModelName']}</td>";
                                            echo "<td class='latlong text-center'>{$row['Latitude']}, {$row['Longitude']}, {$row['Altitude']}</td>";
                                            echo "<td class='text-center'>";
                                            echo "<button class='btn btn-primary btn-sm me-1 viewBtn'>View on Map<i class='material-icons ms-1' style='font-size:inherit;position:relative;top:2px'>visibility</i></button>";
                                            echo "<button class='btn btn-warning btn-sm me-1 editBtn' onclick=\"location.href='editModelAnchor.php?id={$row['ModelAnchorID']}'\">Edit<i class='material-icons ms-1' style='font-size:inherit;position:relative;top:2px'>edit</i></button>";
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
                                        <label for="addLatitude" class="form-label">Latitude</label>
                                        <input type="text" class="form-control" id="addLatitude" name="addLatitude" required>
                                    </div>
                                    <div class="mb-3">
                                        <label for="addLongitude" class="form-label">Longitude</label>
                                        <input type="text" class="form-control" id="addLongitude" name="addLongitude" required>
                                    </div>
                                    <div class="mb-3">
                                        <label for="addAltitude" class="form-label">Altitude</label>
                                        <input type="text" class="form-control" id="addAltitude" name="addAltitude" required>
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
    <script>
        (g=>{var h,a,k,p="The Google Maps JavaScript API",c="google",l="importLibrary",q="__ib__",m=document,b=window;b=b[c]||(b[c]={});var d=b.maps||(b.maps={}),r=new Set,e=new URLSearchParams,u=()=>h||(h=new Promise(async(f,n)=>{await (a=m.createElement("script"));e.set("libraries",[...r]+"");for(k in g)e.set(k.replace(/[A-Z]/g,t=>"_"+t[0].toLowerCase()),g[k]);e.set("callback",c+".maps."+q);a.src=`https://maps.${c}apis.com/maps/api/js?`+e;d[q]=f;a.onerror=()=>h=n(Error(p+" could not load."));a.nonce=m.querySelector("script[nonce]")?.nonce||"";m.head.append(a)}));d[l]?console.warn(p+" only loads once. Ignoring:",g):d[l]=(f,...n)=>r.add(f)&&u().then(()=>d[l](f,...n))})({
            key: "AIzaSyAp6s5-r-447AdmXd1qHWEYmz1iaMizPEg",
            v: "alpha",
            language: "en"
        });

        let is3DMap = true;

        async function init3DMap(isZoom,flyLat,flyLng) {
            var zoom = isZoom;
            var flyLat = parseFloat(flyLat);
            var flyLng = parseFloat(flyLng);
            const { Map3DElement, Marker3DElement } = await google.maps.importLibrary("maps3d");
            const { PinElement } = await google.maps.importLibrary("marker");

            
            const flyToCamera = {
              center: { lat: flyLat, lng: flyLng, altitude: 0 },
              tilt: 50.5,
              range: 400
            };
            
            
            map3d = new Map3DElement({
                center: { lat: 22.308942172939737, lng: 114.17449857421508, altitude: 0 },
                tilt: 50.5,
                range: 29000,
                defaultLabelsDisabled: true,
            });

            <?php 
                $sql = "SELECT ma.*, m.ModelName 
                       FROM model_anchor ma 
                       JOIN model m ON ma.ModelID = m.ModelID 
                       WHERE ma.Status = 'active'";
                $result = mysqli_query($conn, $sql);
                while($row = mysqli_fetch_assoc($result)){
                    echo "const marker_{$row['ModelAnchorID']} = new Marker3DElement({
                        position: { lat: {$row['Latitude']}, lng: {$row['Longitude']},},
                        label: '{$row['ModelName']}',
                        title: '{$row['ModelAnchorID']}',
                        collisionBehavior: google.maps.CollisionBehavior.OPTIONAL_AND_HIDES_LOWER_PRIORITY
                      });
                      map3d.append(marker_{$row['ModelAnchorID']});";
                }
            ?>
            var mapDiv = document.getElementById('map');
            mapDiv.innerHTML = '';
            mapDiv.append(map3d);

            if (zoom){
                map3d.flyCameraTo({
                  endCamera: flyToCamera,
                  durationMillis: 3000,
                });
            }
        
            // map.addEventListener('gmp-animationend', () => {
            //   map.flyCameraAround({
            //     camera: flyToCamera,
            //     durationMillis: 60000,
            //     rounds: 1
            //   });
            // }, {once: true});

        }
    

        init3DMap(false,22.308942172939737,114.17449857421508);

    </script>
</body>

</html>