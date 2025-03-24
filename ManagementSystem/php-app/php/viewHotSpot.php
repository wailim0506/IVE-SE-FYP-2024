<?php
global $conn;

use controllers\viewHotSpotController;

include 'databaseConnection.php';
include 'controllers/viewHotSpotController.php';

// Check if user is logged in
session_start();
if (!isset($_SESSION['uname']) || empty($_SESSION['uname'])) {
    header('Location: ../index.php');
    exit();
}
$viewHotSpotController = new viewHotSpotController($conn);
?>

<?php
if (isset($_GET['id'])) {
    $id = $_GET['id'];
    echo "<script>localStorage.setItem('hotSpotID', " . json_encode($id) . ");</script>";
    $place = $viewHotSpotController->getOneHotSpot($id);
    if (isset($_GET['del'])) {
        $del = $_GET['del'];
        $dir = "../uploads/HotSpot/";
        $files = scandir($dir);
        $files = array_diff($files, array('.', '..'));
        foreach ($files as $file) {
            if (strpos($file, $id) !== false && $file == $del) {
                unlink($dir . $file);
                echo "<script>location.href='viewHotSpot.php?id=$id';</script>";
            }
        }
    }

    if (isset($_GET['setCover'])) {
        $cover = $_GET['setCover'];
        $dir = "../uploads/HotSpot/";
        $files = scandir($dir);
        $files = array_diff($files, array('.', '..'));
        foreach ($files as $file) {
            if (strpos($file, $id) !== false && $file == $cover) {
                $viewHotSpotController->setCover($id, $cover);
            }
        }
    }

    if (isset($_FILES['image'])) {
        $uploads_dir = '../uploads/HotSpot';

        $dir = "../uploads/HotSpot/";
        $files = scandir($dir);
        $files = array_diff($files, array('.', '..'));

        foreach ($_FILES['image']['name'] as $key => $image) {
            $tmp_name = $_FILES['image']['tmp_name'][$key];
            $file_extension = pathinfo($image, PATHINFO_EXTENSION);
            $file_name = $id . "_" . $_POST['addImageName'] . "." . $file_extension;
            $target_path = "$uploads_dir/$file_name";
            if (move_uploaded_file($tmp_name, $target_path)) {
                echo "<script>console.log('File uploaded successfully!');</script>";
                echo "<script>location.href='viewHotSpot.php?id=$id';</script>";
            } else {
                echo "<script>console.log('Failed to upload file!');</script>";
                echo "<script>console.log('Error: " . print_r($_FILES['addImage']['error'], true) . "');</script>";
            }
        }
    }

    if (isset($_POST['editDesc'])) {
        $desc = $_POST['editDesc'];
        $desc = str_replace("'", "", $desc);
        $desc = str_replace('"', '', $desc);
        $desc = nl2br($desc);
        $viewHotSpotController->updateDesc($id, $desc);
    }

    if (isset($_POST['editName'])) {
        $name = $_POST['editName'];
        $viewHotSpotController->renameHotSpot($id, $name);
    }

    if (isset($_POST['editName'])) {
        $name = $_POST['editName'];
        $viewHotSpotController->renameHotSpot($id, $name);
    }

    if (isset($_POST['editScope'])) {
        $scope = $_POST['editScope'];
        $viewHotSpotController->editHotSpotScope($id, $scope);
    }

    if (isset($_POST['editLat']) && isset($_POST['editLong'])) {
        $latitude = $_POST['editLat'];
        $longitude = $_POST['editLong'];
        $viewHotSpotController->updateCoordinate($id, $latitude, $longitude);
    }

    if (isset($_GET['alert'])) {
        $alert = $_GET['alert'];
        if ($alert == 'desc') {
            echo "<div class='alert alert-success alert-dismissible fade show ms-1 me-1 text-center' role='alert' style='position: fixed; bottom: 0; left: 50%; transform: translateX(-50%); width: 80%; z-index: 100;'>";
            echo " Description updated successfully!";
            echo "</div>";
            echo "<script>
                setTimeout(function() {
                    document.querySelector('.alert').classList.remove('show');
                }, 2000);
            </script>";
        } elseif ($alert == 'name') {
            echo "<div class='alert alert-success alert-dismissible fade show ms-1 me-1 text-center' role='alert' style='position: fixed; bottom: 0; left: 50%; transform: translateX(-50%); width: 80%; z-index: 100;'>";
            echo " Name updated successfully!";
            echo "</div>";
            echo "<script>
                setTimeout(function() {
                    document.querySelector('.alert').classList.remove('show');
                }, 2000);
            </script>";
        } elseif ($alert == 'coor') {
            echo "<div class='alert alert-success alert-dismissible fade show ms-1 me-1 text-center' role='alert' style='position: fixed; bottom: 0; left: 50%; transform: translateX(-50%); width: 80%; z-index: 100;'>";
            echo " Coordinate updated successfully!";
            echo "</div>";
            echo "<script>
                setTimeout(function() {
                    document.querySelector('.alert').classList.remove('show');
                }, 2000);
            </script>";
        }
    }
} else {
    echo "<script>location.href='hotSpot.php';</script>";
}
?>


