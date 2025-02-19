<?php
global $conn;
include 'databaseConnection.php';
include "controllers/editModelAnchorController.php";
$editModelAnchorController = new controllers\editModelAnchorController($conn);
?>
<?php
if (isset($_POST['editRecordID']) && isset($_POST['editArContent']) && isset($_POST['editLatitude']) 
    && isset($_POST['editLongitude']) && isset($_POST['editAltitude']) && isset($_POST['editAudio']) 
    && isset($_POST['editHotSpot']) && isset($_POST['editTilt']) && isset($_POST['editRoll']) && isset($_POST['editScale'])) {
    $recordID = $_POST['editRecordID'];
    $modelID = $_POST['editArContent'];
    $latitude = $_POST['editLatitude'];
    $longitude = $_POST['editLongitude'];
    $altitude = $_POST['editAltitude'];
    $audioID = $_POST['editAudio'];
    $hotSpotID = $_POST['editHotSpot'];
    $tilt = $_POST['editTilt'];
    $roll = $_POST['editRoll'];
    $scale = $_POST['editScale'];
    $editModelAnchorController->editModelAnchor($recordID, $modelID, $latitude, $longitude, $altitude, $audioID, $hotSpotID, $tilt, $roll, $scale);
}

if (isset($_GET['id'])) {
    $recordID = $_GET['id'];
    $row = $editModelAnchorController->getAnchorByID($recordID);
} else {
    echo "<script>window.location.href='modelAnchor.php';</script>";
}
?>

<!DOCTYPE html>
<html id="html" lang="en" data-bs-theme="light">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>AR Geospatial Management System - Edit Model</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">
    <link rel="stylesheet" href="../css/styles.css">
    <link rel="stylesheet" href="../css/shared-styles.css">
    <link rel="stylesheet" href="../css/editModelAnchor.css">
    <link rel="icon" type="image/x-icon" href="/favicon.ico">
    <script src="../js/tooltip.js"></script>

</head>

<body>
<?php include 'components/navbar.php'; ?>

