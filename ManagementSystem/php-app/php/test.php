<?php
// Function to convert and save the file
function convertFile($inputFilePath, $outputDir, $fromFormat, $toFormat, $token)
{
    // Generate a unique output file name using the original name and a timestamp
    $originalName = basename($inputFilePath);
    $outputFileName = pathinfo($originalName, PATHINFO_FILENAME) . '_' . time() . '.glb';
    $outputFilePath = $outputDir . '/' . $outputFileName;

    // Open a file handle to write the converted file
    $fileHandle = fopen($outputFilePath, 'wb');
    if (!$fileHandle) {
        return false; // Return false if we can’t create the file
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

// Replace with your actual API token
$token = '15af042c-db41-4b48-8fc4-2e3718fe045e';

// Define the directory where files will be saved
$outputDir = __DIR__;

// Handle the file upload and conversion
if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_FILES['file'])) {
    $file = $_FILES['file'];

    // Check if the file uploaded successfully
    if ($file['error'] === UPLOAD_ERR_OK) {
        $inputFilePath = $file['tmp_name'];

        // Ensure the output directory exists
        if (!is_dir($outputDir)) {
            mkdir($outputDir, 0755, true); // Create it with proper permissions
        }

        // Convert the file and save it
        $savedFilePath = convertFile($inputFilePath, $outputDir, 'dae', 'glb', $token);

        // Display the result
        if ($savedFilePath) {
            echo "File has been saved to: " . htmlspecialchars($savedFilePath);
        } else {
            echo "Conversion failed. Please try again.";
        }
    } else {
        echo "File upload error.";
    }
} else {
    // Display the upload form if no file has been submitted yet
    echo '
    <form action="" method="post" enctype="multipart/form-data">
        <label for="file">Upload a GLB file:</label><br>
        <input type="file" name="file" id="file" accept=".dae" required><br><br>
        <input type="submit" value="Convert and Save">
    </form>';
}
?>