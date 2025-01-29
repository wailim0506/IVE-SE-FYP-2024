<!DOCTYPE html>
<html id="html" lang="en" data-bs-theme="light">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>AR Geospatial Management System - Audio</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">
    <link rel="stylesheet" href="../css/styles.css">
    <link rel="stylesheet" href="../css/shared-styles.css">
    <link rel="icon" type="image/x-icon" href="/favicon.ico">
    <script src="../js/audio.js"></script>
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
                            <h5 class="mb-0">Audio Management</h5>
                            <div class="d-flex">
                                <select class="form-select form-select-sm me-2" id="audioFilter" style="width: 106px;">
                                    <option value="all" selected>All</option>
                                    <option value="active">Active</option>
                                    <option value="deleted">Deleted</option>
                                </select>
                                <button class="btn btn-primary btn-sm d-flex align-items-center" data-bs-toggle="modal" data-bs-target="#AddAudioModal">
                                    Add Audio<i class='material-icons ms-1' style='font-size:inherit'>add</i>
                                </button>
                                <button class="btn btn-sm ms-2 text-light d-flex align-items-center" onclick="location.href='audio.php'" style="background-color:teal">
                                    Refresh<i class='material-icons ms-1' style='font-size:inherit'>refresh</i>
                                </button>
                            </div>
                        </div>
                        <div class="card-body">
                            <div class="table-responsive">
                                <table class="table table-striped">
                                    <thead>
                                        <tr>
                                            <th class="text-center">Audio ID</th>
                                            <th class="text-center">Title</th>
                                            <th class="text-center">Duration</th>
                                            <th class="text-center">Upload Date</th>
                                            <th class="text-center">Size</th>
                                            <th class="text-center">Actions</th>
                                        </tr>
                                    </thead>
                                    <tbody id="audioList">
                                        <tr class="align-middle">
                                            <td class="text-center">A00001</td>
                                            <td class="text-center">Hong Kong History</td>
                                            <td class="text-center">3:45</td>
                                            <td class="text-center">2024-01-20</td>
                                            <td class="text-center">2.5 MB</td>
                                            <td class="text-center">
                                                <div class="action-buttons">
                                                    <button class="btn btn-info btn-sm">
                                                        Play<i class="material-icons">play_arrow</i>
                                                    </button>
                                                    <button class="btn btn-warning btn-sm editBtn" data-bs-toggle="modal" data-bs-target="#EditAudioModal">
                                                        Edit<i class="material-icons">edit</i>
                                                    </button>
                                                    <button class="btn btn-danger btn-sm delBtn">
                                                        Delete<i class="material-icons">delete</i>
                                                    </button>
                                                </div>
                                            </td>
                                        </tr>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Add Audio Modal -->
    <div class="modal fade" id="AddAudioModal">
        <div class="modal-dialog modal-lg modal-dialog-centered">
            <div class="modal-content">
                <div class="modal-header">
                    <h4 class="modal-title">Add New Audio</h4>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <form id="audioForm" method="POST" action="audio.php" enctype="multipart/form-data">
                        <div class="mb-3">
                            <label for="audioTitle" class="form-label">Audio Title</label>
                            <input type="text" class="form-control" id="audioTitle" name="audioTitle" required>
                        </div>
                        <div class="mb-3">
                            <label for="audioFile" class="form-label">Audio File (MP3, WAV)</label>
                            <input type="file" class="form-control" id="audioFile" name="audioFile" accept=".mp3,.wav" required>
                        </div>
                        <div class="mb-3">
                            <label for="audioDescription" class="form-label">Description</label>
                            <textarea class="form-control" id="audioDescription" name="audioDescription" rows="3"></textarea>
                        </div>
                        <div class="d-flex justify-content-end">
                            <button type="submit" class="btn btn-primary">Upload Audio</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>

    <!-- Edit Audio Modal -->
    <div class="modal fade" id="EditAudioModal">
        <div class="modal-dialog modal-lg modal-dialog-centered">
            <div class="modal-content">
                <div class="modal-header">
                    <h4 class="modal-title">Edit Audio</h4>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <form id="editAudioForm" method="POST" action="audio.php">
                        <div class="mb-3">
                            <label for="editAudioID" class="form-label">Audio ID</label>
                            <input type="text" class="form-control" id="editAudioID" name="editAudioID" readonly data-bs-toggle="tooltip" title="Read Only">
                        </div>
                        <div class="mb-3">
                            <label for="editAudioTitle" class="form-label">Audio Title</label>
                            <input type="text" class="form-control" id="editAudioTitle" name="editAudioTitle" required>
                        </div>
                        <div class="mb-3">
                            <label for="editAudioDescription" class="form-label">Description</label>
                            <textarea class="form-control" id="editAudioDescription" name="editAudioDescription" rows="3"></textarea>
                        </div>
                        <div class="d-flex justify-content-end">
                            <button type="submit" class="btn btn-primary">Save Changes</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>

    <?php include 'components/footer.php'; ?>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
