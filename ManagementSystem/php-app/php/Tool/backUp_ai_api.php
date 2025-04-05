<?php
header('Content-Type: application/json');

$apiKey = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNTE4MjFmMzYtOTY0Ny00MjFhLWJlZjQtYTk0YjhhY2JkNDk4IiwidHlwZSI6ImFwaV90b2tlbiJ9.RX6pIhvLXQkqRbEBLdqxo2JFTXwqCa-0rAPJxs2_UvE';

$data = json_decode(file_get_contents('php://input'), true);
$userMessage = $data['message'] ?? '';

try {
    $response = makeEdenAIRequest($apiKey, $userMessage);
    echo json_encode(['response' => $response]);
} catch (Exception $e) {
    http_response_code(500);
    echo json_encode(['error' => $e->getMessage()]);
}


function makeEdenAIRequest($apiKey, $userMessage)
{
    $url = 'https://api.edenai.run/v2/multimodal/chat';

    $payload = [
        'providers' => ['openai/gpt-4'],
        'messages' => [
            [
                'role' => 'user',
                'content' => [
                    [
                        'type' => 'text',
                        'content' => ['text' => $userMessage]
                    ]
                ]
            ]
        ]
    ];

    $ch = curl_init($url);
    curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);
    curl_setopt($ch, CURLOPT_HTTPHEADER, [
        'Authorization: Bearer ' . $apiKey,
        'Content-Type: application/json'
    ]);
    curl_setopt($ch, CURLOPT_POST, true);
    curl_setopt($ch, CURLOPT_POSTFIELDS, json_encode($payload));

    $response = curl_exec($ch);
    $httpCode = curl_getinfo($ch, CURLINFO_HTTP_CODE);

    if (curl_errno($ch)) {
        throw new Exception('Curl error: ' . curl_error($ch));
    }

    curl_close($ch);

    $result = json_decode($response, true);

    if ($httpCode !== 200) {
        throw new Exception('API error: ' . ($result['error']['message'] ?? 'Unknown error'));
    }

    if (isset($result['openai/gpt-4']['generated_text'])) {
        return $result['openai/gpt-4']['generated_text'];
    }

    if (isset($result['openai/gpt-4']['message']['content'][0]['content']['text'])) {
        return $result['openai/gpt-4']['message']['content'][0]['content']['text'];
    }

    error_log('Unexpected API response structure: ' . print_r($result, true));
    return 'No response could be parsed from API';
}

