<?php
include '../php/databaseConnection.php';

header('Content-Type: application/json');

//For debug
function debugLog($message) {
    file_put_contents('debug.log', date('Y-m-d H:i:s') . " - " . $message . "\n", FILE_APPEND);
}

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $username = $_POST['username'] ?? '';
    $email = $_POST['email'] ?? '';
    $password = $_POST['password'] ?? '';

    debugLog("Received POST data: username=$username, email=$email, password=[hidden]");

    if (empty($username) || empty($email) || empty($password)) {
        $response = ['status' => 'error', 'message' => 'All fields are required'];
        debugLog("Validation failed: " . json_encode($response));
        echo json_encode($response);
        exit;
    }

    // Check if username or email already exists
    $checkSql = "SELECT * FROM user WHERE username = ? OR email = ?";
    $checkStmt = $conn->prepare($checkSql);
    $checkStmt->bind_param('ss', $username, $email);
    $checkStmt->execute();
    $checkResult = $checkStmt->get_result();

    if ($checkResult->num_rows > 0) {
        $response = ['status' => 'error', 'message' => 'Username or email already exists'];
        debugLog("Duplicate check failed: " . json_encode($response));
        echo json_encode($response);
        exit;
    }

    // Generate UserID
    $countSql = "SELECT COUNT(*) as total FROM user";
    $countResult = $conn->query($countSql);
    $row = $countResult->fetch_assoc();
    $totalUsers = $row['total'] + 1;
    $userId = sprintf("U%05d", $totalUsers);

    $joinDate = date('Y-m-d');
    $status = 'active';

    debugLog("Generated data: UserID=$userId, JoinDate=$joinDate, status=$status");

    $insertSql = "INSERT INTO user (UserID, username, email, password, JoinDate, status) VALUES (?, ?, ?, ?, ?, ?)";
    $insertStmt = $conn->prepare($insertSql);
    $insertStmt->bind_param('ssssss', $userId, $username, $email, $password, $joinDate, $status);

    if ($insertStmt->execute()) {
        $selectSql = "SELECT UserID, username, email, JoinDate, status FROM user WHERE UserID = ?";
        $selectStmt = $conn->prepare($selectSql);
        $selectStmt->bind_param('s', $userId);
        $selectStmt->execute();
        $result = $selectStmt->get_result();
        $user = $result->fetch_assoc();

        $response = ['status' => 'success', 'user' => $user];
        debugLog("Success response: " . json_encode($response));
        echo json_encode($response);
    } else {
        $response = ['status' => 'error', 'message' => 'Registration failed: ' . $conn->error];
        debugLog("Insert failed: " . json_encode($response));
        echo json_encode($response);
    }

    $checkStmt->close();
    $insertStmt->close();
    $selectStmt->close();
} else {
    $response = ['status' => 'error', 'message' => 'Invalid request method'];
    debugLog("Invalid method: " . json_encode($response));
    echo json_encode($response);
}

$conn->close();
?>