<!DOCTYPE html>
<html id="html" lang="en" data-bs-theme="light">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>AR Geospatial Management System - View Hot Spot</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
    <link rel="stylesheet" href="../css/modelAnchor.css">
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">
    <script src="../js/viewHotSpot.js"></script>
    <link rel="stylesheet" href="../css/styles.css">
    <link rel="stylesheet" href="../css/shared-styles.css">
    <link rel="stylesheet" href="../css/viewHotSpot.css">
    <link rel="icon" type="image/x-icon" href="/favicon.ico">
    <script src="../js/tooltip.js"></script>

</head>

<body>
<?php include 'components/header.php'; ?>
<?php include 'components/navbar.php'; ?>

<div class="main">
    <div class="container mt-4">
        <div class="animated-fade">
            <a href='hotSpot.php' id='viewHotSpot_back'>
                <i class="material-icons me-1">arrow_back</i>
                Back to List
            </a>

            <div class="card mt-3">
                <div class="card-header d-flex justify-content-between align-items-center">
                    <h5 class="mb-0 ms-1"><?php echo $place['Name']; ?></h5>
                    <button class='btn btn-primary btn-sm' data-bs-toggle="modal" data-bs-target="#ImageModal">
                        <i class='material-icons me-1' style='font-size:inherit'>manage_search</i>
                        Manage Images
                    </button>
                </div>

                <div class="card-body">
                    <div class="carousel-container">
                        <div id="imageCarousel" class="carousel slide" data-bs-ride="carousel">
                            <div class="carousel-indicators">
                                <?php
                                $dir = "../uploads/HotSpot/";
                                $files = scandir($dir);
                                $files = array_diff($files, array('.', '..'));
                                $fileArray = array();
                                foreach ($files as $file) {
                                    if (strpos($file, $id) !== false) {
                                        $fileArray[] = $file;
                                    }
                                }
                                foreach ($fileArray as $index => $file) {
                                    echo '<button type="button" data-bs-target="#imageCarousel" data-bs-slide-to="' . $index . '" ' .
                                        ($index === 0 ? 'class="active"' : '') . '></button>';
                                }
                                ?>
                            </div>
                            <div class="carousel-inner">
                                <?php
                                foreach ($fileArray as $index => $file) {
                                    echo '<div class="carousel-item ' . ($index === 0 ? 'active' : '') . '">';
                                    echo '<img src="' . $dir . $file . '" class="d-block" alt="Hot spot image">';
                                    echo '</div>';
                                }
                                ?>
                            </div>
                            <button class="carousel-control-prev" type="button" data-bs-target="#imageCarousel"
                                    data-bs-slide="prev">
                                <span class="carousel-control-prev-icon" aria-hidden="true"></span>
                                <span class="visually-hidden">Previous</span>
                            </button>
                            <button class="carousel-control-next" type="button" data-bs-target="#imageCarousel"
                                    data-bs-slide="next">
                                <span class="carousel-control-next-icon" aria-hidden="true"></span>
                                <span class="visually-hidden">Next</span>
                            </button>
                        </div>
                    </div>

                    <div class="detail-section">
                        <h5>Hot Spot ID</h5>
                        <p><?php echo $place['HotSpotID']; ?></p>

                        <h5>Name
                            <i class='material-icons ms-2' style='font-size:inherit;cursor:pointer'
                               data-bs-toggle="modal" data-bs-target="#EditNameModal">edit</i></h5>
                        <p><?php echo $place['Name']; ?></p>

                        <h5>Coordinate
                            <i class='material-icons ms-2' style='font-size:inherit;cursor:pointer'
                               data-bs-toggle="modal" data-bs-target="#EditCoorModal">edit</i>
                        </h5>
                        <p><?php echo $place['latitude']; ?>, <?php echo $place['longitude']; ?></p>

                        <h5>Scope
                            <i class='material-icons ms-2' style='font-size:inherit;cursor:pointer'
                               data-bs-toggle="modal" data-bs-target="#EditScopeModal">edit</i>
                        </h5>
                        <p><?php echo $place['Scope']; ?></p>

                        <h5>
                            Description
                            <i class='material-icons ms-2' style='font-size:inherit;cursor:pointer'
                               data-bs-toggle="modal" data-bs-target="#EditDescModal">edit</i>
                            <button id="convertToAudioBtn" class="btn btn-secondary btn-sm ms-3">Convert to Audio
                            </button>
                        </h5>
                        <p id="ddd"><?php echo $place['Description']; ?></p>
                        <?php
                        echo "<script>localStorage.setItem('desc', " . json_encode(str_replace(array("\r", "\n"), '', str_replace('<br />', '', $place['Description']))) . ");</script>";
                        echo "<script>localStorage.setItem('placeName', " . json_encode($place['Name']) . ");</script>";
                        ?>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Image Modal -->
