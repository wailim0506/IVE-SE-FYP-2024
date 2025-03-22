<?php
global $conn;

use controllers\hotSpotController;

include 'databaseConnection.php';
include 'controllers/hotSpotController.php';
// Check if user is logged in
session_start();
if (!isset($_SESSION['uname']) || empty($_SESSION['uname'])) {
    header('Location: ../index.php');
    exit();
}
$hotSpotController = new hotSpotController($conn);
$list = json_decode($hotSpotController->getAllHotSpotLatLng(), true);
//foreach ($list as $hotSpot) {
//    $name = $hotSpot['Name'];
//    $latitude = $hotSpot['latitude'];
//    $longitude = $hotSpot['longitude'];
//
//    echo "Name: $name, Latitude: $latitude, Longitude: $longitude\n";
//}
?>

<?php
if (isset($_POST['addName']) && isset($_POST['addDescription']) && isset($_FILES['addImage']) && isset($_POST['addLatitude']) && isset($_POST['addLongitude'])) {
    $name = $_POST['addName'];
    //$location = $_POST['addLocation'];
    $description = $_POST['addDescription'];
    $latitude = $_POST['addLatitude'];
    $longitude = $_POST['addLongitude'];

    $hotSpotController->addHotSpot($_FILES['addImage']['name'], $_FILES['addImage']['tmp_name'], $_POST['addImageName'], $name,$description, $latitude, $longitude);
} elseif (isset($_POST['editID']) && isset($_POST['editName']) ) {
    $id = $_POST['editID'];
    $name = $_POST['editName'];
    //$location = $_POST['editLocation'];

    $hotSpotController->editHotSpot($id, $name);
} else if (isset($_GET['del'])) {
    $id = $_GET['del'];

    $hotSpotController->delHotSpot($id);
} else if (isset($_GET['alert'])) {
    $alert = $_GET['alert'];
    $id = $_GET['id'];
    if ($alert == 'editSuccess') {
        echo "<div class='alert alert-success alert-dismissible fade show ms-1 me-1 text-center' role='alert' style='position: fixed; bottom: 0; left: 50%; transform: translateX(-50%); width: 80%; z-index: 100;'>";
        echo " Hot Spot {$id} updated successfully!";
    } else if ($alert == 'delSuccess') {
        echo "<div class='alert alert-danger alert-dismissible fade show ms-1 me-1 text-center' role='alert' style='position: fixed; bottom: 0; left: 50%; transform: translateX(-50%); width: 80%; z-index: 100;'>";
        echo " Hot Spot {$id} deleted successfully!";
    } else if ($alert == 'addSuccess') {
        echo "<div class='alert alert-success alert-dismissible fade show ms-1 me-1 text-center' role='alert' style='position: fixed; bottom: 0; left: 50%; transform: translateX(-50%); width: 80%; z-index: 100;'>";
        echo " Hot Spot {$id} added successfully!";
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
    <title>AR Geospatial Management System - Hot Spot</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
    <link rel="stylesheet" href="../css/modelAnchor.css">
    <script src="../js/viewOnMap.js"></script>
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">
    <script src="../js/hotSpot.js"></script>
    <link rel="stylesheet" href="../css/styles.css">
    <link rel="stylesheet" href="../css/shared-styles.css">
    <link rel="stylesheet" href="../css/hotSpot.css">
    <link rel="icon" type="image/x-icon" href="/favicon.ico">
    <script src="../js/tooltip.js"></script>
    <style>
        #map {
            height: 400px;
        }

        .price-tag {
            display: flex;
            flex-direction: column;
            align-items: center;
            position: relative;
        }

        .pin-label {
            background-color: white;
            color: black;
            font-size: 12px;
            font-weight: bold;
            padding: 3px 6px;
            border-radius: 3px;
            margin-bottom: 3px;
            box-shadow: 0 1px 2px rgba(0, 0, 0, 0.2);
            white-space: nowrap;
            border: 1px solid #ccc;
        }

        .map-pin {
            width: 0;
            height: 0;
            background: transparent;
            border-left: 10px solid transparent;
            border-right: 10px solid transparent;
            border-top: 24px solid #E52E2E;
            position: relative;
        }

        .map-pin::before {
            content: "";
            position: absolute;
            top: -32px;
            left: -10px;
            width: 20px;
            height: 20px;
            background-color: #E52E2E;
            border-radius: 50%;
        }

        .map-pin::after {
            content: "";
            position: absolute;
            top: -28px;
            left: -6px;
            width: 12px;
            height: 12px;
            background-color: white;
            border-radius: 50%;
        }
    </style>
    <script>
        $(document).ready(function () {
            let map;

            async function initMap() {
                const { Map } = await google.maps.importLibrary("maps");
                const { AdvancedMarkerElement } = await google.maps.importLibrary("marker");
                map = new Map(document.getElementById("map"), {
                    center: { lat: 22.360418551886752, lng: 114.15750544081983 },
                    
                    mapId: "4504f8b37365c3d0",
                    disableDefaultUI: true,
                    zoom: 10.7,
                })
                
                <?php
                        echo "var locations = [];";
                        foreach ($list as $hotSpot) {  //$list at top of this file
                            $name = $hotSpot['Name'];
                            $latitude = $hotSpot['latitude'];
                            $longitude = $hotSpot['longitude'];
                            $radius = $hotSpot['Scope'];
                            echo "locations.push({ lat: $latitude, lng: $longitude, name: '$name' , radius: '$radius'});";
                        }
                    ?>


                locations.forEach(location => {
                    const markerElement = document.createElement("div");
                    markerElement.className = "price-tag";
                    
                    const label = document.createElement("div");
                    label.className = "pin-label";
                    label.textContent = location.name;
                    
                    const pin = document.createElement("div");
                    pin.className = "map-pin";
                    
                    markerElement.appendChild(label);
                    markerElement.appendChild(pin);
                    
                    new AdvancedMarkerElement({
                        map,
                        position: { lat: location.lat, lng: location.lng },
                        title: location.name,
                        content: markerElement
                    });

                    // Draw circle
                    const cityCircle = new google.maps.Circle({
                        strokeColor: "#75f05a",
                        strokeOpacity: 0.8,
                        strokeWeight: 2,
                        fillColor: "#75f05a",
                        fillOpacity: 0.35,
                        map: map,  // Explicitly set map
                        center: { lat: location.lat, lng: location.lng },
                        radius: Number(location.radius) // Ensure radius is a number in meters
                    });
                });

            }

            initMap();
        });
    </script>

</head>

<body>
<?php include 'components/header.php'; ?>
<?php include 'components/navbar.php'; ?>

<div class="main">
    <div class="container mt-4">
        <div class="row animated-fade">
            <div class="col-md-12">
                <div class="card">
                    <div class="card-header d-flex justify-content-between align-items-center">
                        <h5 class="mb-0">Hot Spots List</h5>
                        <div class="d-flex">
                            <select class="form-select form-select-sm me-1" id="idFilter" style="width: 106px;">
                                <?php
                                if (isset($_GET['ID'])) {
                                    $id = $_GET['ID'];
                                    $hotSpotController->populateSelectMenu(true, $id);
                                } else {
                                    $hotSpotController->populateSelectMenu(false, '');
                                }
                                ?>
                            </select>
                            <button class="btn btn-primary btn-sm d-flex align-items-center ms-2" data-bs-toggle="modal"
                                    data-bs-target="#AddModal">
                                Add Place<i class='material-icons ms-1' style='font-size:inherit'>add</i>
                            </button>
                            <button class="btn btn-sm ms-1 text-light d-flex align-items-center"
                                    onclick="location.href='hotSpot.php'" style="background-color:teal">
                                Refresh<i class='material-icons ms-1' style='font-size:inherit'>refresh</i>
                            </button>
                        </div>
                    </div>
                    <div class="card-body">
                        <div id="map"></div>

                        <!-- prettier-ignore -->
                        <script
                                src="https://maps.googleapis.com/maps/api/js?key=AIzaSyAp6s5-r-447AdmXd1qHWEYmz1iaMizPEg&callback=initMap&v=weekly&language=en&region=HK"
                                defer
                        ></script>
                        <div>
                            <table class="table table-striped">
                                <thead>
                                <tr>
                                    <th class="text-center">ID</th>
                                    <th class="text-center">Name</th>
                                    <!-- <th class="text-center">Location</th> -->
                                    <th class="text-center">Cover Image</th>
                                    <th class="text-center">Actions</th>
                                </tr>
                                </thead>
                                <tbody id="placeList">
                                <?php
                                if (isset($_GET['ID'])) {
                                    $id = $_GET['ID'];
                                    if ($id != 'all') {
                                        $hotSpotController->displayHotSpot($id);
                                    } else {
                                        $hotSpotController->displayHotSpot("");
                                    }
                                } else {
                                    $hotSpotController->displayHotSpot("");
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
                <h4 class="modal-title">Add Hot Spot</h4>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <!-- Modal body -->
            <div class="modal-body">
                <div class="col-md-12">
                    <div class="">
                        <!-- <div class="card-header">
                            <h5>Add New Hot Spot</h5>
                        </div> -->
                        <div class="card-body">
                            <form id="placeForm" method="POST" action="hotSpot.php" enctype="multipart/form-data">
                                <div class="mb-3">
                                    <label for="addName" class="form-label">Hot Spot Name:</label>
                                    <input type="text" class="form-control" id="addName" name="addName" required>
                                </div>
                                <div class="mb-3">
                                    <div class="w-100 d-flex justify-content-between">
                                        <label for="addLatitude" class="form-label text-start">Coordinates:</label>
                                        <div class="text-end">
                                            <button type="button" class="btn btn-secondary btn-sm mb-1" id="getCoordinateBtn">
                                                Get Coordinate
                                            </button>
                                        </div>
                                    </div>
                                    <div class="input-group mb-2">
                                        <span class="input-group-text" style="width: 100px;">Latitude</span>
                                        <input type="number" step="any" class="form-control" id="addLatitude" name="addLatitude" placeholder="e.g., 22.3193" required>
                                    </div>
                                    <div class="input-group mb-2">
                                        <span class="input-group-text" style="width: 100px;">Longitude</span>
                                        <input type="number" step="any" class="form-control" id="addLongitude" name="addLongitude" placeholder="e.g., 114.1694" required>
                                    </div>
                                </div>
                                <div class="mb-3">
                                    <div class="w-100 d-flex justify-content-between">
                                        <label for="addDescription" class="form-label text-start">Description:</label>
                                        <!-- Add AI Generate Description Button -->
                                        <div class="mb-3 text-end">
                                            <button type="button" class="btn btn-secondary btn-sm"
                                                    id="generateAddDescriptionBtn">
                                                <span class="button-text">Generate Description with AI</span>
                                                <div class="spinner-border spinner-border-sm d-none" role="status">
                                                    <span class="visually-hidden">Loading...</span>
                                                </div>
                                            </button>
                                        </div>
                                    </div>
                                    <div class="position-relative">
                                        <textarea class="form-control" id="addDescription" name="addDescription"
                                                  rows='10' required></textarea>
                                        <div id="addLoadingOverlay" class="position-absolute w-100 h-100 d-none"
                                             style="top: 0; left: 0; background: rgba(255, 255, 255, 0.7); display: flex; align-items: center; justify-content: center;">
                                            <div class="spinner-border text-primary" role="status">
                                                <span class="visually-hidden">Loading...</span>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="mb-3">
                                    <label for="image" class="form-label">Cover Image Name:</label>
                                    <input type="text" class="form-control" id="addImageName" name="addImageName"
                                           required>
                                </div>
                                <div class="mb-3">
                                    <label for="addImage" class="form-label">Cover Image (JPEG, JPG, PNG or
                                        SVG):</label>
                                    <input type="file" class="form-control" id="addImage" name="addImage" required
                                           accept=".jpeg,.jpg,.png,.svg">
                                    <div id="fileNames" class="mt-2"></div>
                                </div>
                                <div class="d-flex justify-content-end">
                                    <button type="submit" class="btn btn-primary">Add Place</button>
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
                <h4 class="modal-title">Edit Hot Spot</h4>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <!-- Modal body -->
            <div class="modal-body">
                <div class="col-md-12">
                    <div class="">
                        <!-- <div class="card-header">
                            <h5>Edit Hot Spot</h5>
                        </div> -->
                        <div class="card-body">
                            <form id="editPlaceForm" method="POST" action="hotSpot.php" enctype="multipart/form-data">
                                <div class="mb-3">
                                    <label for="editID" class="form-label">Place ID</label>
                                    <input style='background-color:#f0f0f0' type="text" class="form-control" id="editID"
                                           name="editID" readonly data-bs-toggle="tooltip" title="Read Only">
                                </div>
                                <div class="mb-3">
                                    <label for="editName" class="form-label">Hot Spot Name</label>
                                    <input type="text" class="form-control" id="editName" name="editName" required>
                                </div>
                                <!-- <div class="mb-3">
                                    <label for="editLocation" class="form-label">Location</label>
                                    <input type="text" class="form-control" id="editLocation" name="editLocation"
                                           required>
                                </div> -->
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
<script>
    async function typewriterEffect(text, element) {
        element.value = '';
        const delay = 2;
        let buffer = '';
        const chunkSize = 5;

        for (let i = 0; i < text.length; i += chunkSize) {
            buffer = text.slice(i, i + chunkSize);
            element.value += buffer;
            element.scrollTop = element.scrollHeight;
            await new Promise(resolve => setTimeout(resolve, delay));
        }
    }

    document.getElementById('generateAddDescriptionBtn').onclick = async function () {
        const descriptionTextarea = document.getElementById('addDescription');
        const generateButton = document.getElementById('generateAddDescriptionBtn');
        const buttonText = generateButton.querySelector('.button-text');
        const spinner = generateButton.querySelector('.spinner-border');
        const loadingOverlay = document.getElementById('addLoadingOverlay');
        const placeName = document.getElementById('addName').value;

        if (!placeName) {
            alert('Please enter a place name first.');
            return;
        }

        // Update button state only during generation
        generateButton.disabled = true;
        buttonText.textContent = 'Generating...';
        spinner.classList.remove('d-none');
        descriptionTextarea.disabled = true;
        loadingOverlay.classList.remove('d-none');

        const api1Url = 'http://localhost:3000/api/chat';
        const api2Url = 'ai.php';

        const commonMessage = `You are a tour guide, write a 5-paragraph description for ${placeName} in Hong Kong. Follow this structure:

        Paragraph 1 (Introduction): Start with a vivid hook (e.g., historical significance, natural beauty). Mention its location and why it's iconic.

        Paragraph 2 (Key Attractions): List 3 must-see spots (e.g., landmarks, museums, viewpoints).

        Paragraph 3 (Activities/Experiences): Describe activities (e.g., hiking, guided tours, cultural events).

        Paragraph 4 (Practical Info): Include best time to visit, entry fees, and travel tips.

        Paragraph 5 (Call to Action): End with a persuasive reason to visit and a memorable closing line.

        no need any irrelevant wording in your response, no need * to represent bold, NO NEED FORMATTING, write 250 - 300 words in total.`;

        const api1Payload = {
            method: 'POST',
            headers: {'Content-Type': 'application/json'},
            body: JSON.stringify({
                messages: [
                    {role: 'user', content: commonMessage}
                ],
                temperature: 1.5
            })
        };

        const api2Payload = {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json'
            },
            body: JSON.stringify({
                message: commonMessage
            })
        };

        let data = null;

        try {
            const response1 = await fetch(api1Url, api1Payload);

            if (!response1.ok) {
                throw new Error(await response1.text());
            }

            data = await response1.json();
            await typewriterEffect(data.response, descriptionTextarea);
            console.log("Deepseek is used");
            console.log(`Temperature: 1.5`);

        } catch (error) {
            console.error('API 1 Generation error:', error);
            console.log('Attempting API 2...');

            try {
                const response2 = await fetch(api2Url, api2Payload);

                if (!response2.ok) {
                    throw new Error(await response2.text());
                }

                data = await response2.json();
                await typewriterEffect(data.response, descriptionTextarea);
                console.log("GPT4 is used")

            } catch (error) {
                console.error('API 2 Generation error:', error);
                alert('Failed to generate description using either API. Please try again.');
            }
        } finally {
            // Reset all states after completion
            generateButton.disabled = false;
            buttonText.textContent = 'Generate Description with AI';
            spinner.classList.add('d-none');
            loadingOverlay.classList.add('d-none');
            descriptionTextarea.disabled = false;
        }
    };

</script>
</body>

</html>