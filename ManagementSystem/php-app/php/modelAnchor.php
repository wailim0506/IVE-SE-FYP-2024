<?php
global $conn;
include 'databaseConnection.php';
if (isset($_POST['addArContent']) && isset($_POST['addLatitude']) && isset($_POST['addLongitude']) && isset($_POST['addAltitude']) && isset($_POST['addAudio'])) {
    $sql = "SELECT COUNT(ModelAnchorID) AS total FROM model_anchor";
    $result = mysqli_query($conn, $sql);
    $row = mysqli_fetch_assoc($result);
    $newRecordID = $row['total'] + 1;
    $newRecordID = "MA" . str_pad($newRecordID, 5, "0", STR_PAD_LEFT);

    $modelID = $_POST['addArContent'];
    $latitude = $_POST['addLatitude'];
    $longitude = $_POST['addLongitude'];
    $altitude = $_POST['addAltitude'];
    $audioID = $_POST['addAudio'];
    $sql = "INSERT INTO model_anchor (ModelAnchorID, ModelID, Latitude, Longitude, Altitude, AudioID) VALUES ('$newRecordID', '$modelID', '$latitude', '$longitude', '$altitude', '$audioID')";
    if (mysqli_query($conn, $sql)) {
        echo "<script>window.location.href='modelAnchor.php?alert=addSuccess&id={$newRecordID}';</script>";
    } else {
        echo "<script>window.location.href='modelAnchor.php';</script>";
    }
} elseif (isset($_POST['editRecordID']) && isset($_POST['editArContent']) && isset($_POST['editLatitude']) && isset($_POST['editLongitude']) && isset($_POST['editAltitude'])) {
    $recordID = $_POST['editRecordID'];
    $modelID = $_POST['editArContent'];
    $latitude = $_POST['editLatitude'];
    $longitude = $_POST['editLongitude'];
    $altitude = $_POST['editAltitude'];
    $sql = "UPDATE model_anchor SET ModelID = '$modelID', Latitude = '$latitude', Longitude = '$longitude', Altitude = '$altitude' WHERE ModelAnchorID = '$recordID'";
    if (mysqli_query($conn, $sql)) {
        echo "<script>window.location.href='modelAnchor.php?alert=editSuccess&id={$recordID}';</script>";
    } else {
        echo "<script>window.location.href='modelAnchor.php';</script>";
    }
} elseif (isset($_GET['del'])) {
    $recordID = $_GET['del'];
    $sql = "UPDATE model_anchor SET Status = 'deleted' WHERE ModelAnchorID = '$recordID'";
    if (mysqli_query($conn, $sql)) {
        echo "<script>window.location.href='modelAnchor.php?alert=delSuccess&id={$recordID}';</script>";
    } else {
        echo '<script>alert("Failed to delete record");</script>';
        echo "<script>window.location.href='modelAnchor.php';</script>";
    }
} else if (isset($_GET['alert'])) {
    $alert = $_GET['alert'];
    $id = $_GET['id'];
    if ($alert == 'editSuccess') {
        echo "<div class='alert alert-success alert-dismissible fade show ms-1 me-1 text-center' role='alert' style='position: fixed; bottom: 0; left: 50%; transform: translateX(-50%); width: 80%; z-index: 100;'>";
        echo " Model's Anchor {$id} updated successfully!";
    } else if ($alert == 'delSuccess') {
        echo "<div class='alert alert-danger alert-dismissible fade show ms-1 me-1 text-center' role='alert' style='position: fixed; bottom: 0; left: 50%; transform: translateX(-50%); width: 80%; z-index: 100;'>";
        echo " Model's Anchor {$id} deleted successfully!";
    } else if ($alert == 'addSuccess') {
        echo "<div class='alert alert-success alert-dismissible fade show ms-1 me-1 text-center' role='alert' style='position: fixed; bottom: 0; left: 50%; transform: translateX(-50%); width: 80%; z-index: 100;'>";
        echo " Model's Anchor {$id} added successfully!";
    }
    echo "<button type='button' class='btn-close d-none' data-bs-dismiss='alert' aria-label='Close'></button></div>";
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
    <title>AR Geospatial Management System - Model's Anchor</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">
    <link rel="stylesheet" href="../css/shared-styles.css">
    <link rel="stylesheet" href="../css/modelAnchor.css">
    <script src="../js/sortTable.js"></script>
    <script src="../js/modelAnchor.js"></script>
    <link rel="stylesheet" href="../css/styles.css">
    <link rel="icon" type="image/x-icon" href="/favicon.ico">
    <script src="../js/tooltip.js"></script>

</head>

<body>
<?php include 'components/navbar.php'; ?>

<div class="main">
    <div class="container">
        <div class="glass-card animate-in row animated-fade">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h4 class="mb-0">Model's Anchor List</h4>
                <div class="d-flex gap-2">
                    <select class="form-select" id="modelSelect" style="width: 200px;">
                        <option value="all">All Models</option>
                        <?php
                        $sql = "SELECT * FROM model";
                        $result = mysqli_query($conn, $sql);
                        while ($row = mysqli_fetch_assoc($result)) {
                            echo "<option value='{$row['ModelID']}'>{$row['ModelID']} - {$row['ModelName']}</option>";
                        }
                        ?>
                    </select>
                    <button class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#AddModal">
                        <i class="material-icons">add</i>
                        Add Anchor
                    </button>
                    <button class="btn btn-light" onclick="location.href='modelAnchor.php'">
                        <i class="material-icons">refresh</i>
                        Refresh
                    </button>
                </div>
            </div>

            <div class="map-hint" id="mapHint">
                <div class="hint-content">
                    <i class="material-icons">info</i>
                    <span>Click anywhere on the map to get the coordinates (latitude, longitude, altitude)</span>
                </div>
                <i class="material-icons close-hint" onclick="document.getElementById('mapHint').style.display='none'">close</i>
            </div>
            <div id="map"></div>
            <div class="coordinate-display" id="coordinateDisplay">
                <i class="material-icons">location_on</i>
                <span class="coordinate-text" id="coordinateText"></span>
            </div>

            <div class="table-container">
                <table class="table mt-2" id="anchorTable">
                    <thead>
                    <tr>
                        <th class="text-center" onclick="sortTable(0, 'anchorTable')">ID <i
                                    class="material-icons sort-icon">arrow_upward</i></th>
                        <th class="text-center" onclick="sortTable(1, 'anchorTable')">Model Name <i
                                    class="material-icons sort-icon">arrow_upward</i></th>
                        <th class="text-center" onclick="sortTable(2, 'anchorTable')">Audio Name <i
                                    class="material-icons sort-icon">arrow_upward</i></th>
                        <th class="text-center" onclick="sortTable(3, 'anchorTable')">Location (Latitude, Longitude,
                            Altitude) <i class="material-icons sort-icon">arrow_upward</i></th>
                        <th class="text-center">Actions</th>
                    </tr>
                    </thead>
                    <tbody id="anchorList">
                    <?php
                    $sql = "SELECT * FROM model_anchor WHERE Status = 'active'";
                    $result = mysqli_query($conn, $sql);
                    while ($row = mysqli_fetch_assoc($result)) {
                        echo "<tr>";
                        echo "<td class='id text-center'>{$row['ModelAnchorID']}</td>";
                        $modelSql = "SELECT ModelName FROM model WHERE ModelID = '{$row['ModelID']}'";
                        $modelResult = mysqli_query($conn, $modelSql);
                        $modelRow = mysqli_fetch_assoc($modelResult);
                        echo "<td class='text-center mId' data-modelId='{$row['ModelID']}'>{$modelRow['ModelName']}</td>";
                        $audioSql = "SELECT Title FROM audio WHERE AudioID = '{$row['AudioID']}'";
                        $audioResult = mysqli_query($conn, $audioSql);
                        $audioRow = mysqli_fetch_assoc($audioResult);
                        echo "<td class='text-center mId' data-audioId='{$row['AudioID']}'>{$audioRow['Title']}</td>";
                        // Add data attributes for latitude and longitude
                        echo "<td class='latlong text-center' data-lat='{$row['Latitude']}' data-lng='{$row['Longitude']}' data-alt='{$row['Altitude']}'>";
                        echo "{$row['Latitude']}, {$row['Longitude']}, {$row['Altitude']}</td>";
                        echo "<td class='text-center'>";
                        echo "<div class='action-buttons'>";
                        echo "<button class='btn btn-primary btn-sm me-1 viewBtn'>View<i class='material-icons'>visibility</i></button>";
                        echo "<button class='btn btn-warning btn-sm me-1 editBtn' onclick=\"location.href='editModelAnchor.php?id={$row['ModelAnchorID']}'\">Edit<i class='material-icons'>edit</i></button>";
                        echo "<button class='btn btn-danger btn-sm delBtn'>Delete<i class='material-icons'>delete</i></button>";
                        echo "</div>";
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

<div class="modal fade" id="AddModal">
    <div class="modal-dialog modal-lg modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header">
                <h4 class="modal-title">Add Model's Anchor</h4>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <div class="col-md-12">
                    <div class="">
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
                                        while ($row = mysqli_fetch_assoc($result)) {
                                            echo "<option value='{$row['ModelID']}'>{$row['ModelID']} - {$row['ModelName']}</option>";
                                        }
                                        ?>
                                    </select>
                                </div>
                                <div class="mb-3">
                                    <label for="addAudio" class="form-label">Select Audio for this
                                        anchor</label>
                                    <select class="form-select" id="addAudio" required name="addAudio">
                                        <option value="">Select Audio</option>
                                        <?php
                                        $sql = "SELECT * FROM audio";
                                        $result = mysqli_query($conn, $sql);
                                        while ($row = mysqli_fetch_assoc($result)) {
                                            echo "<option value='{$row['AudioID']}'>{$row['AudioID']} - {$row['Title']}</option>";
                                        }
                                        ?>
                                    </select>
                                </div>
                                <div class="mb-3">
                                    <label for="addLatitude" class="form-label">Latitude</label>
                                    <input type="text" class="form-control" id="addLatitude" name="addLatitude"
                                           required>
                                </div>
                                <div class="mb-3">
                                    <label for="addLongitude" class="form-label">Longitude</label>
                                    <input type="text" class="form-control" id="addLongitude" name="addLongitude"
                                           required>
                                </div>
                                <div class="mb-3">
                                    <label for="addAltitude" class="form-label">Altitude</label>
                                    <input type="text" class="form-control" id="addAltitude" name="addAltitude"
                                           required>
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
            <div class="modal-header">
                <h4 class="modal-title">Edit Model's Anchor</h4>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <!-- ...existing modal body content... -->
            </div>
        </div>
    </div>
</div>

<?php include 'components/footer.php'; ?>


<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
<script>
    (g => {
        var h, a, k, p = "The Google Maps JavaScript API", c = "google", l = "importLibrary", q = "__ib__",
            m = document, b = window;
        b = b[c] || (b[c] = {});
        var d = b.maps || (b.maps = {}), r = new Set, e = new URLSearchParams,
            u = () => h || (h = new Promise(async (f, n) => {
                await (a = m.createElement("script"));
                e.set("libraries", [...r] + "");
                for (k in g) e.set(k.replace(/[A-Z]/g, t => "_" + t[0].toLowerCase()), g[k]);
                e.set("callback", c + ".maps." + q);
                a.src = `https://maps.${c}apis.com/maps/api/js?` + e;
                d[q] = f;
                a.onerror = () => h = n(Error(p + " could not load."));
                a.nonce = m.querySelector("script[nonce]")?.nonce || "";
                m.head.append(a)
            }));
        d[l] ? console.warn(p + " only loads once. Ignoring:", g) : d[l] = (f, ...n) => r.add(f) && u().then(() => d[l](f, ...n))
    })({
        key: "AIzaSyAp6s5-r-447AdmXd1qHWEYmz1iaMizPEg",
        v: "alpha",
        language: "en"
    });

    let is3DMap = true;

    async function init3DMap(isZoom, flyLat, flyLng) {
        var zoom = isZoom;
        var flyLat = parseFloat(flyLat);
        var flyLng = parseFloat(flyLng);
        const {Map3DElement, Marker3DElement} = await google.maps.importLibrary("maps3d");
        const {PinElement} = await google.maps.importLibrary("marker");


        const flyToCamera = {
            center: {lat: flyLat, lng: flyLng, altitude: 0},
            tilt: 50.5,
            range: 400
        };


        map3d = new Map3DElement({
            center: {lat: 22.308942172939737, lng: 114.17449857421508, altitude: 0},
            tilt: 50.5,
            range: 29000,
            defaultLabelsDisabled: true,
        });

        // Make map3d globally accessible
        window.map3d = map3d;

        <?php
        $sql = "SELECT ma.*, m.ModelName 
                       FROM model_anchor ma 
                       JOIN model m ON ma.ModelID = m.ModelID 
                       WHERE ma.Status = 'active'";
        $result = mysqli_query($conn, $sql);
        while ($row = mysqli_fetch_assoc($result)) {
            echo "const marker_{$row['ModelAnchorID']} = new Marker3DElement({
                        position: { lat: {$row['Latitude']}, lng: {$row['Longitude']},},
                        label: '{$row['ModelAnchorID']}',
                        title: '{$row['ModelAnchorID']}',
                        collisionBehavior: google.maps.CollisionBehavior.OPTIONAL_AND_HIDES_LOWER_PRIORITY
                      });
                      map3d.append(marker_{$row['ModelAnchorID']});";
        }
        ?>
        var mapDiv = document.getElementById('map');
        mapDiv.innerHTML = '';
        mapDiv.append(map3d);

        if (zoom) {
            map3d.flyCameraTo({
                endCamera: flyToCamera,
                durationMillis: 3000,
            });
        }

        map.addEventListener('gmp-click', (event) => {
            const coordDisplay = document.getElementById('coordinateDisplay');
            const coordText = document.getElementById('coordinateText');
            coordText.textContent = `Latitude: ${event.position.lat.toFixed(6)}, Longitude: ${event.position.lng.toFixed(6)}, Altitude: ${event.position.altitude.toFixed(1)}m`;
            coordDisplay.classList.add('show');
        });

    }


    init3DMap(false, 22.308942172939737, 114.17449857421508);

</script>
</body>
</html>