<div class="modal fade" id="ImageModal">
    <div class="modal-dialog modal-lg modal-dialog-centered">
        <div class="modal-content">
            <!-- Modal Header -->
            <div class="modal-header">
                <h4 class="modal-title">Image(s) of <?php echo htmlspecialchars($place['Name']); ?></h4>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <!-- Modal body -->
            <div class="modal-body">
                <div class="text-end mb-2">
                    <button class='btn btn-primary btn-sm'
                            onclick="$('#ImageModal').modal('hide'); setTimeout(function() { $('#AddImageModal').modal('show'); }, 10);">
                        Add Image<i class='material-icons' style='font-size:inherit;position:relative;top:2px'>add</i>
                    </button>
                </div>

                <div class="table-info mb-2">
                    <small class="text-muted d-flex align-items-center">
                        <span class="color-indicator"></span>
                        Rows highlighted in light green indicate the current cover image
                    </small>
                </div>

                <table class="table table-striped table-rounded">
                    <thead>
                    <tr>
                        <th style='width:30%;'>Image Name</th>
                        <th style='width:30%;'>Preview</th>
                        <th>Actions</th>
                    </tr>
                    </thead>
                    <tbody>
                    <?php
                    $dir = "../uploads/HotSpot/";
                    $files = scandir($dir);
                    $files = array_diff($files, array('.', '..'));
                    foreach ($files as $file) {
                        if (strpos($file, $id) !== false) {
                            $isCoverImage = ($file === $place['CoverImage']);
                            echo "<tr class='align-middle " . ($isCoverImage ? "cover-image-row" : "") . "'>";
                            echo "<td>" . htmlspecialchars($file) . ($isCoverImage ? " (Cover Image)" : "") . "</td>";
                            echo "<td class=''><img src='" . $dir . $file . "' class='img-thumbnail rounded' style='height:130px;'></td>";
                            echo "<td>
                                                <div class='action-buttons'>
                                                    <button class='btn btn-primary btn-sm' onclick=\"window.open('$dir/$file', '_blank')\">View<i class='material-icons ms-1' style='font-size:inherit;position:relative;top:2px'>visibility</i></button>";
                            if (!$isCoverImage) {
                                echo "<button class='btn btn-success btn-sm' onclick=\"setAsCoverImage('{$place['CoverImage']}','{$id}','{$file}');\">Set as Cover<i class='material-icons ms-1' style='font-size:inherit;position:relative;top:2px'>change_circle</i></button>
                                                  <button class='btn btn-danger btn-sm' onclick=\"delImage('{$place['CoverImage']}','{$id}','{$file}');\">Delete<i class='material-icons ms-1' style='font-size:inherit;position:relative;top:2px'>delete</i></button>";
                            } else {
                                echo "<button class='btn btn-success btn-sm' disabled title='This is already the cover image'>Set as Cover<i class='material-icons ms-1' style='font-size:inherit;position:relative;top:2px'>change_circle</i></button>
                                                  <button class='btn btn-danger btn-sm' disabled title='Cannot delete cover image'>Delete<i class='material-icons ms-1' style='font-size:inherit;position:relative;top:2px'>delete</i></button>";
                            }
                            echo "</div></td>";
                            echo "</tr>";
                        }
                    }
                    ?>
                    </tbody>
                </table>
            </div>
            <!-- Modal footer -->
            <div class="modal-footer">
                <button type="button" class="btn btn-primary btn-sm" data-bs-dismiss="modal">Close</button>
            </div>
        </div>
    </div>
