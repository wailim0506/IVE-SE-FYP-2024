<?php
    include 'databaseConnection.php';
?>

<!DOCTYPE html>
<html id="html" lang="en" data-bs-theme="light">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>AR Geospatial Anchor Manager - User Visiting History</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">
    <script src="../js/darkModeControl.js"></script>
    <script src="../js/sortTable.js"></script>
    <script src="../js/userVisitingHistory.js"></script>
    <style>
        .sort-icon {
            font-size: 16px;
            vertical-align: middle;
        }

        .main {
            min-height: 85vh;
        }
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
                        <a class="nav-link" href="modelAnchor.php">Model's Anchor</a>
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
                        <a class="nav-link active" href="userVisitingHistory.php">User Visit History</a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container mt-4 mb-3 main">
        <div class="row">
            <div class="col-md-12">
                <div class="card">
                    <div class="card-header d-flex justify-content-between">
                        <h5>User Visiting History Record</h5>
                        <select class="form-select form-select-sm me-1" id="modelAnchorSelect" style="width: 180px;">
                            <option value="all">All Model Anchor</option>
                            <?php
                                $anchorSql = "SELECT DISTINCT ModelAnchorID FROM model_anchor";
                                $anchorResult = mysqli_query($conn, $anchorSql);
                                if (mysqli_num_rows($anchorResult) > 0) {
                                    while ($anchorRow = mysqli_fetch_assoc($anchorResult)) {
                                        if (isset($_GET['id']) && $_GET['id'] == $anchorRow['ModelAnchorID'])
                                            echo "<option value='" . $anchorRow['ModelAnchorID'] . "' selected>" . $anchorRow['ModelAnchorID'] . "</option>";
                                        else{
                                            if (!isset($_GET['id']) && $anchorRow['ModelAnchorID'] == 'all')
                                                echo "<option value='" . $anchorRow['ModelAnchorID'] . "' selected>" . $anchorRow['ModelAnchorID'] . "</option>";
                                            else 
                                                 echo "<option value='" . $anchorRow['ModelAnchorID'] . "'>" . $anchorRow['ModelAnchorID'] . "</option>";
                                        }
                                    }
                                }
                            ?>
                        </select>
                    </div>
                    <div class="card-body">
                        <div class="table-responsive">
                            <table class="table table-striped" id="visitingHistoryTable">
                                <thead>
                                    <tr>
                                        <th class="text-center" style="width: 10%"
                                            onclick="sortTable(0, 'visitingHistoryTable')">Record ID <i
                                                class="material-icons sort-icon">arrow_upward</i></th>
                                        <th class="text-center" style="width: 20%"
                                            onclick="sortTable(1, 'visitingHistoryTable')">User ID <i
                                                class="material-icons sort-icon">arrow_upward</i></th>
                                        <th class="text-center" style="width: 20%"
                                            onclick="sortTable(2, 'visitingHistoryTable')">Model Anchor Visited <i
                                                class="material-icons sort-icon">arrow_upward</i></th>
                                        <th class="text-center" style="width: 20%"
                                            onclick="sortTable(3, 'visitingHistoryTable')">Visit Date <i
                                                class="material-icons sort-icon">arrow_upward</i></th>
                                        <th class="text-center" style="width: 20%"
                                            onclick="sortTable(4, 'visitingHistoryTable')">Visit Time <i
                                                class="material-icons sort-icon">arrow_upward</i></th>
                                    </tr>
                                </thead>
                                <tbody id="visitingHistoryList">
                                    <?php
                                        $sql = "SELECT * FROM user_visit_history";
                                        if (isset($_GET['id'])){
                                            if ($_GET['id'] != 'all')
                                                $sql = $sql . " WHERE ModelAnchorID = '" . $_GET['id'] . "'";
                                        }
                                        $result = mysqli_query($conn, $sql);
                                        if (mysqli_num_rows($result) > 0) {
                                            while ($row = mysqli_fetch_assoc($result)) {
                                                echo "<tr>";
                                                echo "<td class='id align-middle text-center'>" . $row['RecordID'] . "</td>";
                                                echo "<td class='align-middle text-center name'>" . $row['UserID'] . "</td>";
                                                echo "<td class='align-middle text-center anchor'>" . $row['ModelAnchorID'] . "</td>";
                                                echo "<td class='align-middle text-center date'>" . $row['VisitDate'] . "</td>";
                                                echo "<td class='align-middle text-center time'>" . $row['VisitTime'] . "</td>";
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
                <li class="nav-item"><a href="statistics.php" class="nav-link px-2 text-body-secondary">Statistics</a></li>
            </ul>
            <p class="text-center text-body-secondary">© 2025 STSE FYP</p>
        </footer>
    </div>

    <i id="darkModeToogle" class="material-icons"
        style="position:fixed; bottom: 10px; right: 10px; cursor: pointer;">wb_sunny</i>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
</body>


</html>