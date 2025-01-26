<?php
include 'databaseConnection.php';
?>

<?php
if (isset($_GET['id'])) {
    $id = $_GET['id'];
    $sql = "SELECT * FROM hot_spot WHERE HotSpotId = '$id'";
    $result = mysqli_query($conn, $sql);
    $place = mysqli_fetch_assoc($result);

    if (isset($_GET['del'])){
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

    if (isset($_GET['setCover'])){
        $cover = $_GET['setCover'];
        $dir = "../uploads/HotSpot/";
        $files = scandir($dir);
        $files = array_diff($files, array('.', '..'));
        foreach ($files as $file) {
            if (strpos($file, $id) !== false && $file == $cover) {
                $sql = "UPDATE hot_spot SET CoverImage = '$cover' WHERE HotSpotId = '$id'";
                if (mysqli_query($conn, $sql)) {
                    echo "<script>location.href='viewHotSpot.php?id=$id';</script>";
                }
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
                echo "<script>console.log('Error: ".print_r($_FILES['addImage']['error'], true)."');</script>";
            }
        }
    }

    if (isset($_POST['editDesc'])) {
        $desc = $_POST['editDesc'];
        //remove all the quote sign in $desc first
        $desc = str_replace("'", "", $desc);
        $desc = str_replace('"', '', $desc);
        $desc = nl2br($desc);
        $sql = "UPDATE hot_spot SET Description = '$desc' WHERE HotSpotId = '$id'";
        if (mysqli_query($conn, $sql)) {
            echo "<script>location.href='viewHotSpot.php?id=$id';</script>";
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
    <title>AR Geospatial Management System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
    <link rel="stylesheet" href="../css/modelAnchor.css">
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">
    <script src="../js/darkModeControl.js"></script>
    <script src="../js/viewHotSpot.js"></script>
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
                        <a class="nav-link" href="model.php">Model</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link active" aria-current="page" href="hotSpot.php">Hot Spot</a>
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

    
    <div class="container mt-4" style='min-height: 85vh;'>
        <div class="row">
            <div class="col-md-12">
            <a href='hotSpot.php' id='viewHotSpot_back'><- Back to List</a>
                <div class="card mt-2">
                    <div class="card-header">
                        <?php 
                            echo "<h5>" . $place['Name'] . "</h5>";
                        ?>
                    </div>
                    <div class="card-body">
                        <div class="text-end">
                            <button class='btn btn-primary btn-sm' data-bs-toggle="modal" data-bs-target="#ImageModal">Manage Image(s)<i class='material-icons ms-1' style='font-size:inherit;position:relative;top:2px'>manage_search</i></button>
                        </div>
                        <div class="text-center">
                           
                            <?php
                                $dir = "../uploads/HotSpot/";
                                $files = scandir($dir);
                                $files = array_diff($files, array('.', '..'));
                                foreach ($files as $file) {
                                    if (strpos($file, $id) !== false) {
                                        echo "<img src='" . $dir . $file . "' class='img-fluid mt-1 ms-1 me-1 rounded' style='height: 300px'>";
                                    }
                                }
                            ?>
                        </div>
                        
                        <?php
                            echo "<h5 class='mt-3'>Hot Spot ID</h5>";
                            echo "<p class='mt-3'>{$place['HotSpotID']}</p>";
                            echo "<h5 class='mt-3'>Name</h5>";
                            echo "<p class='mt-3'>{$place['Name']}</p>";
                            echo "<h5 class='mt-3'>Location</h5>";
                            echo "<p class='mt-3'>{$place['Location']}</p>";
                            echo "<h5>Description<i class='material-icons ms-1' style='font-size:inherit;position:relative;top:2px;cursor:pointer' data-bs-toggle=\"modal\" data-bs-target=\"#EditDescModal\">edit</i></h5>";
                            echo "<p class='mt-3'>{$place['Description']}</p>";
                        ?>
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
                    <div class="text-end">
                        <button class='btn btn-primary btn-sm' onclick="$('#ImageModal').modal('hide'); setTimeout(function() { $('#AddImageModal').modal('show'); }, 10);">Add Image<i class='material-icons' style='font-size:inherit;position:relative;top:2px'>add</i></button>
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
                                        echo "<tr class='align-middle'>";
                                        echo "<td>" . htmlspecialchars($file) . "</td>";
                                        echo "<td class=''><img src='" . $dir . $file . "' class='img-thumbnail rounded' style='height:130px;'></td>"; 
                                        echo "<td>
                                                <button class='btn btn-primary btn-sm' onclick=\"window.open('$dir/$file', '_blank')\">View<i class='material-icons ms-1' style='font-size:inherit;position:relative;top:2px'>visibility</i></button>
                                                <button class='btn btn-success btn-sm' onclick=\"setAsCoverImage('{$place['CoverImage']}','{$id}','{$file}');\">Set as Cover<i class='material-icons ms-1' style='font-size:inherit;position:relative;top:2px'>change_circle</i></button>
                                                <button class='btn btn-danger btn-sm' onclick=\"delImage('{$place['CoverImage']}','{$id}','{$file}');\">Delete<i class='material-icons ms-1' style='font-size:inherit;position:relative;top:2px'>delete</i></button>
                                              </td>";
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
                            <input type="file" class="form-control" id="image" name="image[]" required accept=".jpeg,.jpg,.png,.svg">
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
                                    <button type="button" class="btn btn-secondary btn-sm" id="generateDescriptionBtn">Generate Description with AI</button>
                                </div>
                            </div>
                            <div class="position-relative">
                                <textarea class="form-control" id="editDesc" name="editDesc" rows="15" required><?php echo htmlspecialchars($place['Description']); ?></textarea>
                                <div id="loadingOverlay" class="position-absolute w-100 h-100 d-none" style="top: 0; left: 0; background: rgba(255, 255, 255, 0.7); display: flex; align-items: center; justify-content: center;">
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
        document.getElementById('generateDescriptionBtn').onclick = async function() {
            const descriptionTextarea = document.getElementById('editDesc');
            const generateButton = document.getElementById('generateDescriptionBtn');
            const loadingOverlay = document.getElementById('loadingOverlay');
            
            generateButton.classList.add('loading');
            descriptionTextarea.disabled = true;
            loadingOverlay.classList.remove('d-none');
            
            try {
                const response = await fetch('http://localhost:3000/api/chat', {
                    method: 'POST',
                    headers: { 'Content-Type': 'application/json' },
                    body: JSON.stringify({
                        messages: [
                            { role: 'user', content: `You are a tour guide, write a 5-paragraph description for <?php echo htmlspecialchars($place['Name']); ?> in Hong Kong. Follow this structure:

                                                    Paragraph 1 (Introduction): Start with a vivid hook (e.g., historical significance, natural beauty). Mention its location and why it’s iconic.

                                                    Paragraph 2 (Key Attractions): List 3 must-see spots (e.g., landmarks, museums, viewpoints).

                                                    Paragraph 3 (Activities/Experiences): Describe activities (e.g., hiking, guided tours, cultural events).

                                                    Paragraph 4 (Practical Info): Include best time to visit, entry fees, and travel tips.

                                                    Paragraph 5 (Call to Action): End with a persuasive reason to visit and a memorable closing line."
                                                    no need any irrelevant wording in your response, no need * to represent bold, NO NEED FORMATTING, the max output token is 8K, write as long as possibe but dont exceed it (8K max token output)` }
                        ],
                        temperature: 0.7
                    })
                });

                if (!response.ok) throw new Error(await response.text());
                
                const data = await response.json();
                descriptionTextarea.value = data.response;
                
            } catch (error) {
                console.error('AI Generation error:', error);
                alert('Failed to generate description. Please try again.');
            } finally {
                generateButton.classList.remove('loading');
                descriptionTextarea.disabled = false;
                loadingOverlay.classList.add('d-none');
            }
        };
    </script>
</body>

</html>
