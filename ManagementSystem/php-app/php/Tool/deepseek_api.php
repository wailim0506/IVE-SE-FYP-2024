<?php
// Set CORS headers to allow requests from any origin
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: POST, OPTIONS");
header("Access-Control-Allow-Headers: Content-Type");

// Handle preflight OPTIONS request
if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    exit;
}

// Read raw POST data and decode JSON
$input = file_get_contents('php://input');
$data = json_decode($input, true);

// Validate input data
if (!isset($data['messages']) || !is_array($data['messages'])) {
    header('Content-Type: application/json');
    http_response_code(400);
    echo json_encode(["error" => "Invalid messages format"]);
    exit;
}

// Extract messages and temperature from the request
$messages = $data['messages'];
$temperature = $data['temperature'] ?? 1.5; // Default to 1.5 if not provided

// DeepSeek API configuration
$apiKey = 'sk-ccbb933fbf0e4d38830a52819ff9c761'; // Replace with your actual API key
$headers = [
    "Content-Type: application/json",
    "Authorization: Bearer " . $apiKey
];

// Prepare payload for DeepSeek API
$apiData = [
    "model" => "deepseek-chat",
    "messages" => array_merge(
        [["role" => "system", "content" => "You are a helpful assistant."]],
        $messages
    ),
    "temperature" => $temperature,
    "max_tokens" => 8000,
    "stream" => false
];

// Encode payload to JSON
$jsonData = json_encode($apiData);

// Initialize cURL session
$ch = curl_init("https://api.deepseek.com/chat/completions");

// Set cURL options
curl_setopt($ch, CURLOPT_HTTPHEADER, $headers);
curl_setopt($ch, CURLOPT_POST, true);
curl_setopt($ch, CURLOPT_POSTFIELDS, $jsonData);
curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);

// Execute cURL request
$response = curl_exec($ch);

// Handle cURL response
if ($response === false) {
    $error = curl_error($ch);
    header('Content-Type: application/json');
    http_response_code(500);
    echo json_encode(["error" => "Curl error: " . $error]);
} else {
    $responseData = json_decode($response, true);

    // Check for API errors
    if (isset($responseData['error'])) {
        header('Content-Type: application/json');
        http_response_code(500);
        echo json_encode(["error" => $responseData['error']['message']]);
    }
    // Check for valid response
    elseif (isset($responseData['choices'][0]['message']['content'])) {
        $content = $responseData['choices'][0]['message']['content'];
        $usage = $responseData['usage'] ?? null;
        header('Content-Type: application/json');
        echo json_encode([
            "response" => $content,
            "usage" => $usage
        ]);
    }
    // Handle invalid response format
    else {
        header('Content-Type: application/json');
        http_response_code(500);
        echo json_encode(["error" => "Invalid response from API"]);
    }
}

// Close cURL session
curl_close($ch);
?>