<?php
global $conn;

use controllers\userVisitingHistoryController;

include 'databaseConnection.php';
include "controllers/userVisitingHistoryController.php";

// Check if user is logged in
session_start();
if (!isset($_SESSION['uname']) || empty($_SESSION['uname'])) {
    header('Location: ../index.php');
    exit();
}

$userVisitingHistoryController = new userVisitingHistoryController($conn);
?>

<?php
// get statistics
$totalVisits = $userVisitingHistoryController->getTotalVisit();
$uniqueUsers = $userVisitingHistoryController->getUniqueUserNumber();
$uniqueLocations = $userVisitingHistoryController->getUniqueLocationNumber();
$mostVisited = $userVisitingHistoryController->getMostVisitedLocation();

//data visualization
$visitsByDate = $userVisitingHistoryController->getVisitByLast30Day();
$visitsByTime = $userVisitingHistoryController->getVisitByTime();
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
<?php include 'components/header.php'; ?>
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
                        <h6 class="stat-card-title">Most Visited Model Location</h6>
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
                                    foreach ($userVisitingHistoryController->getModelLocationForSelectMenu() as $anchorRow) {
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
                    </div>
                    <div class="card-body">
                        <div class="filter-action-container">
                            <div class="filter-content">
                                <!-- Filter Controls Area -->
                                <div class="filter-controls-area">
                                    <!-- Date Range Filters - Full width row -->
                                    <div class="date-filter-row">
                                        <div class="input-group input-group-sm date-input">
                                            <span class="input-group-text">From</span>
                                            <input type="date" class="form-control" id="tableStartDate"
                                                data-bs-toggle="tooltip" data-bs-placement="top" title="Start date"
                                                value="2025-01-01">
                                        </div>
                                        <div class="input-group input-group-sm date-input">
                                            <span class="input-group-text">To</span>
                                            <input type="date" class="form-control" id="tableEndDate"
                                                data-bs-toggle="tooltip" data-bs-placement="top" title="End date">
                                        </div>
                                    </div>
                                    
                                    <!-- Location and Apply Button Row -->
                                    <div class="location-row">
                                        <!-- Improved Location Selection with better text handling -->
                                        <div class="location-select-container">
                                            <div class="input-group input-group-sm">
                                                <span class="input-group-text">Location</span>
                                                <select class="form-select wide-select" id="modelAnchorSelect"
                                                    data-bs-toggle="tooltip" data-bs-placement="top" title="Filter by Model Anchor">
                                                    <option value="all">All Model Locations</option>
                                                    <?php
                                                    foreach ($userVisitingHistoryController->getModelLocationForSelectMenu() as $anchorRow) {
                                                        echo "<option value='" . $anchorRow['ModelAnchorID'] . "'>"
                                                            . $anchorRow['Name'] . " - " . $anchorRow['ModelName']
                                                            . "</option>";
                                                    }
                                                    ?>
                                                </select>
                                            </div>
                                        </div>
                                        
                                        <!-- Apply Button (moved to right side) -->
                                        <button class="apply-btn" onclick="refreshTable()"
                                                data-bs-toggle="tooltip" data-bs-placement="top" title="Apply filters">
                                            <i class='material-icons'>search</i>
                                            <span>Apply Filters</span>
                                        </button>
                                    </div>
                                </div>
                                
                                <!-- Actions Area -->
                                <div class="filter-actions-area">
                                    <div class="action-buttons">
                                        <button class="action-btn analyze-btn" onclick="analyzeTableData()"
                                                data-bs-toggle="tooltip" data-bs-placement="top" title="Analyze data with AI">
                                            <i class='material-icons'>insights</i>
                                            <span>Analyze</span>
                                        </button>
                                        <button class="action-btn pdf-btn" onclick="exportToPDF()"
                                                data-bs-toggle="tooltip" data-bs-placement="top" title="Export data to PDF">
                                            <i class='material-icons'>picture_as_pdf</i>
                                            <span>PDF</span>
                                        </button>
                                        <button class="action-btn excel-btn" onclick="exportToExcel()"
                                                data-bs-toggle="tooltip" data-bs-placement="top" title="Export data to Excel">
                                            <i class='material-icons'>table_view</i>
                                            <span>Excel</span>
                                        </button>
                                    </div>
                                </div>
                            </div>
                        </div>
                        
                        <!-- Table Container -->
                        <div class="table-responsive">
                            <table class="table table-hover" id="visitingHistoryTable">
                                <thead>
                                <tr>
                                    <th class="text-center sortable" data-column="0">Record ID <i
                                                class="material-icons sort-icon">arrow_upward</i></th>
                                    <!--<th class="text-center sortable td.user-id-col " data-column="1">User ID <i
                                                class="material-icons sort-icon">arrow_upward</i></th>-->
                                    <th class="sortable" data-column="1">Model Location <i
                                                class="material-icons sort-icon">arrow_upward</i></th>
                                    <th class="text-center sortable" data-column="2">Visit Date <i
                                                class="material-icons sort-icon">arrow_upward</i></th>
                                    <th class="text-center sortable" data-column="3">Visit Time <i
                                                class="material-icons sort-icon">arrow_upward</i></th>
                                </tr>
                                </thead>
                                <tbody id="visitingHistoryList">
                                <?php
                                foreach ($userVisitingHistoryController->getVisitHistory() as $row) {
                                    echo "<tr>";
                                    echo "<td class='text-center'>" . $row['RecordID'] . "</td>";
                                    //echo "<td class='text-center'>" . $row['UserID'] . "</td>";
                                    echo "<td>" . $row['Name'] . " - " . $row['ModelName'] . "</td>";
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

<!-- AI Analysis Modal -->
<div class="modal fade" id="analysisModal" tabindex="-1" aria-labelledby="analysisModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-lg modal-dialog-centered modal-dialog-scrollable">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="analysisModalLabel">Visit Data Analysis by AI</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <div id="loadingAnalysis" class="text-center my-5">
                    <div class="spinner-border text-primary" role="status">
                        <span class="visually-hidden">Loading...</span>
                    </div>
                    <p class="mt-3">Analyzing visit history data with AI...</p>
                </div>
                <div id="analysisResult" class="d-none"></div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
            </div>
        </div>
    </div>
</div>

<!-- Excel Export Library -->
<script src="https://cdnjs.cloudflare.com/ajax/libs/xlsx/0.18.5/xlsx.full.min.js"></script>

<!-- PDF Export Libraries -->
<script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf/2.5.1/jspdf.umd.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf-autotable/3.5.28/jspdf.plugin.autotable.min.js"></script>

<!-- Main Application Scripts -->
<script src="../js/userVisitingHistory.js"></script>
</body>
</html>