<?php
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: POST, OPTIONS");
header("Access-Control-Allow-Headers: Content-Type");

if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    exit;
}

$input = file_get_contents('php://input');
$data = json_decode($input, true);

if (!isset($data['messages']) || !is_array($data['messages'])) {
    header('Content-Type: application/json');
    http_response_code(400);
    echo json_encode(["error" => "Invalid messages format"]);
    exit;
}

$messages = $data['messages'];
$temperature = $data['temperature'] ?? 1.5;

$apiKey = 'sk-ccbb933fbf0e4d38830a52819ff9c761';
$headers = [
    "Content-Type: application/json",
    "Authorization: Bearer " . $apiKey
];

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

$jsonData = json_encode($apiData);

$ch = curl_init("https://api.deepseek.com/chat/completions");

curl_setopt($ch, CURLOPT_HTTPHEADER, $headers);
curl_setopt($ch, CURLOPT_POST, true);
curl_setopt($ch, CURLOPT_POSTFIELDS, $jsonData);
curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);

$response = curl_exec($ch);

if ($response === false) {
    $error = curl_error($ch);
    header('Content-Type: application/json');
    http_response_code(500);
    echo json_encode(["error" => "Curl error: " . $error]);
} else {
    $responseData = json_decode($response, true);

    if (isset($responseData['error'])) {
        header('Content-Type: application/json');
        http_response_code(500);
        echo json_encode(["error" => $responseData['error']['message']]);
    } 
    elseif (isset($responseData['choices'][0]['message']['content'])) {
        $content = $responseData['choices'][0]['message']['content'];
        $usage = $responseData['usage'] ?? null;
        header('Content-Type: application/json');
        echo json_encode([
            "response" => $content,
            "usage" => $usage
        ]);
    }
    else {
        header('Content-Type: application/json');
        http_response_code(500);
        echo json_encode(["error" => "Invalid response from API"]);
    }
}

curl_close($ch);
?>