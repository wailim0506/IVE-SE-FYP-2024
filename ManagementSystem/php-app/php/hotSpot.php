<?php
include 'databaseConnection.php';
?>

<?php
if (isset($_POST['addName']) && isset($_POST['addLocation']) && isset($_POST['addDescription']) && isset($_FILES['addImage'])) {  
    $sql = "SELECT COUNT(HotSpotID) AS total FROM hot_spot";
    $result = mysqli_query($conn, $sql);
    $row = mysqli_fetch_assoc($result);
    $newID = $row['total'] + 1;
    $newID = "H" . str_pad($newID, 5, "0", STR_PAD_LEFT);

    $uploads_dir = '../uploads/HotSpot';
    $file_name = "";
    foreach ($_FILES['addImage']['name'] as $key => $image) {
        $tmp_name = $_FILES['addImage']['tmp_name'][$key];
        $file_extension = pathinfo($image, PATHINFO_EXTENSION);
        $file_name = $newID . "_" . $_POST['addImageName'] . "." . $file_extension;
        $target_path = "$uploads_dir/$file_name";
        if (move_uploaded_file($tmp_name, $target_path)) {
            echo "<script>console.log('File uploaded successfully!');</script>";
        } else {
            echo "<script>console.log('Failed to upload file!');</script>";
            echo "<script>console.log('Error: ".print_r($_FILES['addImage']['error'], true)."');</script>";
        }
    }

    $name = mysqli_real_escape_string($conn, $_POST['addName']);
    $location = mysqli_real_escape_string($conn, $_POST['addLocation']);
    $description = mysqli_real_escape_string($conn, $_POST['addDescription']);
    
    $sql = "INSERT INTO hot_spot (HotSpotID, name, location, description, coverImage) VALUES ('$newID', '$name', '$location', '$description', '$file_name')";
    if (mysqli_query($conn, $sql)) {
        echo "<script>console.log('Hot Spot added successfully!');</script>";
        echo "<script>location.href='hotSpot.php?alert=addSuccess&id={$newID}';</script>";
    } else {
        echo "<script>console.log('Failed to add tourist place!');</script>";
    }

} elseif (isset($_POST['editID']) && isset($_POST['editName']) && isset($_POST['editLocation'])) {
    $id = $_POST['editID'];
    $name = $_POST['editName'];
    $location = $_POST['editLocation'];

    $sql = "UPDATE hot_spot SET Name='$name', Location='$location' WHERE HotSpotID='$id'";
    $result = mysqli_query($conn, $sql);
    if ($result) {
        echo "<script>console.log('Tourist place updated successfully!');</script>";
        echo "<script>location.href='hotSpot.php?alert=editSuccess&id={$id}';</script>";
    } else {
        echo "<script>console.log('Failed to update tourist place!');</script>";
    }
} else if (isset($_GET['del'])) {
    $id = $_GET['del'];

    $sql = "UPDATE hot_spot SET status='deleted' WHERE HotSpotID='$id'";
    $result = mysqli_query($conn, $sql);
    if ($result) {
        echo "<script>console.log('Tourist place deleted successfully!');</script>";
        echo "<script>location.href='hotSpot.php?alert=delSuccess&id={$id}';</script>";
    } else {
        echo "<script>console.log('Failed to delete tourist place!');</script>";
    }
}else if (isset($_GET['alert'])){
    $alert = $_GET['alert'];
    $id = $_GET['id'];
    if ($alert == 'editSuccess') {
        echo "<div class='alert alert-success alert-dismissible fade show ms-1 me-1 text-center' role='alert' style='position: fixed; bottom: 0; left: 50%; transform: translateX(-50%); width: 80%; z-index: 100;'>";
        echo " Hot Spot {$id} updated successfully!";
    }else if($alert == 'delSuccess'){
        echo "<div class='alert alert-danger alert-dismissible fade show ms-1 me-1 text-center' role='alert' style='position: fixed; bottom: 0; left: 50%; transform: translateX(-50%); width: 80%; z-index: 100;'>";
        echo " Hot Spot {$id} deleted successfully!";
    }else if($alert == 'addSuccess'){
        echo "<div class='alert alert-success alert-dismissible fade show ms-1 me-1 text-center' role='alert' style='position: fixed; bottom: 0; left: 50%; transform: translateX(-50%); width: 80%; z-index: 100;'>";
        echo " Hot Spot {$id} added successfully!";
    }
    echo  "<button type='button' class='btn-close d-none' data-bs-dismiss='alert' aria-label='Close'></button></div>";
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

</head>

<body>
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
                                        $sql = "SELECT * FROM hot_spot WHERE status='active'";
                                        $result = mysqli_query($conn, $sql);
                                        $resultCheck = mysqli_num_rows($result);
                                        if (isset($_GET['ID'])) {
                                        
                                            $id = $_GET['ID'];
                                            if ($id == 'all'){
                                                echo "<option value='all' selected>All</option>";
                                                for ($i=0; $i < $resultCheck; $i++) { 
                                                    $row = mysqli_fetch_assoc($result);
                                                    echo "<option value='".$row['HotSpotID']."'>".$row['HotSpotID']."</option>";
                                                }
                                            }else{
                                                echo "<option value='all'>All</option>";
                                                for ($i=0; $i < $resultCheck; $i++) { 
                                                    $row = mysqli_fetch_assoc($result);
                                                    if ($id == $row['HotSpotID']) {
                                                        echo "<option value='".$row['HotSpotID']."' selected>".$row['HotSpotID']."</option>";
                                                    }else{
                                                        echo "<option value='".$row['HotSpotID']."'>".$row['HotSpotID']."</option>";
                                                    }
                                                }
                                            }
                                        }else{
                                            echo "<option value='all' selected>All</option>";
                                                for ($i=0; $i < $resultCheck; $i++) { 
                                                    $row = mysqli_fetch_assoc($result);
                                                    echo "<option value='".$row['HotSpotID']."'>".$row['HotSpotID']."</option>";
                                                }
                                        };
                                    ?>
                                </select>
                                <button class="btn btn-primary btn-sm d-flex align-items-center ms-2" data-bs-toggle="modal" data-bs-target="#AddModal">
                                    Add Place<i class='material-icons ms-1' style='font-size:inherit'>add</i>
                                </button>
                                <button class="btn btn-sm ms-1 text-light d-flex align-items-center" onclick="location.href='hotSpot.php'" style="background-color:teal">
                                    Refresh<i class='material-icons ms-1' style='font-size:inherit'>refresh</i>
                                </button>
                            </div>
                        </div>
                        <div class="card-body">
                            <div>
                                <table class="table table-striped">
                                    <thead>
                                        <tr>
                                            <th class="text-center">ID</th>
                                            <th class="text-center">Name</th>
                                            <th class="text-center">Location</th>
                                            <th class="text-center">Cover Image</th>
                                            <th class="text-center">Actions</th>
                                        </tr>
                                    </thead>
                                    <tbody id="placeList">
                                        <?php 
                                            $sql = "SELECT * FROM hot_spot WHERE status='active'";
                                            if (isset($_GET['ID'])){
                                                $id = $_GET['ID'];
                                                if ($id != 'all') {
                                                    $sql = "SELECT * FROM hot_spot WHERE HotSpotID='$id' AND status='active'";
                                                }
                                            }
                                            $result = mysqli_query($conn, $sql);
                                            $resultCheck = mysqli_num_rows($result);
                                        
                                            if ($resultCheck > 0) {
                                                while ($row = mysqli_fetch_assoc($result)) {
                                                    echo "<tr class='align-middle'>";
                                                    echo "<td class='id text-center'>".$row['HotSpotID']."</td>";
                                                    echo "<td class='name text-center'>".$row['Name']."</td>";
                                                    echo "<td class='location text-center'>".$row['Location']."</td>";
                                                    echo "<td class='text-center'><img src='../uploads/HotSpot/".$row['CoverImage']."' alt='".$row['Name']."' style='width: 250px; height: auto;' class='rounded'></td>";
                                                    echo "<td class='text-center'>";
                                                    echo "<div class='action-buttons'>";
                                                    echo "<a href='viewHotSpot.php?id=".$row['HotSpotID']."' class='btn btn-info btn-sm'>View<i class='material-icons'>visibility</i></a>";
                                                    echo "<button class='btn btn-warning btn-sm editBtn' data-bs-toggle='modal' data-bs-target='#EditModal'>Edit<i class='material-icons'>edit</i></button>";
                                                    echo "<button class='btn btn-danger btn-sm delBtn'>Delete<i class='material-icons'>delete</i></button>";
                                                    echo "</div>";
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
                                        <label for="addLocation" class="form-label">Location:</label>
                                        <input type="text" class="form-control" id="addLocation" name="addLocation" required>
                                    </div>
                                    <div class="mb-3">
                                        <div class="w-100 d-flex justify-content-between">
                                            <label for="addDescription" class="form-label text-start">Description:</label>
                                            <!-- Add AI Generate Description Button -->
                                            <div class="mb-3 text-end">
                                                <button type="button" class="btn btn-secondary btn-sm" id="generateAddDescriptionBtn">
                                                    <span class="button-text">Generate Description with AI</span>
                                                    <div class="spinner-border spinner-border-sm d-none" role="status">
                                                        <span class="visually-hidden">Loading...</span>
                                                    </div>
                                                </button>
                                            </div>
                                        </div>
                                        <div class="position-relative">
                                            <textarea class="form-control" id="addDescription" name="addDescription" rows='10' required></textarea>
                                            <div id="addLoadingOverlay" class="position-absolute w-100 h-100 d-none" style="top: 0; left: 0; background: rgba(255, 255, 255, 0.7); display: flex; align-items: center; justify-content: center;">
                                                <div class="spinner-border text-primary" role="status">
                                                    <span class="visually-hidden">Loading...</span>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="mb-3">
                                        <label for="image" class="form-label">Cover Image Name:</label>
                                        <input type="text" class="form-control" id="addImageName" name="addImageName" required>
                                    </div>
                                    <div class="mb-3">
                                        <label for="addImage" class="form-label">Cover Image (JPEG, JPG, PNG or SVG):</label>
                                        <input type="file" class="form-control" id="addImage" name="addImage[]"  required accept=".jpeg,.jpg,.png,.svg">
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
                                        <input style='background-color:#f0f0f0' type="text" class="form-control" id="editID" name="editID" readonly data-bs-toggle="tooltip" title="Read Only">
                                    </div>
                                    <div class="mb-3">
                                        <label for="editName" class="form-label">Hot Spot Name</label>
                                        <input type="text" class="form-control" id="editName" name="editName" required>
                                    </div>
                                    <div class="mb-3">
                                        <label for="editLocation" class="form-label">Location</label>
                                        <input type="text" class="form-control" id="editLocation" name="editLocation" required>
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

        document.getElementById('generateAddDescriptionBtn').onclick = async function() {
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
            
            try {
                const response = await fetch('ai.php', {
                    method: 'POST',
                    headers: {
                        'Content-Type': 'application/json'
                    },
                    body: JSON.stringify({
                            message: `You are a tour guide, write a 5-paragraph description for ${placeName} in Hong Kong. Follow this structure:

                                Paragraph 1 (Introduction): Start with a vivid hook (e.g., historical significance, natural beauty). Mention its location and why it's iconic.

                                Paragraph 2 (Key Attractions): List 3 must-see spots (e.g., landmarks, museums, viewpoints).

                                Paragraph 3 (Activities/Experiences): Describe activities (e.g., hiking, guided tours, cultural events).

                                Paragraph 4 (Practical Info): Include best time to visit, entry fees, and travel tips.

                                Paragraph 5 (Call to Action): End with a persuasive reason to visit and a memorable closing line.

                                no need any irrelevant wording in your response, no need * to represent bold, NO NEED FORMATTING, the max output token is 8K, write as long as possible but dont exceed it (8K max token output)`
                        })
                });

                if (!response.ok) throw new Error(await response.text());
                
                const data = await response.json();
                loadingOverlay.classList.add('d-none');
                descriptionTextarea.disabled = false;
                await typewriterEffect(data.response, descriptionTextarea);
                
            } catch (error) {
                console.error('AI Generation error:', error);
                alert('Failed to generate description. Please try again.');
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