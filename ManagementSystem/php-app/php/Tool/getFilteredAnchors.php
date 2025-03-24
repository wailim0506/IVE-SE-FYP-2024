<?php
include '../databaseConnection.php';

$modelId = isset($_GET['modelId']) ? $_GET['modelId'] : 'all';

$sql = "SELECT ma.*, m.ModelName 
        FROM model_anchor ma 
        JOIN model m ON ma.ModelID = m.ModelID 
        WHERE ma.Status = 'active'";

if ($modelId !== 'all') {
    $sql .= " AND ma.ModelID = '$modelId'";
}

$result = mysqli_query($conn, $sql);
$anchors = array();

while ($row = mysqli_fetch_assoc($result)) {
    $anchors[] = array(
        'id' => $row['ModelAnchorID'],
        'modelId' => $row['ModelID'],
        'modelName' => $row['ModelName'],
        'latitude' => $row['Latitude'],
        'longitude' => $row['Longitude'],
        'altitude' => $row['Altitude']
    );
}

header('Content-Type: application/json');
echo json_encode($anchors);
?>
