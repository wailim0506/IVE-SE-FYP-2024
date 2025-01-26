<?php
function getAIResponse() {
    $url = 'http://node-app:3000/api/chat';
    $data = json_encode([
        'messages' => [
            ['role' => 'user', 'content' => 'Hello, who are you?']
        ]
    ]);
    
    $ch = curl_init($url);
    curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);
    curl_setopt($ch, CURLOPT_POST, true);
    curl_setopt($ch, CURLOPT_POSTFIELDS, $data);
    curl_setopt($ch, CURLOPT_HTTPHEADER, [
        'Content-Type: application/json',
        'Content-Length: ' . strlen($data)
    ]);
    
    $response = curl_exec($ch);
    curl_close($ch);
    
    return json_decode($response, true);
}

$aiResponse = getAIResponse();
?>
<!DOCTYPE html>
<html>
<head>
    <title>AI Response Test</title>
    <script>
        // Log the response to browser console
        window.onload = function() {
            <?php if(isset($aiResponse['response'])): ?>
                console.log('AI Response:', <?= json_encode($aiResponse['response']) ?>);
            <?php else: ?>
                console.error('Error:', <?= json_encode($aiResponse['error'] ?? 'Unknown error') ?>);
            <?php endif; ?>
        };
    </script>
</head>
<body>
    <h1>Check Browser Console for AI Response (F12)</h1>
    <p>Response status: <?= isset($aiResponse['response']) ? 'Received' : 'Error' ?></p>
</body>
</html>