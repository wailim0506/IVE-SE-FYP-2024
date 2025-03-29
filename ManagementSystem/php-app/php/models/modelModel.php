<?php

namespace models;
use CURLFile;

class modelModel
{
    private $conn;

    public function __construct($conn)
    {
        $this->conn = $conn;
    }

    public function getAllModel(): array
    {
        $sql = "SELECT * FROM model where status='active'";
        $result = mysqli_query($this->conn, $sql);
        $models = [];
        if (mysqli_num_rows($result) > 0) {
            while ($row = mysqli_fetch_assoc($result)) {
                $models[] = $row;
            }
        }
        return $models;
    }

    public function countModel()
    {
        $sql = "SELECT COUNT(ModelID) AS total FROM model";
        $result = mysqli_query($this->conn, $sql);
        $row = mysqli_fetch_assoc($result);
        return $row['total'];
    }

    public function convertFile($inputFilePath, $outputDir, $fromFormat, $toFormat, $token)
{
    // Generate a unique output file name using the original name and a timestamp
    $originalName = basename($inputFilePath);
    $outputFileName = pathinfo($originalName, PATHINFO_FILENAME) . '.glb';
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

    return $outputFileName; // Return the path of the saved file
}

    public function addModel($newID, $name, $model_tmp_name, $modelName, $preview_tmp_name, $previewName, $description): bool
    {
        $uploads_dir = '../uploads/Model/Model//forIOS';
        $file_name = "";
        //$tmp_name = $_FILES['addModel']['tmp_name'][0];
        $file_extension = pathinfo($modelName, PATHINFO_EXTENSION);
        $file_name = $newID . "_" . $name . "." . $file_extension;
        $target_path = "$uploads_dir/$file_name";
        if (move_uploaded_file($model_tmp_name, $target_path)) {
            echo "<script>console.log('File uploaded successfully!');</script>";
        } else {
            echo "<script>console.log('Failed to upload file!');</script>";
        }

        //$file_name2 =  $this->convertFile($target_path, '../uploads/Model/Model/', $file_extension, 'glb', '15af042c-db41-4b48-8fc4-2e3718fe045e');
       $file_name2 = $file_name;

        $uploads_dir = '../uploads/Model/Preview';
        $preview_name = $newID . "_" . $name . "." . pathinfo($previewName, PATHINFO_EXTENSION);
        $target_path = "$uploads_dir/$preview_name";
        if (move_uploaded_file($preview_tmp_name, $target_path)) {
            echo "<script>console.log('File uploaded successfully!');</script>";
        } else {
            echo "<script>console.log('Failed to upload file!');</script>";
            echo "<script>console.log('Error: " . print_r($_FILES['addImage']['error'], true) . "');</script>";
        }

        $sql = "INSERT INTO model (ModelID, ModelName, ModelFileName,ModelFileNameForIos, PreviewImgName, Description) VALUES (?,?,?,?,?,?)";
        $stmt = mysqli_prepare($this->conn, $sql);
        if ($stmt) {
            mysqli_stmt_bind_param($stmt, 'ssssss', $newID, $name, $file_name2,$file_name, $preview_name, $description);
            if (mysqli_stmt_execute($stmt)) {
                mysqli_stmt_close($stmt);
                return true;
            } else {
                mysqli_stmt_close($stmt);
                return false;
            }
        } else {
            return false;
        }
    }