<div class="main">
    <div class="container">
        <a href='modelAnchor.php' id='editModelAnchor_back'>
            <i class="material-icons me-1">arrow_back</i>
            Back to List
        </a>

        <div class="glass-card animate-in row animated-fade">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h4 class="section-title mb-0">Edit Model's Anchor</h4>
            </div>

            <div id="editMapContainer"></div>
            <div class="map-hint" id="mapHint">
                <div class="hint-content">
                    <i class="material-icons">info</i>
                    <span>Click anywhere on the map to get the coordinates (latitude, longitude, altitude)</span>
                </div>
                <i class="material-icons close-hint" onclick="document.getElementById('mapHint').style.display='none'">close</i>
            </div>
            <div class="coordinate-display" id="coordinateDisplay">
                <div class="coordinate-content">
                    <i class="material-icons">location_on</i>
                    <span class="coordinate-text" id="coordinateText"></span>
                </div>
                <button class="use-coordinates-btn" id="useCoordinatesBtn">
                    Use These Coordinates
                </button>
            </div>

            <form id="editAnchorForm" method="POST" action="editModelAnchor.php">
                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label for="editRecordID" class="form-label">Model's Anchor ID</label>
                        <input type="text" class="form-control" id="editRecordID" readonly style='background-color:#f0f0f0'
                               data-bs-toggle="tooltip" title="Read Only" name="editRecordID"
                               value="<?php echo $row['ModelAnchorID']; ?>">
                    </div>
                    <div class="col-md-6 mb-3">
                        <label for="editArContent" class="form-label">Select Model</label>
                        <select class="form-select" id="editArContent" required name="editArContent">
                            <option value="">Select Model</option>
                            <?php $editModelAnchorController->populateModelMenu($row['ModelID']); ?>
                        </select>
                    </div>
                    <div class="col-md-6 mb-3">
                        <label for="editHotSpot" class="form-label">Select Hot Spot</label>
                        <select class="form-select" id="editHotSpot" required name="editHotSpot">
                            <option value="">Select Hot Spot</option>
                            <?php $editModelAnchorController->populateHotSpotMenu($row['HotSpotID']); ?>
                        </select>
                    </div>
                    <div class="col-md-6 mb-3">
                        <label for="editAudio" class="form-label">Select Audio</label>
                        <select class="form-select" id="editAudio" required name="editAudio">
                            <option value="">Select Audio</option>
                            <?php $editModelAnchorController->populateAudioMenu($row['AudioID']); ?>
                        </select>
                    </div>
                    <div class="col-md-6 mb-3">
                        <label for="editLatitude" class="form-label">Latitude</label>
                        <input type="text" class="form-control" id="editLatitude" name="editLatitude"
                               required value="<?php echo $row['Latitude']; ?>">
                    </div>
                    <div class="col-md-6 mb-3">
                        <label for="editLongitude" class="form-label">Longitude</label>
                        <input type="text" class="form-control" id="editLongitude" name="editLongitude"
                               required value="<?php echo $row['Longitude']; ?>">
                    </div>
                    <div class="col-md-6 mb-3">
                        <label for="editAltitude" class="form-label">Altitude</label>
                        <input type="text" class="form-control" id="editAltitude" name="editAltitude"
                               required value="<?php echo $row['Altitude']; ?>">
                    </div>
                    <div class="col-md-6 mb-3">
                        <label for="editTilt" class="form-label">Model Tilt (0-360°)</label>
                        <input type="number" class="form-control" id="editTilt" name="editTilt"
                               required value="<?php echo $row['Tilt']?>" min="0" max="360">
                    </div>
                    <div class="col-md-6 mb-3">
                        <label for="editRoll" class="form-label">Model Roll (0-360°)</label>
                        <input type="number" class="form-control" id="editRoll" name="editRoll"
                               required value="<?php echo $row['Roll']?>" min="0" max="360">
                    </div>
                    <div class="col-md-6 mb-3">
                        <label for="editScale" class="form-label">Model Scale (1-100)</label>
                        <input type="number" class="form-control" id="editScale" name="editScale"
                               required value="<?php echo $row['Scale']?>" min="1" max="100">
                    </div>
                </div>
                <div class="d-flex justify-content-end gap-2 mt-3">
                    <button type="button" class="btn btn-outline-secondary" onclick="window.location.href='modelAnchor.php'">Cancel</button>
                    <button type="submit" class="btn btn-primary">Save Changes</button>
                </div>
            </form>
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

    let currentMap;
    let currentMarker;
    let currentModel; // Add this line to store model reference

    async function initEdit3DMap(lat, lng, alt, tilt = 270, roll = 90, scale = 10) {
        const {Map3DElement, Marker3DElement, Model3DElement} = await google.maps.importLibrary("maps3d");
        const {PinElement} = await google.maps.importLibrary("marker");

        // Only create new map if it doesn't exist
        if (!currentMap) {
            currentMap = new Map3DElement({
                center: {lat: lat, lng: lng, altitude: alt},
                tilt: 50.5,
                range: 3000,
                defaultLabelsDisabled: false,
                defaultUIDisabled: true
            });

            currentMarker = new Marker3DElement({
                position: {lat: lat, lng: lng},
            });
            currentMap.append(currentMarker);

            var mapDiv = document.getElementById('editMapContainer');
            mapDiv.innerHTML = '';
            mapDiv.append(currentMap);

            // Add click handler only once
            currentMap.addEventListener('gmp-click', (event) => {
                const coordDisplay = document.getElementById('coordinateDisplay');
                const coordText = document.getElementById('coordinateText');
                const lat = event.position.lat.toFixed(6);
                const lng = event.position.lng.toFixed(6);
                const alt = event.position.altitude.toFixed(1);

                coordText.textContent = `Latitude: ${lat}, Longitude: ${lng}, Altitude: ${alt}m`;
                coordDisplay.classList.add('show');

                document.getElementById('useCoordinatesBtn').onclick = function () {
                    updateMarkerPosition(parseFloat(lat), parseFloat(lng), parseFloat(alt));
                    document.getElementById('editLatitude').value = lat;
                    document.getElementById('editLongitude').value = lng;
                    document.getElementById('editAltitude').value = alt;
                };
            });

            // Store model reference
            currentModel = new Model3DElement({
                src: './AR/fly.glb',
                position: {lat: lat, lng: lng, altitude: alt},
                altitudeMode: 'ABSOLUTE',
                orientation: {tilt: tilt, roll: roll},
                scale: scale,
            });
            currentMap.append(currentModel);
        } else {
            // Just update marker position and camera
            updateMarkerPosition(lat, lng, alt);
            updateModelOrientation(tilt, roll);
            updateModelScale(scale);
        }
    }

    function updateMarkerPosition(lat, lng, alt) {
        if (currentMarker && currentMap) {
            currentMarker.position = {lat: lat, lng: lng};
            currentMap.center = {lat: lat, lng: lng, altitude: alt};
            // Update model position
            if (currentModel) {
                currentModel.position = {lat: lat, lng: lng, altitude: alt};
            }
        }
    }

    function updateModelOrientation(tilt, roll) {
        if (currentModel) {
            currentModel.orientation = {tilt: parseInt(tilt), roll: parseInt(roll)};
        }
    }

    // Add new function to update model scale
    function updateModelScale(scale) {
        if (currentModel) {
            currentModel.scale = parseInt(scale);
        }
    }

    document.addEventListener('DOMContentLoaded', function () {
        var latitude = parseFloat("<?php echo $row['Latitude']; ?>");
        var longitude = parseFloat("<?php echo $row['Longitude']; ?>");
        var altitude = parseFloat("<?php echo $row['Altitude']; ?>");
        var tilt = 270; // You might want to store these in the database
        var roll = 90;  // and retrieve them like the other values
        var scale = 10;
        initEdit3DMap(latitude, longitude, altitude, tilt, roll, scale);
    });

    $('#editLatitude, #editLongitude, #editAltitude').on('input', function () {
        var latitude = parseFloat($('#editLatitude').val());
        var longitude = parseFloat($('#editLongitude').val());
        var altitude = parseFloat($('#editAltitude').val());

        if (!isNaN(latitude) && !isNaN(longitude) && !isNaN(altitude)) {
            updateMarkerPosition(latitude, longitude, altitude);
        }
    });

    // Add event listeners for tilt and roll inputs
    $('#editTilt, #editRoll').on('input', function() {
        const tilt = parseInt($('#editTilt').val()) || 270;
        const roll = parseInt($('#editRoll').val()) || 90;
        updateModelOrientation(tilt, roll);
    });

    // Add event listener for scale input
    $('#editScale').on('input', function() {
        const scale = parseInt($(this).val()) || 10;
        updateModelScale(scale);
    });
</script>
</body>

</html>
