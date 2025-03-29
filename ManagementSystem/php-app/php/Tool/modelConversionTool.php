<?php
// Set headers for API usage
header('Content-Type: application/json');
header('Access-Control-Allow-Origin: *'); // For cross-origin requests
header('Access-Control-Allow-Methods: POST');
header('Access-Control-Allow-Headers: Content-Type');

// Function to convert and save the file
function convertFile($inputFilePath, $outputDir, $fromFormat, $toFormat, $token, $customFileName = null)
{
    // Generate a unique output file name using the original name and a timestamp
    $originalName = basename($inputFilePath);
    $fileName = $customFileName ? $customFileName : pathinfo($originalName, PATHINFO_FILENAME);
    $outputFileName = $fileName . '.glb';
    $outputFilePath = $outputDir . '/' . $outputFileName;

    // Open a file handle to write the converted file
    $fileHandle = fopen($outputFilePath, 'wb');
    if (!$fileHandle) {
        return false; // Return false if we can't create the file
    }

    // Set up cURL to call the conversion API
    $ch = curl_init();
    curl_setopt($ch, CURLOPT_URL, 'https://api.convert3d.org/convert');
    curl_setopt($ch, CURLOPT_POST, true);

    // Prepare the POST data with the file and formats
    $postData = [
        'file' => new CURLFile($inputFilePath),
        'from_format' => $fromFormat,
        'to_format' => $toFormat
    ];
    curl_setopt($ch, CURLOPT_POSTFIELDS, $postData);

    // Add the authorization token
    $headers = ['Authorization: Token ' . $token];
    curl_setopt($ch, CURLOPT_HTTPHEADER, $headers);

    // Write the API response directly to the file
    curl_setopt($ch, CURLOPT_FILE, $fileHandle);

    // Execute the cURL request
    $result = curl_exec($ch);
    $httpCode = curl_getinfo($ch, CURLINFO_HTTP_CODE);

    // Clean up
    curl_close($ch);
    fclose($fileHandle);

    // Check if the conversion was successful
    if ($result === false || $httpCode != 200) {
        unlink($outputFilePath); // Delete the file if conversion failed
        return false;
    }

    return $outputFilePath; // Return the path of the saved file
}

// API handling code
if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_FILES['file'])) {
    // Replace with your actual API token
    $token = '15af042c-db41-4b48-8fc4-2e3718fe045e';
    
    // Define the directory where files will be saved
    $outputDir = $_SERVER['DOCUMENT_ROOT'] . '/uploads/Model/Model';
    
    // If the path is relative to the current file
    if (!file_exists($outputDir)) {
        // Try a path relative to the project root
        $projectRoot = dirname(dirname(dirname(__FILE__))); // Go up to php-app directory
        $outputDir = $projectRoot . '/uploads/Model/Model';
    }
    
    $file = $_FILES['file'];
    $outputFileName = isset($_POST['outputFileName']) ? $_POST['outputFileName'] : null;

    // Check if the file uploaded successfully
    if ($file['error'] === UPLOAD_ERR_OK) {
        $inputFilePath = $file['tmp_name'];

        // Ensure the output directory exists
        if (!is_dir($outputDir)) {
            mkdir($outputDir, 0755, true);
        }

        // Convert the file and save it with the custom name if provided
        $savedFilePath = convertFile($inputFilePath, $outputDir, 'usdz', 'glb', $token, $outputFileName);

        // Return the result as JSON
        if ($savedFilePath) {
            echo json_encode([
                'success' => true,
                'filePath' => $savedFilePath,
                'fileName' => basename($savedFilePath),
                'message' => 'Successfully converted from USDZ to GLB'
            ]);
        } else {
            echo json_encode([
                'success' => false,
                'message' => 'Conversion failed. Please try again.'
            ]);
        }
    } else {
        echo json_encode([
            'success' => false,
            'message' => 'File upload error: ' . $file['error']
        ]);
    }
} else {
    echo json_encode([
        'success' => false,
        'message' => 'Invalid request. Please send a POST request with a file.'
    ]);
}
?>