    public function delModel($id): bool
    {
        $sql = "SELECT ModelFileName, PreviewImgName, ModelFileNameForIos FROM model WHERE ModelID = ?";
        $stmt = mysqli_prepare($this->conn, $sql);
        if ($stmt) {
            mysqli_stmt_bind_param($stmt, 's', $id);
            $result = mysqli_stmt_execute($stmt);
            if ($result) {
                $result = mysqli_stmt_get_result($stmt);
                $row = mysqli_fetch_assoc($result);
                $uploads_dir = '../uploads/Model/Model';
                $file_path = "$uploads_dir/" . $row['ModelFileName'];
                if (unlink($file_path)) {
                    echo "<script>console.log('File deleted successfully!');</script>";
                } else {
                    echo "<script>console.log('Failed to delete file!');</script>";
                }

                $uploads_dir = '../uploads/Model/Model/forIOS';
                $file_path = "$uploads_dir/" . $row['ModelFileNameForIos'];
                if (unlink($file_path)) {
                    echo "<script>console.log('File deleted successfully!');</script>";
                } else {
                    echo "<script>console.log('Failed to delete file!');</script>";
                }

                $uploads_dir = '../uploads/Model/Preview';
                $file_path = "$uploads_dir/" . $row['PreviewImgName'];
                if (unlink($file_path)) {
                    echo "<script>console.log('File deleted successfully!');</script>";
                } else {
                    echo "<script>console.log('Failed to delete file!');</script>";
                }

                $sql = "UPDATE model SET status = 'deleted' WHERE ModelID = ?";
                $stmt = mysqli_prepare($this->conn, $sql);
                if ($stmt) {
                    mysqli_stmt_bind_param($stmt, 's', $id);
                    if (mysqli_stmt_execute($stmt)) {
                        $sql = "UPDATE model_anchor SET status = 'deleted' WHERE ModelID = ?";
                        $stmt = mysqli_prepare($this->conn, $sql);
                        if ($stmt) {
                            mysqli_stmt_bind_param($stmt, 's', $id);
                            if (mysqli_stmt_execute($stmt)) {
                                mysqli_stmt_close($stmt);
                                return true;
                            } else {
                                mysqli_stmt_close($stmt);
                                return false;
                            }
                        } else {
                            mysqli_stmt_close($stmt);
                            return false;
                        }
                    } else {
                        mysqli_stmt_close($stmt);
                        return false;
                    }
                } else {
                    return false;
                }
            } else {
                mysqli_stmt_close($stmt);
                return false;
            }
        } else {
            return false;
        }
    }

    public function getModelFileNameById($id)
    {
        $sql = "SELECT ModelFileName FROM model WHERE ModelID = ?";
        $stmt = mysqli_prepare($this->conn, $sql);
        if ($stmt) {
            mysqli_stmt_bind_param($stmt, 's', $id);
            if (mysqli_stmt_execute($stmt)) {
                $result = mysqli_stmt_get_result($stmt);
                $row = mysqli_fetch_assoc($result);
                return $row['ModelFileName'];
            } else {
                return false;
            }
        } else {
            return false;
        }
    }

    public function getPreviewImgNameById($id)
    {
        $sql = "SELECT PreviewImgName FROM model WHERE ModelID = ?";
        $stmt = mysqli_prepare($this->conn, $sql);
        if ($stmt) {
            mysqli_stmt_bind_param($stmt, 's', $id);
            if (mysqli_stmt_execute($stmt)) {
                $result = mysqli_stmt_get_result($stmt);
                $row = mysqli_fetch_assoc($result);
                return $row['PreviewImgName'];
            } else {
                return false;
            }
        } else {
            return false;
        }
    }

    public function updateModel($name, $file_name, $preview_name, $id, $description,$file_name2)
    {
        $sql = "UPDATE model SET ModelName = ?, ModelFileName = ?, ModelFileNameForIos = ?, PreviewImgName = ?, Description = ? WHERE ModelID = ?";
        $stmt = mysqli_prepare($this->conn, $sql);
        if ($stmt) {
            mysqli_stmt_bind_param($stmt, 'ssssss', $name, $file_name2,$file_name, $preview_name, $description, $id);
            if (mysqli_stmt_execute($stmt)) {
                mysqli_stmt_close($stmt);
                return true;
            } else {
                mysqli_stmt_close($stmt);
                return false;
            }
        } else {
            return false;
        }
    }

    public function getModelNameById($id)
    {
        $modelSql = "SELECT ModelName FROM model WHERE ModelID = ?";
        $stmt = mysqli_prepare($this->conn, $modelSql);
        if ($stmt) {
            mysqli_stmt_bind_param($stmt, 's', $id);
            if (mysqli_stmt_execute($stmt)) {
                $result = mysqli_stmt_get_result($stmt);
                $row = mysqli_fetch_assoc($result);
                return $row['ModelName'];
            } else {
                return false;
            }
        } else {
            return false;
        }
    }
}