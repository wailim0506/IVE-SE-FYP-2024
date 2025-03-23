<?php
global $conn;
include '../databaseConnection.php';
require_once __DIR__ . '/../controllers/audioController.php';
$audioController = new \controllers\audioController($conn);
?>


<?php
$text = '';
$placeName = '';
$hotSpotID = '';
if (isset($_REQUEST['text']) && isset($_REQUEST['placeName'])) {
    $text = $_REQUEST['text'];
    $placeName = str_replace(' ', '', $_REQUEST['placeName']);
    $hotSpotID = $_REQUEST['id'];
}
function base64url_encode($data) {
    return rtrim(strtr(base64_encode($data), '+/', '-_'), '=');
}

// Path to your service account key JSON file
$key_file = 'googleKey.json';
$key_data = json_decode(file_get_contents($key_file), true);
$client_email = $key_data['client_email'];
$private_key = $key_data['private_key'];

// Create JWT
$header = ['alg' => 'RS256', 'typ' => 'JWT'];
$header_encoded = base64url_encode(json_encode($header));

$payload = [
    'iss' => $client_email,
    'scope' => 'https://www.googleapis.com/auth/cloud-platform',
    'aud' => 'https://oauth2.googleapis.com/token',
    'iat' => time(),
    'exp' => time() + 3600,
];
$payload_encoded = base64url_encode(json_encode($payload));

$to_sign = $header_encoded . '.' . $payload_encoded;
$signature = '';
openssl_sign($to_sign, $signature, $private_key, OPENSSL_ALGO_SHA256);
$signature_encoded = base64url_encode($signature);

$jwt = $to_sign . '.' . $signature_encoded;

// Get access token
$ch = curl_init('https://oauth2.googleapis.com/token');
curl_setopt($ch, CURLOPT_POST, true);
curl_setopt($ch, CURLOPT_POSTFIELDS, 'grant_type=urn:ietf:params:oauth:grant-type:jwt-bearer&assertion=' . $jwt);
curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);
$response = curl_exec($ch);
$http_code = curl_getinfo($ch, CURLINFO_HTTP_CODE);
curl_close($ch);

if ($http_code != 200) {
    die('Error getting access token: ' . $response);
}

$token_data = json_decode($response, true);
$access_token = $token_data['access_token'];

// Prepare request body for Text-to-Speech
$request_body = [
    'input' => ['text' => $text],
    'voice' => ['languageCode' => 'en-US'],
    'audioConfig' => ['audioEncoding' => 'MP3'],
];
$json_body = json_encode($request_body);

// Make request to Text-to-Speech API
$ch = curl_init('https://texttospeech.googleapis.com/v1/text:synthesize');
curl_setopt($ch, CURLOPT_POST, true);
curl_setopt($ch, CURLOPT_POSTFIELDS, $json_body);
curl_setopt($ch, CURLOPT_HTTPHEADER, [
    'Authorization: Bearer ' . $access_token,
    'Content-Type: application/json',
]);
curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);
$response = curl_exec($ch);
$http_code = curl_getinfo($ch, CURLINFO_HTTP_CODE);
curl_close($ch);

if ($http_code != 200) {
    die('Error synthesizing speech: ' . $response);
}

$response_data = json_decode($response, true);
$audio_content = base64_decode($response_data['audioContent']);

// Use the audioController to save the TTS audio to the database
$audioTitle = $placeName;
$description = "Audio for hotspot " . $placeName;

// Add the audio and get the new ID
$newID = $audioController->addTTSAudio($audio_content, $audioTitle, $description);

if ($newID) {
    echo "Successfully saved audio to database with ID: " . $newID;
} else {
    echo "Error saving audio to database";
}
?>