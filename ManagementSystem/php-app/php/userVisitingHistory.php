<?php
include 'databaseConnection.php';

// Calculate statistics
$totalVisitsQuery = "SELECT COUNT(*) as total FROM user_visit_history ORDER BY RecordID DESC";
$uniqueUsersQuery = "SELECT COUNT(DISTINCT UserID) as unique_users FROM user_visit_history ORDER BY RecordID DESC";
$uniqueLocationsQuery = "SELECT COUNT(DISTINCT ModelAnchorID) as unique_locations FROM user_visit_history ORDER BY RecordID DESC";
$mostVisitedQuery = "SELECT uvh.ModelAnchorID, hs.Name, m.ModelName, COUNT(*) as visit_count 
                     FROM user_visit_history uvh
                     JOIN model_anchor ma ON uvh.ModelAnchorID = ma.ModelAnchorID
                     JOIN hot_spot hs ON ma.HotSpotID = hs.HotSpotID
                     JOIN model m ON ma.ModelID = m.ModelID
                     GROUP BY uvh.ModelAnchorID, hs.Name, m.ModelName 
                     ORDER BY visit_count DESC 
                     LIMIT 1";

$totalVisits = mysqli_fetch_assoc(mysqli_query($conn, $totalVisitsQuery))['total'];
$uniqueUsers = mysqli_fetch_assoc(mysqli_query($conn, $uniqueUsersQuery))['unique_users'];
$uniqueLocations = mysqli_fetch_assoc(mysqli_query($conn, $uniqueLocationsQuery))['unique_locations'];
$mostVisited = mysqli_fetch_assoc(mysqli_query($conn, $mostVisitedQuery));

// Improved queries for better data visualization
$visitsByDateQuery = "SELECT 
    VisitDate, 
    COUNT(*) as visits,
    COUNT(DISTINCT UserID) as unique_users
    FROM user_visit_history 
    GROUP BY VisitDate 
    ORDER BY VisitDate 
    LIMIT 30"; // Last 30 days

$visitsByTimeQuery = "SELECT 
    HOUR(STR_TO_DATE(VisitTime, '%H:%i')) as hour,
    COUNT(*) as visits
    FROM user_visit_history 
    GROUP BY hour 
    ORDER BY hour";

$visitsByDate = mysqli_query($conn, $visitsByDateQuery);
$visitsByTime = mysqli_query($conn, $visitsByTimeQuery);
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
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">
    <link rel="stylesheet" href="../css/styles.css">
    <link rel="stylesheet" href="../css/userVisitingHistory.css">
    <link rel="stylesheet" href="../css/shared-styles.css">
    <link rel="icon" type="image/x-icon" href="/favicon.ico">
</head>

<body>
<?php include 'components/navbar.php'; ?>

