<?php
global $conn;

use controllers\modelController;

include 'databaseConnection.php';
include 'controllers/modelController.php';
// Check if user is logged in
session_start();
if (!isset($_SESSION['uname']) || empty($_SESSION['uname'])) {
    header('Location: ../index.php');
    exit();
}
$modelController = new modelController($conn);
?>

<?php
if (isset($_POST['addName']) && isset($_FILES['addModel']) && isset($_FILES['addPreview']) && isset($_POST['addDescription'])&& isset($_FILES['addModel_GLB'])) {
    $modelController->addModel(
        $_POST['addName'],
        $_FILES['addModel']['tmp_name'][0],
        $_FILES['addModel']['name'][0],
        $_FILES['addPreview']['tmp_name'],
        $_FILES['addPreview']['name'],
        $_POST['addDescription'],
        $_FILES['addModel_GLB']['tmp_name'][0],
        $_FILES['addModel_GLB']['name'][0]
    );
} else if (isset($_POST['modelID']) && isset($_POST['editName']) && isset($_POST['editDescription'])) {
    $id = $_POST['modelID'];
    $name = $_POST['editName'];
    $description = $_POST['editDescription'];
    $current_model = $modelController->getModelFileNameById($id);
    $current_model_glb = $modelController->getModelFileNameById_GLB($id);
    $current_preview = $modelController->getPreviewImgNameById($id);

    $model_changed = false;
    $model_glb_changed = false;
    $preview_changed = false;
    $file_name = $current_model;
    $file_name_glb = $current_model_glb;
    $preview_name = $current_preview;

    // Handle model file in USDZ if uploaded
    if (isset($_FILES['editModel']) && $_FILES['editModel']['size'] > 0) {
        $model_changed = true;
        $uploads_dir = '../uploads/Model/Model/forIOS';
        $tmp_name = $_FILES['editModel']['tmp_name'];
        $file_extension = pathinfo($_FILES['editModel']['name'], PATHINFO_EXTENSION);
        $file_name = $id . "_" . $name . "." . $file_extension;
        $target_path = "$uploads_dir/$file_name";

        // Delete old model file
        $old_model_path = "$uploads_dir/$current_model";
        if (file_exists($old_model_path)) {
            unlink($old_model_path);
        }

        if (!move_uploaded_file($tmp_name, $target_path)) {
            echo "<script>console.log('Failed to upload new model file!');</script>";
            exit;
        }
    }

    // Handle model file in GLB if uploaded
    if (isset($_FILES['editModel_GLB']) && $_FILES['editModel_GLB']['size'] > 0) {
        $model_glb_changed = true;
        $uploads_dir = '../uploads/Model/Model';
        $tmp_name = $_FILES['editModel_GLB']['tmp_name'];
        $file_extension = pathinfo($_FILES['editModel_GLB']['name'], PATHINFO_EXTENSION);
        $file_name_glb = $id . "_" . $name . "." . $file_extension;
        $target_path = "$uploads_dir/$file_name_glb";

        // Delete old model file
        $old_model_path = "$uploads_dir/$current_model_glb";
        if (file_exists($old_model_path)) {
            unlink($old_model_path);
        }

        if (!move_uploaded_file($tmp_name, $target_path)) {
            echo "<script>console.log('Failed to upload new model file!');</script>";
            exit;
        }
    }

    // Handle preview image if uploaded
    if (isset($_FILES['editPreview']) && $_FILES['editPreview']['size'] > 0) {
        $preview_changed = true;
        $uploads_dir = '../uploads/Model/Preview';
        $preview_extension = pathinfo($_FILES['editPreview']['name'], PATHINFO_EXTENSION);
        $preview_name = $id . "_" . $name . "." . $preview_extension;
        $target_path = "$uploads_dir/$preview_name";

        // Delete old preview file
        $old_preview_path = "$uploads_dir/$current_preview";
        if (file_exists($old_preview_path)) {
            unlink($old_preview_path);
        }

        if (!move_uploaded_file($_FILES['editPreview']['tmp_name'], $target_path)) {
            echo "<script>console.log('Failed to upload new preview image!');</script>";
            exit;
        }
    }

    // If only the name changed but files remain the same, rename the existing files
    if (!$model_changed) {
        $old_model_path = "../uploads/Model/Model/forIOS/$current_model";
        $new_model_name = $id . "_" . $name . "." . pathinfo($current_model, PATHINFO_EXTENSION);
        $new_model_path = "../uploads/Model/Model/forIOS/$new_model_name";
        if (file_exists($old_model_path)) {
            rename($old_model_path, $new_model_path);
            $file_name = $new_model_name;
        }
    }

    if (!$model_glb_changed) {
        $old_model_path = "../uploads/Model/Model/$current_model_glb";
        $new_model_name_glb = $id . "_" . $name . "." . pathinfo($current_model_glb, PATHINFO_EXTENSION);
        $new_model_path_glb = "../uploads/Model/Model/$new_model_name_glb";
        if (file_exists($old_model_path)) {
            rename($old_model_path, $new_model_path_glb);
            $file_name_glb = $new_model_name_glb;
        }
    }

    if (!$preview_changed) {
        $old_preview_path = "../uploads/Model/Preview/$current_preview";
        $new_preview_name = $id . "_" . $name . "." . pathinfo($current_preview, PATHINFO_EXTENSION);
        $new_preview_path = "../uploads/Model/Preview/$new_preview_name";
        if (file_exists($old_preview_path)) {
            rename($old_preview_path, $new_preview_path);
            $preview_name = $new_preview_name;
        }
    }

    $modelController->updateModel($name, $file_name, $preview_name, $id, $description, $file_name_glb);
} else if (isset($_GET['del'])) {
    $id = $_GET['del'];
    $modelController->delModel($id);
} else if (isset($_GET['alert'])) {
    $alert = $_GET['alert'];
    $id = $_GET['id'];
    if ($alert == 'editSuccess') {
        echo "<div class='alert alert-success alert-dismissible fade show ms-1 me-1 text-center' role='alert' style='position: fixed; bottom: 0; left: 50%; transform: translateX(-50%); width: 80%; z-index: 100;'>";
        echo "Model {$id} updated successfully!";
    } else if ($alert == 'delSuccess') {
        echo "<div class='alert alert-danger alert-dismissible fade show ms-1 me-1 text-center' role='alert' style='position: fixed; bottom: 0; left: 50%; transform: translateX(-50%); width: 80%; z-index: 100;'>";
        echo "Model {$id} deleted successfully!";
    } else if ($alert == 'addSuccess') {
        echo "<div class='alert alert-success alert-dismissible fade show ms-1 me-1 text-center' role='alert' style='position: fixed; bottom: 0; left: 50%; transform: translateX(-50%); width: 80%; z-index: 100;'>";
        echo "Model {$id} added successfully!";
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
    <title>AR Geospatial Management System - Model</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">
    <script src="../js/model.js"></script>
    <link rel="stylesheet" href="../css/styles.css">
    <link rel="stylesheet" href="../css/shared-styles.css">
    <link rel="stylesheet" href="../css/model.css">
    <link rel="icon" type="image/x-icon" href="/favicon.ico">
    <script src="../js/tooltip.js"></script>

</head>

<body>
<?php include 'components/header.php'; ?>
<?php include 'components/navbar.php'; ?>

<div class="main">
    <div class="container">
        <div class="row animated-fade">
            <div class="col-md-12">
                <div class="card">
                    <div class="card-header d-flex justify-content-between align-items-center">
                        <h5 class="mb-0">Model List</h5>
                        <div class="d-flex align-items-center gap-2">
                            <button class="btn btn-primary btn-sm d-flex align-items-center" data-bs-toggle="modal"
                                    data-bs-target="#AddModal">
                                <i class="material-icons">add</i>Add Model
                            </button>
                            <button class="btn btn-info btn-sm d-flex align-items-center"
                                    onclick="location.href='model.php'">
                                <i class="material-icons">refresh</i>Refresh
                            </button>
                        </div>
                    </div>
                    <div class="card-body">
                        <div class="table-responsive">
                            <table class="table">
                                <thead>
                                <tr>
                                    <th class="text-center" style="width: 10%">Model ID</th>
                                    <th class="text-center" style="width: 20%">Model Name</th>
                                    <th class="text-center" style="width: 20%">Preview</th>
                                    <th class="text-center" style="width: 20%">Description</th>
                                    <th class="text-center" style="width: 30%">Actions</th>
                                </tr>
                                </thead>
                                <tbody id="modelList">
                                <?php
                                $modelController->getAllModel();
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
                <h4 class="modal-title">Add Model</h4>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>

            <!-- Modal body -->
            <div class="modal-body">
                <div class="col-md-12">
                    <div class="">
                        <div class="card-body">
                            <form id="addModelForm" enctype="multipart/form-data" method="post" action="model.php">
                                <div class="mb-3">
                                    <label for="addName" class="form-label">Model Name</label>
                                    <input type="text" step="any" class="form-control" id="addName" name="addName"
                                           required>
                                </div>
                                <div class="mb-3">
                                    <div class="w-100 d-flex justify-content-between">
                                        <label for="addDescription" class="form-label text-start">Description:</label>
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
                                        <input class="form-control" id="addDescription" name="addDescription" rows="1"
                                               required></input>
                                        <div id="addLoadingOverlay" class="position-absolute w-100 h-100 d-none"
                                             style="top: 0; left: 0; background: rgba(255, 255, 255, 0.7); display: flex; align-items: center; justify-content: center;">
                                            <div class="spinner-border text-primary" role="status">
                                                <span class="visually-hidden">Loading...</span>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="mb-3">
                                    <label for="addModel" class="form-label">Model File (in USDZ Fromat)</label>
                                    <input type="file" class="form-control" id="addModel" name="addModel[]" required
                                           accept=".usdz">
                                </div>
                                <div id="addModelFileNames" class="mt-2"></div>
                                <div class="mb-3">
                                    <label for="addModel" class="form-label">Model File (in GLB Fromat)</label>
                                    <input type="file" class="form-control" id="addModel_GLB" name="addModel_GLB[]" required
                                           accept=".glb">
                                </div>
                                <div id="addModelFileNames_glb" class="mt-2"></div>
                                <div class="mb-3">
                                    <label for="addPreview" class="form-label">Preview Image (JPEG, JPG, PNG or
                                        SVG)</label>
                                    <input type="file" class="form-control" id="addPreview" name="addPreview"
                                           required accept=".jpeg,.jpg,.png,.svg">
                                </div>
                                <div id="addImageFileNames" class="mt-2"></div>
                                <div class="d-flex justify-content-end">
                                    <button type="submit" class="btn btn-primary">Add Model</button>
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
                <h4 class="modal-title">Edit Model</h4>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>

            <!-- Modal body -->
            <div class="modal-body">
                <div class="col-md-12">
                    <div class="">
                        <div class="card-body">
                            <form id="editModelForm" enctype="multipart/form-data" method="post" action="model.php">
                                <div class="mb-3">
                                    <label for="modelID" class="form-label">Model ID</label>
                                    <input type="text" class="form-control" id="modelID" readonly
                                           data-bs-toggle="tooltip" title="Read Only" name="modelID"
                                           style='background-color:#f0f0f0'>
                                </div>
                                <div class="mb-3">
                                    <label for="editName" class="form-label">Model Name</label>
                                    <input type="text" step="any" class="form-control" id="editName" name="editName"
                                           required>
                                </div>
                                <div class="mb-3">
                                    <div class="w-100 d-flex justify-content-between">
                                        <label for="editDescription" class="form-label text-start">Description:</label>
                                        <div class="mb-3 text-end">
                                            <button type="button" class="btn btn-secondary btn-sm"
                                                    id="generateEditDescriptionBtn">
                                                <span class="button-text">Generate Description with AI</span>
                                                <div class="spinner-border spinner-border-sm d-none" role="status">
                                                    <span class="visually-hidden">Loading...</span>
                                                </div>
                                            </button>
                                        </div>
                                    </div>
                                    <div class="position-relative">
                                        <input class="form-control" id="editDescription" name="editDescription" rows="1"
                                               required></input>
                                        <div id="editLoadingOverlay" class="position-absolute w-100 h-100 d-none"
                                             style="top: 0; left: 0; background: rgba(255, 255, 255, 0.7); display: flex; align-items: center; justify-content: center;">
                                            <div class="spinner-border text-primary" role="status">
                                                <span class="visually-hidden">Loading...</span>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="mb-3">
                                    <label for="editModel" class="form-label">Model File (Optional - (in USDZ Fromat))</label>
                                    <input type="file" class="form-control" id="editModel" name="editModel"
                                           accept=".usdz">
                                    <small class="form-text text-muted">Leave empty to keep the existing model
                                        file</small>
                                </div>
                                <div id="editModelFileNames" class="mt-2"></div>
                                <div class="mb-3">
                                    <label for="editModel" class="form-label">Model File (Optional - (in GLB Fromat))</label>
                                    <input type="file" class="form-control" id="editModel_GLB" name="editModel_GLB"
                                           accept=".glb">
                                    <small class="form-text text-muted">Leave empty to keep the existing model
                                        file</small>
                                </div>
                                <div id="editModelFileNames_glb" class="mt-2"></div>
                                <div class="mb-3">
                                    <label for="editPreview" class="form-label">Preview Image (Optional - JPEG, JPG, PNG
                                        or SVG)</label>
                                    <input type="file" class="form-control" id="editPreview" name="editPreview"
                                           accept=".jpeg,.jpg,.png,.svg">
                                    <small class="form-text text-muted">Leave empty to keep the existing preview
                                        image</small>
                                </div>
                        </div>
                        <div id="editImageFileNames" class="mt-2"></div>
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
        const modelName = document.getElementById('addName').value;

        if (!modelName) {
            alert('Please enter a model name first.');
            return;
        }

        generateButton.disabled = true;
        buttonText.textContent = 'Generating...';
        spinner.classList.remove('d-none');
        descriptionTextarea.disabled = true;
        loadingOverlay.classList.remove('d-none');

        const api1Url = 'http://localhost:8000/php/Tool/deepseek_api.php';
        const api2Url = 'http://localhost:8000/php/Tool/backUp_ai_api.php';

        const commonMessage = `Write a description for a 3D model of ${modelName} in 5 - 10 words, no need quotation mark, just word, use simple word that is easy to understand`;

        const api1Payload = {
            method: 'POST',
            headers: {'Content-Type': 'application/json'},
            body: JSON.stringify({
                messages: [
                    {role: 'user', content: commonMessage}
                ],
                temperature: 1.3
            })
        };

        const api2Payload = {
            method: 'POST',
            headers: {'Content-Type': 'application/json'},
            body: JSON.stringify({
                message: commonMessage
            })
        };

        try {
            const response1 = await fetch(api1Url, api1Payload);
            if (!response1.ok) {
                throw new Error(await response1.text());
            }
            const data = await response1.json();
            await typewriterEffect(data.response, descriptionTextarea);
            console.log("Deepseek is used");
            console.log(`Temperature: 1.3`);
        } catch (error) {
            console.error('API 1 Generation error:', error);
            console.log('Attempting API 2...');
            try {
                const response2 = await fetch(api2Url, api2Payload);
                if (!response2.ok) {
                    throw new Error(await response2.text());
                }
                const data = await response2.json();
                await typewriterEffect(data.response, descriptionTextarea);
                console.log("GPT4 is used");
            } catch (error) {
                console.error('API 2 Generation error:', error);
                alert('Failed to generate description using either API. Please try again.');
            }
        } finally {
            generateButton.disabled = false;
            buttonText.textContent = 'Generate Description with AI';
            spinner.classList.add('d-none');
            loadingOverlay.classList.add('d-none');
            descriptionTextarea.disabled = false;
        }
    };

    document.getElementById('generateEditDescriptionBtn').onclick = async function () {
        const descriptionTextarea = document.getElementById('editDescription');
        const generateButton = document.getElementById('generateEditDescriptionBtn');
        const buttonText = generateButton.querySelector('.button-text');
        const spinner = generateButton.querySelector('.spinner-border');
        const loadingOverlay = document.getElementById('editLoadingOverlay');
        const modelName = document.getElementById('editName').value;

        if (!modelName) {
            alert('Please enter a model name first.');
            return;
        }

        generateButton.disabled = true;
        buttonText.textContent = 'Generating...';
        spinner.classList.remove('d-none');
        descriptionTextarea.disabled = true;
        loadingOverlay.classList.remove('d-none');

        const api1Url = 'http://localhost:8000/php/Tool/deepseek_api.php';
        const api2Url = 'http://localhost:8000/php/Tool/backUp_ai_api.php';

        const commonMessage = `Write a description for a 3D model of ${modelName} in 5 - 10 words, no need quotation mark, just word, use simple word that is easy to understand`;

        const api1Payload = {
            method: 'POST',
            headers: {'Content-Type': 'application/json'},
            body: JSON.stringify({
                messages: [
                    {role: 'user', content: commonMessage}
                ],
                temperature: 1.3
            })
        };

        const api2Payload = {
            method: 'POST',
            headers: {'Content-Type': 'application/json'},
            body: JSON.stringify({
                message: commonMessage
            })
        };

        try {
            const response1 = await fetch(api1Url, api1Payload);
            if (!response1.ok) {
                throw new Error(await response1.text());
            }
            const data = await response1.json();
            await typewriterEffect(data.response, descriptionTextarea);
            console.log("Deepseek is used");
            console.log(`Temperature: 1.3`);
        } catch (error) {
            console.error('API 1 Generation error:', error);
            console.log('Attempting API 2...');
            try {
                const response2 = await fetch(api2Url, api2Payload);
                if (!response2.ok) {
                    throw new Error(await response2.text());
                }
                const data = await response2.json();
                await typewriterEffect(data.response, descriptionTextarea);
                console.log("GPT4 is used");
            } catch (error) {
                console.error('API 2 Generation error:', error);
                alert('Failed to generate description using either API. Please try again.');
            }
        } finally {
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