<?php
include '../php/databaseConnection.php';

header('Content-Type: application/json');

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    if (isset($_POST['HotSpotID'])) {
        $hotspotID = $_POST['HotSpotID'];

        $sql = "SELECT DISTINCT m.ModelID, m.ModelName, m.ModelFileNameForIos, m.PreviewImgName, m.description, m.Status FROM model m JOIN model_anchor ma ON m.ModelID = ma.ModelID WHERE ma.HotSpotID = ?";
        $stmt = $conn->prepare($sql);
        $stmt->bind_param('s', $hotspotID);
        $stmt->execute();
        $result = $stmt->get_result();

        if ($result->num_rows > 0) {
            $models = [];
            while ($row = $result->fetch_assoc()) {
                $models[] = $row;
            }
            echo json_encode(['status' => 'success', 'models' => $models]);
        } else {
            echo json_encode(['status' => 'error', 'message' => 'No models found for the given HotSpotID']);
        }
    } else {
        echo json_encode(['status' => 'error', 'message' => 'HotSpotID is required']);
    }
} else {
    echo json_encode(['status' => 'error', 'message' => 'Invalid request method']);
}
?>