<div class="main">
    <div class="container">
        <!-- Statistics Cards -->
        <div class="row mb-4 animated-fade">
            <div class="col-md-3">
                <div class="stat-card">
                    <div class="stat-card-body">
                        <h6 class="stat-card-title">Total Visits</h6>
                        <h2 class="stat-card-value"><?php echo $totalVisits; ?></h2>
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="stat-card">
                    <div class="stat-card-body">
                        <h6 class="stat-card-title">Unique Users</h6>
                        <h2 class="stat-card-value"><?php echo $uniqueUsers; ?></h2>
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="stat-card">
                    <div class="stat-card-body">
                        <h6 class="stat-card-title">Unique Locations</h6>
                        <h2 class="stat-card-value"><?php echo $uniqueLocations; ?></h2>
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="stat-card">
                    <div class="stat-card-body">
                        <h6 class="stat-card-title">Most Visited Location</h6>
                        <h2 class="stat-card-value"><?php echo $mostVisited['Name'] . " - " . $mostVisited['ModelName']; ?></h2>
                    </div>
                </div>
            </div>
        </div>

        <!-- Add this before the Charts section -->
        <div class="row mb-4 animated-fade">
            <div class="col-md-12">
                <div class="card">
                    <div class="card-body">
                        <form id="chartFiltersForm" class="row g-3 align-items-end">
                            <div class="col-md-3">
                                <label class="form-label">Model Location</label>
                                <select class="form-select" id="chartModelAnchorSelect">
                                    <option value="all">All Model Locations</option>
                                    <?php
                                    $anchorSql = "SELECT DISTINCT ma.ModelAnchorID, hs.Name, m.ModelName 
                                                  FROM model_anchor ma 
                                                  INNER JOIN hot_spot hs ON ma.HotSpotID = hs.HotSpotID
                                                  INNER JOIN model m ON ma.ModelID = m.ModelID
                                                  WHERE ma.Status = 'active'
                                                  ORDER BY ma.ModelAnchorID";
                                    $anchorResult = mysqli_query($conn, $anchorSql);
                                    while ($anchorRow = mysqli_fetch_assoc($anchorResult)) {
                                        echo "<option value='" . $anchorRow['ModelAnchorID'] . "'>" 
                                             . $anchorRow['Name'] . " - " . $anchorRow['ModelName'] 
                                             . "</option>";
                                    }
                                    ?>
                                </select>
                            </div>
                            <div class="col-md-3">
                                <label class="form-label">Date Range</label>
                                <input type="date" class="form-control" id="startDate">
                            </div>
                            <div class="col-md-3">
                                <label class="form-label">To</label>
                                <input type="date" class="form-control" id="endDate">
                            </div>
                            <div class="col-md-3">
                                <button type="submit" class="btn btn-primary">Apply Filters</button>
                                <button type="button" class="btn btn-secondary" onclick="resetFilters()">Reset</button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>

        <!-- Charts -->
        <div class="row mb-4 animated-fade">
            <div class="col-md-6">
                <div class="card">
                    <div class="card-header">
                        <h5 class="mb-0">Visits by Date</h5>
                    </div>
                    <div class="card-body">
                        <canvas id="visitsByDateChart"></canvas>
                    </div>
                </div>
            </div>
            <div class="col-md-6">
                <div class="card">
                    <div class="card-header">
                        <h5 class="mb-0">Visits by Time</h5>
                    </div>
                    <div class="card-body">
                        <canvas id="visitsByTimeChart"></canvas>
                    </div>
                </div>
            </div>
        </div>

        <!-- Visit History Table -->
        <div class="row animated-fade">
            <div class="col-md-12">
                <div class="card">
                    <div class="card-header d-flex justify-content-between align-items-center">
                        <h5 class="mb-0">Detailed Visit History</h5>
                        <div class="d-flex align-items-center gap-2">
                            <div class="filter-controls">
                                <div class="input-group input-group-sm">
                                    <span class="input-group-text">From</span>
                                    <input type="date" class="form-control" id="tableStartDate" 
                                           data-bs-toggle="tooltip" data-bs-placement="top" title="Start date" value="2025-01-01">
                                </div>
                                <div class="input-group input-group-sm">
                                    <span class="input-group-text">To</span>
                                    <input type="date" class="form-control" id="tableEndDate" 
                                           data-bs-toggle="tooltip" data-bs-placement="top" title="End date">
                                </div>
                                <select class="form-select form-select-sm" id="modelAnchorSelect" style="width: 270px;"
                                        data-bs-toggle="tooltip" data-bs-placement="top" title="Filter by Model Anchor">
                                    <option value="all">All Model Locations</option>
                                    <?php
                                    $anchorSql = "SELECT DISTINCT ma.ModelAnchorID, hs.Name, m.ModelName 
                                                  FROM model_anchor ma 
                                                  INNER JOIN user_visit_history uvh ON ma.ModelAnchorID = uvh.ModelAnchorID 
                                                  INNER JOIN hot_spot hs ON ma.HotSpotID = hs.HotSpotID
                                                  INNER JOIN model m ON ma.ModelID = m.ModelID
                                                  WHERE ma.Status = 'active'
                                                  ORDER BY ma.ModelAnchorID";
                                    $anchorResult = mysqli_query($conn, $anchorSql);
                                    while ($anchorRow = mysqli_fetch_assoc($anchorResult)) {
                                        echo "<option value='" . $anchorRow['ModelAnchorID'] . "'>" 
                                             . $anchorRow['Name'] . " - " . $anchorRow['ModelName'] 
                                             . "</option>";
                                    }
                                    ?>
                                </select>
                            </div>
                            <button class="btn btn-info btn-sm d-flex align-items-center" onclick="refreshTable()"
                                    data-bs-toggle="tooltip" data-bs-placement="top" title="Refresh data">
                                <i class='material-icons me-1' style='font-size:inherit'>refresh</i>Refresh
                            </button>
                        </div>
                    </div>
                    <div class="card-body">
                        <div class="table-responsive">
                            <table class="table table-hover" id="visitingHistoryTable">
                                <thead>
                                <tr>
                                    <th class="text-center sortable" data-column="0">Record ID <i class="material-icons sort-icon">arrow_upward</i></th>
                                    <th class="text-center sortable td.user-id-col " data-column="1">User ID <i class="material-icons sort-icon">arrow_upward</i></th>
                                    <th class="sortable" data-column="2">Model Location <i class="material-icons sort-icon">arrow_upward</i></th>
                                    <th class="text-center sortable" data-column="3">Visit Date <i class="material-icons sort-icon">arrow_upward</i></th>
                                    <th class="text-center sortable" data-column="4">Visit Time <i class="material-icons sort-icon">arrow_upward</i></th>
                                </tr>
                                </thead>
                                <tbody id="visitingHistoryList">
                                <?php
                                $sql = "SELECT * FROM user_visit_history x, model_anchor y, hot_spot z, model a WHERE x.ModelAnchorID = y.ModelAnchorID AND y.HotSpotID = z.HotSpotID AND y.ModelID = a.ModelID ORDER BY RecordID";
                                $result = mysqli_query($conn, $sql);
                                while ($row = mysqli_fetch_assoc($result)) {
                                    echo "<tr>";
                                    echo "<td class='text-center'>" . $row['RecordID'] . "</td>";
                                    echo "<td class='text-center'>" . $row['UserID'] . "</td>";
                                    echo "<td>" . $row['Name'] ." - ". $row['ModelName']. "</td>";
                                    echo "<td class='text-center'>" . $row['VisitDate'] . "</td>";
                                    echo "<td class='text-center'>" . $row['VisitTime'] . "</td>";
                                    echo "</tr>";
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

<script src="../js/userVisitingHistory.js"></script>
</body>
</html>