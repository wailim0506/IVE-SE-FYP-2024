<?php
    include 'databaseConnection.php';
?>

<!DOCTYPE html>
<html id="html" lang="en" data-bs-theme="light">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>AR Geospatial Management System - User Visiting History</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">
    <script src="../js/darkModeControl.js"></script>
    <script src="../js/sortTable.js"></script>
    <script src="../js/userVisitingHistory.js"></script>
    <link rel="stylesheet" href="../css/styles.css">
    <link rel="stylesheet" href="../css/userVisitingHistory.css">
    <link rel="stylesheet" href="../css/shared-styles.css">
    <link rel="icon" type="image/x-icon" href="/favicon.ico">
</head>

<body>
    <?php include 'components/navbar.php'; ?>

    <div class="main">
        <div class="container">
            <div class="row animated-fade">
                <div class="col-md-12">
                    <div class="card">
                        <div class="card-header d-flex justify-content-between align-items-center">
                            <h5 class="mb-0">User Visit History</h5>
                            <div class="d-flex align-items-center gap-2">
                                <select class="form-select form-select-sm" id="modelAnchorSelect" style="width: 180px;">
                                    <option value="all">All Model Anchors</option>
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
                                <button class="btn btn-info btn-sm d-flex align-items-center" onclick="location.href='userVisitingHistory.php'">
                                    <i class='material-icons me-1' style='font-size:inherit'>refresh</i>Refresh
                                </button>
                            </div>
                        </div>
                        <div class="card-body">
                            <div class="table-responsive">
                                <table class="table" id="visitingHistoryTable">
                                    <thead>
                                        <tr>
                                            <th class="text-center" onclick="sortTable(0, 'visitingHistoryTable')">Record ID <i class="material-icons sort-icon">arrow_upward</i></th>
                                            <th class="text-center" onclick="sortTable(1, 'visitingHistoryTable')">User ID <i class="material-icons sort-icon">arrow_upward</i></th>
                                            <th class="text-center" onclick="sortTable(2, 'visitingHistoryTable')">Model Anchor <i class="material-icons sort-icon">arrow_upward</i></th>
                                            <th class="text-center" onclick="sortTable(3, 'visitingHistoryTable')">Visit Date <i class="material-icons sort-icon">arrow_upward</i></th>
                                            <th class="text-center" onclick="sortTable(4, 'visitingHistoryTable')">Visit Time <i class="material-icons sort-icon">arrow_upward</i></th>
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
    </div>

    <?php include 'components/footer.php'; ?>

    <i id="darkModeToogle" class="material-icons" style="position:fixed; bottom: 10px; right: 10px; cursor: pointer;">wb_sunny</i>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>