</div>

<!-- Add Image Modal -->
<div class="modal fade" id="AddImageModal">
    <div class="modal-dialog modal-lg modal-dialog-centered">
        <div class="modal-content">
            <!-- Modal Header -->
            <div class="modal-header">
                <h4 class="modal-title">Add Image to <?php echo htmlspecialchars($place['Name']); ?></h4>
                <button type="button" class="btn-close" data-bs-dismiss="modal" onclick="location.reload();"></button>
            </div>
            <!-- Modal body -->
            <div class="modal-body">
                <!-- <form action="viewHotSpot.php" method="post" enctype="multipart/form-data"> -->
                <?php
                echo "<form action='viewHotSpot.php?id={$id}' method='post' enctype='multipart/form-data'>";
                ?>
                <div class="mb-3">
                    <label for="image" class="form-label">Image Name:</label>
                    <input type="text" class="form-control" id="addImageName" name="addImageName" required>
                </div>
                <div class="mb-3">
                    <label for="image" class="form-label">Select Image (JPEG, JPG, PNG or SVG):</label>
                    <input type="file" class="form-control" id="image" name="image[]" required
                           accept=".jpeg,.jpg,.png,.svg">
                </div>
                <div id="fileNames" class="mt-2"></div>
                <!-- Modal footer -->
                <div class="modal-footer">
                    <button type="submit" class="btn btn-primary">Upload</button>
                </div>
                </form>
            </div>
        </div>
    </div>
</div>

