<?php
global $conn;
include 'databaseConnection.php';
include "controllers/editModelAnchorController.php";
session_start();
if (!isset($_SESSION['uname']) || empty($_SESSION['uname'])) {
    header('Location: ../index.php');
    exit();
}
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
<?php include 'components/header.php'; ?>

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

            <div class="adjustment-controls">
                <div class="adjustment-group">
                    <div class="adjustment-label">
                        <span>Position Step</span>
                        <span class="adjustment-value" id="positionStepValue">0.00001°</span>
                    </div>
                    <input type="range" class="adjustment-slider" id="positionStepSlider" min="1" max="100" value="1">
                </div>
                <div class="adjustment-group">
                    <div class="adjustment-label">
                        <span>Altitude Step</span>
                        <span class="adjustment-value" id="altitudeStepValue">1m</span>
                    </div>
                    <input type="range" class="adjustment-slider" id="altitudeStepSlider" min="1" max="50" value="1">
                </div>
                <div class="adjustment-group">
                    <div class="adjustment-label">
                        <span>Rotation Step</span>
                        <span class="adjustment-value" id="rotationStepValue">1°</span>
                    </div>
                    <input type="range" class="adjustment-slider" id="rotationStepSlider" min="1" max="45" value="1">
                </div>
                <div class="adjustment-group">
                    <div class="adjustment-label">
                        <span>Scale Step</span>
                        <span class="adjustment-value" id="scaleStepValue">1</span>
                    </div>
                    <input type="range" class="adjustment-slider" id="scaleStepSlider" min="1" max="10" value="1">
                </div>
            </div>

            <div class="model-controls">
                <div class="control-group">
                    <span class="control-label">Position</span>
                    <div class="control-buttons">
                        <button type="button" class="control-btn" data-control="move-north" data-bs-toggle="tooltip"
                                title="Move North">
                            <i class="material-icons">arrow_upward</i>
                        </button>
                        <button type="button" class="control-btn" data-control="move-south" data-bs-toggle="tooltip"
                                title="Move South">
                            <i class="material-icons">arrow_downward</i>
                        </button>
                        <button type="button" class="control-btn" data-control="move-west" data-bs-toggle="tooltip"
                                title="Move West">
                            <i class="material-icons">arrow_back</i>
                        </button>
                        <button type="button" class="control-btn" data-control="move-east" data-bs-toggle="tooltip"
                                title="Move East">
                            <i class="material-icons">arrow_forward</i>
                        </button>
                    </div>
                </div>

                <div class="control-divider"></div>

                <div class="control-group">
                    <span class="control-label">Altitude</span>
                    <div class="control-buttons">
                        <button type="button" class="control-btn" data-control="move-up" data-bs-toggle="tooltip"
                                title="Move Up">
                            <i class="material-icons">keyboard_arrow_up</i>
                        </button>
                        <button type="button" class="control-btn" data-control="move-down" data-bs-toggle="tooltip"
                                title="Move Down">
                            <i class="material-icons">keyboard_arrow_down</i>
                        </button>
                    </div>
                </div>

                <div class="control-divider"></div>

                <div class="control-group">
                    <span class="control-label">Rotation</span>
                    <div class="control-buttons">
                        <button type="button" class="control-btn" data-control="tilt-up" data-bs-toggle="tooltip"
                                title="Tilt Up">
                            <i class="material-icons">rotate_left</i>
                        </button>
                        <button type="button" class="control-btn" data-control="tilt-down" data-bs-toggle="tooltip"
                                title="Tilt Down">
                            <i class="material-icons">rotate_right</i>
                        </button>
                        <button type="button" class="control-btn" data-control="roll-left" data-bs-toggle="tooltip"
                                title="Roll Left">
                            <i class="material-icons">trending_up</i>
                        </button>
                        <button type="button" class="control-btn" data-control="roll-right" data-bs-toggle="tooltip"
                                title="Roll Right">
                            <i class="material-icons">trending_down</i>
                        </button>
                    </div>
                </div>

                <div class="control-divider"></div>

                <div class="control-group">
                    <span class="control-label">Scale</span>
                    <div class="control-buttons">
                        <button type="button" class="control-btn" data-control="scale-down" data-bs-toggle="tooltip"
                                title="Scale Down">
                            <i class="material-icons">remove</i>
                        </button>
                        <button type="button" class="control-btn" data-control="scale-up" data-bs-toggle="tooltip"
                                title="Scale Up">
                            <i class="material-icons">add</i>
                        </button>
                    </div>
                </div>

                <div class="control-divider"></div>

                <div class="control-group">
                    <span class="control-label">Actions</span>
                    <div class="control-buttons">
                        <button type="button" class="control-btn control-btn-revert" data-control="revert"
                                data-bs-toggle="tooltip" title="Revert Changes">
                            <i class="material-icons">restart_alt</i>
                        </button>
                    </div>
                </div>
            </div>

            <div class="map-hint" id="mapHint">
                <div class="hint-content">
                    <i class="material-icons">info</i>
                    <span>Click anywhere on the map to get the coordinates (latitude, longitude, altitude)</span>
                </div>
                <i class="material-icons close-hint" onclick="document.getElementById('mapHint').style.display='none'">close</i>
            </div>
            <div class="coordinate-display" id="coordinateDisplay">
                <div class="coordinate-content"
                     style="display: flex; align-items: center; justify-content: center; width: 100%;">
                    <i class="material-icons me-2">location_on</i>
                    <span class="coordinate-text" id="coordinateText"></span>
                </div>
                <button class="use-coordinates-btn  mt-2" id="useCoordinatesBtn">
                    Use These Coordinates
                </button>
            </div>

            <form id="editAnchorForm" method="POST" action="editModelAnchor.php">
                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label for="editRecordID" class="form-label">Model's Anchor ID</label>
                        <input type="text" class="form-control" id="editRecordID" readonly
                               style='background-color:#f0f0f0'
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
                               required value="<?php echo $row['Tilt'] ?>" min="0" max="360">
                    </div>
                    <div class="col-md-6 mb-3">
                        <label for="editRoll" class="form-label">Model Roll (0-360°)</label>
                        <input type="number" class="form-control" id="editRoll" name="editRoll"
                               required value="<?php echo $row['Roll'] ?>" min="0" max="360">
                    </div>
                    <div class="col-md-6 mb-3">
                        <label for="editScale" class="form-label">Model Scale (1-100)</label>
                        <input type="number" class="form-control" id="editScale" name="editScale"
                               required value="<?php echo $row['Scale'] ?>" min="1" max="100">
                    </div>
                </div>
                <div class="d-flex justify-content-end gap-2 mt-3">
                    <button type="button" class="btn btn-outline-secondary"
                            onclick="window.location.href='modelAnchor.php'">Cancel
                    </button>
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
    let currentModel;

    async function initEdit3DMap(lat, lng, alt, tilt, roll, scale, name) {
        const {Map3DElement, MapMode, Marker3DElement, Model3DElement} = await google.maps.importLibrary("maps3d");
        const {PinElement} = await google.maps.importLibrary("marker");

        if (!currentMap) {
            currentMap = new Map3DElement({
                center: {lat: lat, lng: lng, altitude: alt},
                tilt: 50.5,
                range: 2000,
                mode: MapMode.HYBRID
            });

            currentMarker = new Marker3DElement({
                position: {lat: lat, lng: lng},
            });
            currentMap.append(currentMarker);

            var mapDiv = document.getElementById('editMapContainer');
            mapDiv.innerHTML = '';
            mapDiv.append(currentMap);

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

            currentModel = new Model3DElement({
                src: '../uploads/Model/Model/' + name,
                position: {lat: lat, lng: lng, altitude: alt},
                altitudeMode: 'ABSOLUTE',
                orientation: {tilt: tilt, roll: roll},
                scale: scale,
            });
            currentMap.append(currentModel);
        } else {
            updateMarkerPosition(lat, lng, alt);
            updateModelOrientation(tilt, roll);
            updateModelScale(scale);
        }
    }

    function updateMarkerPosition(lat, lng, alt) {
        if (currentMarker && currentMap) {
            currentMarker.position = {lat: lat, lng: lng};
            currentMap.center = {lat: lat, lng: lng, altitude: alt};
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

    function updateModelScale(scale) {
        if (currentModel) {
            currentModel.scale = parseInt(scale);
        }
    }

    function updateModeFile(file) {
        if (currentModel) {
            currentModel.src = '../uploads/Model/Model/' + file;
        }
    }

    let originalLat, originalLng, originalAlt, originalTilt, originalRoll, originalScale;

    document.addEventListener('DOMContentLoaded', function () {
        originalLat = parseFloat("<?php echo $row['Latitude']; ?>");
        originalLng = parseFloat("<?php echo $row['Longitude']; ?>");
        originalAlt = parseFloat("<?php echo $row['Altitude']; ?>");
        originalTilt = parseFloat("<?php echo $row['Tilt']; ?>");
        originalRoll = parseFloat("<?php echo $row['Roll']; ?>");
        originalScale = parseFloat("<?php echo $row['Scale']; ?>");
        originalModel = "<?php echo $row['ModelFileName']; ?>";
        console.log(`Original Model: ${originalModel}`);
        initEdit3DMap(originalLat, originalLng, originalAlt, originalTilt, originalRoll, originalScale, originalModel);
    });

    $('#editLatitude, #editLongitude, #editAltitude').on('input', function () {
        var latitude = parseFloat($('#editLatitude').val());
        var longitude = parseFloat($('#editLongitude').val());
        var altitude = parseFloat($('#editAltitude').val());

        if (!isNaN(latitude) && !isNaN(longitude) && !isNaN(altitude)) {
            updateMarkerPosition(latitude, longitude, altitude);
        }
    });

    $('#editTilt, #editRoll').on('input', function () {
        const tilt = parseInt($('#editTilt').val()) || 270;
        const roll = parseInt($('#editRoll').val()) || 90;
        updateModelOrientation(tilt, roll);
    });

    $('#editScale').on('input', function () {
        const scale = parseInt($(this).val()) || 10;
        updateModelScale(scale);
    });

    $('#editArContent').on('change', function () {
        const selectedOption = $(this).find('option:selected');
        const filename = selectedOption.data('filename');
        console.log(`Selected Model: ${filename}`);
        updateModeFile(filename);
    });

    function updateModelPosition(lat, lng, alt) {
        if (currentModel) {
            const newLat = parseFloat(lat);
            const newLng = parseFloat(lng);
            const newAlt = parseFloat(alt);

            if (!isNaN(newLat) && !isNaN(newLng) && !isNaN(newAlt)) {
                currentModel.position = {lat: newLat, lng: newLng, altitude: newAlt};
                currentMarker.position = {lat: newLat, lng: newLng};
                currentMap.center = {lat: newLat, lng: newLng, altitude: newAlt};

                $('#editLatitude').val(newLat.toFixed(6));
                $('#editLongitude').val(newLng.toFixed(6));
                $('#editAltitude').val(newAlt.toFixed(1));
            }
        }
    }

    $(document).ready(function () {
        // Initialize step variables with default values
        let MOVE_STEP = 0.00001;
        let ALT_STEP = 1;
        let ROTATION_STEP = 1;
        let SCALE_STEP = 1;
        
        // Update step values based on sliders with smooth animation
        $('#positionStepSlider').on('input', function() {
            MOVE_STEP = parseFloat($(this).val()) * 0.00001;
            $('#positionStepValue').fadeOut(50, function() {
                $(this).text(MOVE_STEP.toFixed(6) + '°').fadeIn(50);
            });
        });
        
        $('#altitudeStepSlider').on('input', function() {
            ALT_STEP = parseInt($(this).val());
            $('#altitudeStepValue').fadeOut(50, function() {
                $(this).text(ALT_STEP + 'm').fadeIn(50);
            });
        });
        
        $('#rotationStepSlider').on('input', function() {
            ROTATION_STEP = parseInt($(this).val());
            $('#rotationStepValue').fadeOut(50, function() {
                $(this).text(ROTATION_STEP + '°').fadeIn(50);
            });
        });
        
        $('#scaleStepSlider').on('input', function() {
            SCALE_STEP = parseInt($(this).val());
            $('#scaleStepValue').fadeOut(50, function() {
                $(this).text(SCALE_STEP).fadeIn(50);
            });
        });

        $('.control-btn').on('click', function () {
            const control = $(this).data('control');
            const lat = parseFloat($('#editLatitude').val());
            const lng = parseFloat($('#editLongitude').val());
            const alt = parseFloat($('#editAltitude').val());
            const tilt = parseInt($('#editTilt').val());
            const roll = parseInt($('#editRoll').val());
            const scale = parseInt($('#editScale').val());

            switch (control) {
                case 'move-north':
                    updateModelPosition(lat + MOVE_STEP, lng, alt);
                    break;
                case 'move-south':
                    updateModelPosition(lat - MOVE_STEP, lng, alt);
                    break;
                case 'move-east':
                    updateModelPosition(lat, lng + MOVE_STEP, alt);
                    break;
                case 'move-west':
                    updateModelPosition(lat, lng - MOVE_STEP, alt);
                    break;
                case 'move-up':
                    updateModelPosition(lat, lng, alt + ALT_STEP);
                    break;
                case 'move-down':
                    updateModelPosition(lat, lng, alt - ALT_STEP);
                    break;
                case 'tilt-up':
                    $('#editTilt').val((tilt + ROTATION_STEP) % 360).trigger('input');
                    break;
                case 'tilt-down':
                    $('#editTilt').val((tilt - ROTATION_STEP + 360) % 360).trigger('input');
                    break;
                case 'roll-left':
                    $('#editRoll').val((roll - ROTATION_STEP + 360) % 360).trigger('input');
                    break;
                case 'roll-right':
                    $('#editRoll').val((roll + ROTATION_STEP) % 360).trigger('input');
                    break;
                case 'scale-up':
                    $('#editScale').val(Math.min(scale + SCALE_STEP, 100)).trigger('input');
                    break;
                case 'scale-down':
                    $('#editScale').val(Math.max(scale - SCALE_STEP, 1)).trigger('input');
                    break;
                case 'revert':
                    $('#editLatitude').val(originalLat.toFixed(6));
                    $('#editLongitude').val(originalLng.toFixed(6));
                    $('#editAltitude').val(originalAlt.toFixed(1));
                    $('#editTilt').val(originalTilt);
                    $('#editRoll').val(originalRoll);
                    $('#editScale').val(originalScale);

                    updateModelPosition(originalLat, originalLng, originalAlt);
                    updateModelOrientation(originalTilt, originalRoll);
                    updateModelScale(originalScale);
                    break;
            }
        });
    });
</script>
</body>

</html>
