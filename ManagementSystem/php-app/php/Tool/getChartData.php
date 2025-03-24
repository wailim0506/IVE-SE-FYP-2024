<?php
global $conn;
include '../databaseConnection.php';

header('Content-Type: application/json');

$modelAnchor = $_REQUEST['modelAnchor'] ?? 'all';
$startDate = $_REQUEST['startDate'] ?? null;
$endDate = $_REQUEST['endDate'] ?? null;

// Validate inputs
if (!$startDate || !$endDate) {
    echo json_encode(['error' => 'Missing date parameters']);
    exit;
}

// Base query conditions
$conditions = [];
if ($modelAnchor !== 'all') {
    $conditions[] = "ModelAnchorID = '" . mysqli_real_escape_string($conn, $modelAnchor) . "'";
}
$conditions[] = "VisitDate >= '" . mysqli_real_escape_string($conn, $startDate) . "'";
$conditions[] = "VisitDate <= '" . mysqli_real_escape_string($conn, $endDate) . "'";

$whereClause = "WHERE " . implode(" AND ", $conditions);

// Visits by date query
$visitsByDateQuery = "SELECT 
    VisitDate, 
    COUNT(*) as visits,
    COUNT(DISTINCT UserID) as unique_users
    FROM user_visit_history 
    $whereClause
    GROUP BY VisitDate 
    ORDER BY VisitDate";

// Visits by time query
$visitsByTimeQuery = "SELECT 
    HOUR(STR_TO_DATE(VisitTime, '%H:%i')) as hour,
    COUNT(*) as visits
    FROM user_visit_history 
    $whereClause
    GROUP BY hour 
    ORDER BY hour";

$visitsByDate = mysqli_query($conn, $visitsByDateQuery);
$visitsByTime = mysqli_query($conn, $visitsByTimeQuery);

if (!$visitsByDate || !$visitsByTime) {
    echo json_encode(['error' => 'Database query failed']);
    exit;
}

// Initialize arrays
$dateData = [
    'labels' => [],
    'visits' => [],
    'uniqueUsers' => []
];

$timeData = [
    'labels' => array_map(function ($i) {
        return sprintf('%02d:00', $i);
    }, range(0, 23)),
    'visits' => array_fill(0, 24, 0)
];

// Process date data
while ($row = mysqli_fetch_assoc($visitsByDate)) {
    $dateData['labels'][] = date('M d', strtotime($row['VisitDate']));
    $dateData['visits'][] = intval($row['visits']);
    $dateData['uniqueUsers'][] = intval($row['unique_users']);
}

// Process time data
while ($row = mysqli_fetch_assoc($visitsByTime)) {
    $hour = intval($row['hour']);
    $timeData['visits'][$hour] = intval($row['visits']);
}

echo json_encode([
    'dateData' => $dateData,
    'timeData' => $timeData
]);