<!-- Edit Desc Modal -->
<div class="modal fade" id="EditDescModal">
    <div class="modal-dialog modal-lg modal-dialog-centered">
        <div class="modal-content">
            <!-- Modal Header -->
            <div class="modal-header">
                <h4 class="modal-title">Edit Description of <?php echo htmlspecialchars($place['Name']); ?></h4>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <!-- Modal body -->
            <div class="modal-body text-center">
                <?php
                echo "<form action='viewHotSpot.php?id={$id}' method='post'>";
                ?>
                <input type="hidden" name="id" value="<?php echo $id; ?>">

                <div class="mb-3">
                    <div class="w-100 d-flex justify-content-between">
                        <label for="editDesc" class="form-label text-start">Description:</label>
                        <!-- Add AI Generate Description Button -->
                        <div class="mb-3 text-end">
                            <button type="button" class="btn btn-secondary btn-sm" id="generateDescriptionBtn">
                                <span class="button-text">Generate Description with AI</span>
                                <div class="spinner-border spinner-border-sm d-none" role="status">
                                    <span class="visually-hidden">Loading...</span>
                                </div>
                            </button>
                        </div>
                    </div>
                    <div class="position-relative">
                        <textarea class="form-control" id="editDesc" name="editDesc" rows="15"
                                  required><?php echo htmlspecialchars($place['Description']); ?></textarea>
                        <div id="loadingOverlay" class="position-absolute w-100 h-100 d-none"
                             style="top: 0; left: 0; background: rgba(255, 255, 255, 0.7); display: flex; align-items: center; justify-content: center;">
                            <div class="spinner-border text-primary" role="status">
                                <span class="visually-hidden">Loading...</span>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Modal footer -->
                <div class="modal-footer">
                    <button type="submit" class="btn btn-primary">Save</button>
                </div>
                </form>
            </div>
        </div>
    </div>
</div>

<!-- Edit Name Modal -->
<div class="modal fade" id="EditNameModal">
    <div class="modal-dialog modal-lg modal-dialog-centered">
        <div class="modal-content">
            <!-- Modal Header -->
            <div class="modal-header">
                <h4 class="modal-title">Edit Name of <?php echo htmlspecialchars($place['Name']); ?></h4>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <!-- Modal body -->
            <div class="modal-body text-center">
                <?php
                echo "<form action='viewHotSpot.php?id={$id}' method='post'>";
                ?>
                <input type="hidden" name="id" value="<?php echo $id; ?>">

                <div class="mb-3">
                    <div class="w-100 d-flex justify-content-between">
                        <label for="editName" class="form-label text-start">Name:</label>
                    </div>
                    <div class="position-relative">
                        <input class="form-control" id="editName" name="editName"
                               value="<?php echo htmlspecialchars($place['Name']); ?>"
                               required>
                    </div>
                </div>

                <!-- Modal footer -->
                <div class="modal-footer">
                    <button type="submit" class="btn btn-primary">Save</button>
                </div>
                </form>
            </div>
        </div>
    </div>
</div>

<!-- Edit Scope Modal -->
<div class="modal fade" id="EditScopeModal">
    <div class="modal-dialog modal-lg modal-dialog-centered">
        <div class="modal-content">
            <!-- Modal Header -->
            <div class="modal-header">
                <h4 class="modal-title">Edit Scope of <?php echo htmlspecialchars($place['Name']); ?></h4>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <!-- Modal body -->
            <div class="modal-body text-center">
                <?php
                echo "<form action='viewHotSpot.php?id={$id}' method='post'>";
                ?>
                <input type="hidden" name="id" value="<?php echo $id; ?>">

                <div class="mb-3">
                    <div class="w-100 d-flex justify-content-between">
                        <label for="editScope" class="form-label text-start">Scope:</label>
                    </div>
                    <div class="position-relative">
                        <input class="form-control" id="editScope" name="editScope"
                               value="<?php echo htmlspecialchars($place['Scope']); ?>"
                               required type="number">
                    </div>
                </div>

                <!-- Modal footer -->
                <div class="modal-footer">
                    <button type="submit" class="btn btn-primary">Save</button>
                </div>
                </form>
            </div>
        </div>
    </div>
</div>


