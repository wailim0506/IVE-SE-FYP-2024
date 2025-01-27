<?php
    include 'databaseConnection.php';

    if(isset($_POST['editRecordID']) && isset($_POST['editArContent']) && isset($_POST['editLatitude']) && isset($_POST['editLongitude']) && isset($_POST['editAltitude'])){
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
    }

    if(isset($_GET['id'])){
        $recordID = $_GET['id'];
        $sql = "SELECT * FROM model_anchor WHERE ModelAnchorID = '$recordID'";
        $result = mysqli_query($conn, $sql);
        $row = mysqli_fetch_assoc($result);
    } else {
        echo "<script>window.location.href='modelAnchor.php';</script>";
    }
?>

<!DOCTYPE html>
<html id="html" lang="en" data-bs-theme="light">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Model's Anchor</title>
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
            width: 90%;
            margin: 0 auto; /* Center the map horizontally */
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

    <div class="container mt-4">
        <div class="row">
            <div class="col-md-12">
                <div class="card">
                    <div class="card-header">
                        <h5>Edit Model's Anchor</h5>
                    </div>
                    <div class="card-body">
                        <div id="editMapContainer" style="height: 400px; margin-bottom: 20px;"></div>
                        <form id="editAnchorForm" method="POST" action="editModelAnchor.php">
                            <div class="mb-3">
                                <label for="editReocrdID" class="form-label">Model's Anchor ID</label>
                                <input type="text" class="form-control" id="editRecordID" readonly
                                       data-bs-toggle="tooltip" title="Read Only" name="editRecordID" value="<?php echo $row['ModelAnchorID']; ?>">
                            </div>
                            <div class="mb-3">
                                <label for="editArContent" class="form-label">Select Model</label>
                                <select class="form-select" id="editArContent" required name="editArContent">
                                    <option value="">Select Model</option>
                                    <?php 
                                        $sql = "SELECT * FROM model";
                                        $result = mysqli_query($conn, $sql);
                                        while($modelRow = mysqli_fetch_assoc($result)){
                                            $selected = $modelRow['ModelID'] == $row['ModelID'] ? 'selected' : '';
                                            echo "<option value='{$modelRow['ModelID']}' {$selected}>{$modelRow['ModelID']} - {$modelRow['ModelName']}</option>";
                                        }
                                    ?>
                                </select>
                            </div>
                            <div class="mb-3">
                                <label for="editLatitude" class="form-label">Latitude</label>
                                <input type="text" class="form-control" id="editLatitude" name="editLatitude" required value="<?php echo $row['Latitude']; ?>">
                            </div>
                            <div class="mb-3">
                                <label for="editLongitude" class="form-label">Longitude</label>
                                <input type="text" class="form-control" id="editLongitude" name="editLongitude" required value="<?php echo $row['Longitude']; ?>">
                            </div>
                            <div class="mb-3">
                                <label for="editAltitude" class="form-label">Altitude</label>
                                <input type="text" class="form-control" id="editAltitude" name="editAltitude" required value="<?php echo $row['Altitude']; ?>">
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

        async function initEdit3DMap(lat, lng, alt) {
            const { Map3DElement, Marker3DElement } = await google.maps.importLibrary("maps3d");
            const { PinElement } = await google.maps.importLibrary("marker");

            const map = new Map3DElement({
                center: { lat: lat, lng: lng, altitude: alt },
                tilt: 50.5,
                range: 2000,
                defaultLabelsDisabled: true,
            });

            const marker = new Marker3DElement({
                position: { lat: lat, lng: lng },
                // label: 'Edit Location',
                // title: 'Edit Location'
                //visible: true // Ensure the marker is always visible
            });
            map.append(marker);

            var mapDiv = document.getElementById('editMapContainer');
            mapDiv.innerHTML = '';
            mapDiv.append(map);

            const models = [
              // A model with regular settings.
              {
                position: {lat: lat, lng: lng, altitude: alt},
                orientation: {tilt: 270},
              },
              // Scaled down model.
              {
                position: {lat: lat, lng: lng, altitude: alt},
                orientation: {tilt: 270},
                scale: 0.8,
              },
              // Scaled up model.
              {
                position: {lat: lat, lng: lng, altitude: alt},
                orientation: {tilt: 270},
                scale: 1.2,
              },
              // A model with an additional transformation applied.
              {
                position: {lat: lat, lng: lng, altitude: alt},
                orientation: {tilt: 270, roll: 90},
              },
              // Non-clamped to the ground model.
              {
                position: {lat: lat, lng: lng, altitude: alt},
                altitudeMode: 'RELATIVE_TO_GROUND',
                orientation: {tilt: 270},
              },
            ];
        
            for (const {position, altitudeMode, orientation, scale} of models) {
              const model = new Model3DElement({
                src: '/Users/wailim0506/Downloads/friedenskirche-jena-3d-model/scene.gltf',
                position,
                altitudeMode,
                orientation,
                scale,
              });
          
              // Add error listeners
              model.addEventListener('error', (event) => {
                console.error('Model error:', event.detail);
              });
          
              model.addEventListener('loading', (event) => {
                console.log('Model loading:', event.detail);
              });
          
              map.append(model);
              
            }

        }

        document.addEventListener('DOMContentLoaded', function() {
            var latitude = parseFloat("<?php echo $row['Latitude']; ?>");
            var longitude = parseFloat("<?php echo $row['Longitude']; ?>");
            var altitude = parseFloat("<?php echo $row['Altitude']; ?>");
            initEdit3DMap(latitude, longitude, altitude);
        });

        $('#editLongitude, #editLatitude').on('input', function() {
            var latitude = parseFloat($('#editLatitude').val());
            var longitude = parseFloat($('#editLongitude').val());
            var altitude = parseFloat($('#editAltitude').val());
            initEdit3DMap(latitude, longitude, altitude);
        });
    </script>
</body>

</html>
