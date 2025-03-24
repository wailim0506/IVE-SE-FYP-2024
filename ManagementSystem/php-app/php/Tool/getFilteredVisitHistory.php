<?php
global $conn;
include '../databaseConnection.php';

$startDate = isset($_REQUEST['startDate']) ? $_REQUEST['startDate'] : '';
$endDate = isset($_REQUEST['endDate']) ? $_REQUEST['endDate'] : date('Y-m-d');
$modelAnchorId = isset($_REQUEST['modelAnchorId']) ? $_REQUEST['modelAnchorId'] : 'all';

$sql = "SELECT x.RecordID, x.UserID, x.VisitDate, x.VisitTime, z.Name, a.ModelName 
        FROM user_visit_history x 
        JOIN model_anchor y ON x.ModelAnchorID = y.ModelAnchorID 
        JOIN hot_spot z ON y.HotSpotID = z.HotSpotID 
        JOIN model a ON y.ModelID = a.ModelID 
        WHERE 1=1";

if ($startDate != '') {
    $sql .= " AND x.VisitDate >= '$startDate'";
}
if ($endDate != '') {
    $sql .= " AND x.VisitDate <= '$endDate'";
}
if ($modelAnchorId != 'all') {
    $sql .= " AND x.ModelAnchorID = '$modelAnchorId'";
}

$sql .= " ORDER BY x.RecordID";

$result = mysqli_query($conn, $sql);
$data = array();

while ($row = mysqli_fetch_assoc($result)) {
    $data[] = array(
        'recordId' => $row['RecordID'],
        'userId' => $row['UserID'],
        'location' => $row['Name'] . ' - ' . $row['ModelName'],
        'visitDate' => $row['VisitDate'],
        'visitTime' => $row['VisitTime']
    );
}

header('Content-Type: application/json');
echo json_encode($data);
?>