<!-- Edit Coordinate Modal -->
<div class="modal fade" id="EditCoorModal">
    <div class="modal-dialog modal-lg modal-dialog-centered">
        <div class="modal-content">
            <!-- Modal Header -->
            <div class="modal-header">
                <h4 class="modal-title">Edit Coordinate of <?php echo htmlspecialchars($place['Name']); ?></h4>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <!-- Modal body -->
            <div class="modal-body text-center">
                <?php
                echo "<form action='viewHotSpot.php?id={$id}' method='post'>";
                ?>
                <input type="hidden" name="id" value="<?php echo $id; ?>">

                <div class="mb-3">
                    <div class="w-100 d-flex justify-content-between">
                        <label for="editLat" class="form-label text-start">Latitude:</label>
                    </div>
                    <div class="position-relative">
                        <input class="form-control" id="editLat" type="number" step="any" name="editLat"
                               value="<?php echo htmlspecialchars($place['latitude']); ?>"
                               required>
                    </div>
                </div>

                <div class="mb-3">
                    <div class="w-100 d-flex justify-content-between">
                        <label for="editLong" class="form-label text-start">Longitude:</label>
                    </div>
                    <div class="position-relative">
                        <input class="form-control" type="number" step="any" id="editLong" name="editLong"
                               value="<?php echo htmlspecialchars($place['longitude']); ?>"
                               required>
                    </div>
                </div>

                <!-- Modal footer -->
                <div class="modal-footer">
                    <button type="submit" class="btn btn-primary">Save</button>
                </div>
                </form>
            </div>
        </div>
    </div>
</div>
<style>
    .dot-flashing {
        position: relative;
        width: 1em;
        height: 1em;
        margin: 0 auto;
    }

    .dot-flashing::before, .dot-flashing::after, .dot-flashing div {
        content: '';
        display: inline-block;
        position: absolute;
        top: 0;
        width: 1em;
        height: 1em;
        border-radius: 50%;
        background: #007bff;
        animation: dotFlashing 1s infinite linear alternate;
    }

    .dot-flashing::before {
        left: -2em;
        animation-delay: 0s;
    }

    .dot-flashing::after {
        left: 2em;
        animation-delay: 1s;
    }

    .dot-flashing div {
        left: 0;
        animation-delay: 0.5s;
    }

    @keyframes dotFlashing {
        0% {
            background: #007bff;
        }
        50%, 100% {
            background: #fff;
        }
    }
</style>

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

    document.getElementById('generateDescriptionBtn').onclick = async function () {
        const descriptionTextarea = document.getElementById('editDesc');
        const generateButton = document.getElementById('generateDescriptionBtn');
        const buttonText = generateButton.querySelector('.button-text');
        const spinner = generateButton.querySelector('.spinner-border');
        const loadingOverlay = document.getElementById('loadingOverlay');

        // Update button state during generation
        generateButton.disabled = true;
        buttonText.textContent = 'Generating...';
        spinner.classList.remove('d-none');
        descriptionTextarea.disabled = true;
        loadingOverlay.classList.remove('d-none');

        const placeName = "<?php echo htmlspecialchars($place['Name']); ?>";

        const api1Url = 'http://localhost:8000/php/Tool/deepseek_api.php';
        const api2Url = 'http://localhost:8000/php/Tool/backUp_ai_api.php';

        const commonMessage = `You are a tour guide, write a 5-paragraph description for ${placeName} in Hong Kong. Follow this structure:

        Paragraph 1 (Introduction): Start with a vivid hook (e.g., historical significance, natural beauty). Mention its location and why it’s iconic.

        Paragraph 2 (Key Attractions): List 3 must-see spots (e.g., landmarks, museums, viewpoints).

        Paragraph 3 (Activities/Experiences): Describe activities (e.g., hiking, guided tours, cultural events).

        Paragraph 4 (Practical Info): Include best time to visit, entry fees, and travel tips.

        Paragraph 5 (Call to Action): End with a persuasive reason to visit and a memorable closing line."
        no need any irrelevant wording in your response, no need * to represent bold, NO NEED FORMATTING, write 250 - 300 words in total`;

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

                console.log("GPT4 is used");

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
