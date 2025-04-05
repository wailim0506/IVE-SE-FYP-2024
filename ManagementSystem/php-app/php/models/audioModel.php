<?php

namespace models;

use getID3;

require_once __DIR__ . '/../../vendor/james-heinrich/getid3/getid3/getid3.php';

class audioModel
{
    private $conn;

    public function __construct($conn)
    {
        $this->conn = $conn;
    }

    public function countAudio()
    {
        $sql = "SELECT COUNT(AudioID) AS total FROM audio";
        $result = mysqli_query($this->conn, $sql);
        $row = mysqli_fetch_assoc($result);
        return $row['total'];
    }

    public function addAudio($newID, $tmp_name, $audiFileName, $audioTitle, $description): bool
    {
        $uploads_dir = '../uploads/Audio';
        $file_extension = pathinfo($audiFileName, PATHINFO_EXTENSION);
        $file_name = $newID . "_" . $audioTitle . "." . $file_extension;
        $target_path = "$uploads_dir/$file_name";

        if (move_uploaded_file($tmp_name, $target_path)) {
            $getID3 = new getID3();

            $fileInfo = $getID3->analyze($target_path);

            $duration = isset($fileInfo['playtime_seconds']) ? round($fileInfo['playtime_seconds']) : 0;

            $title = mysqli_real_escape_string($this->conn, $_POST['audioTitle']);
            $description = mysqli_real_escape_string($this->conn, $description);
            $fileSize = filesize($target_path);

            $sql = "INSERT INTO audio (AudioID, Title, FileName, FileSize, Duration, Description, UploadDate) 
                VALUES (?, ?, ?, ?, ?, ?, NOW())";
            $stmt = mysqli_prepare($this->conn, $sql);
            if ($stmt) {
                mysqli_stmt_bind_param($stmt, 'ssssss', $newID, $title, $file_name, $fileSize, $duration, $description);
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
        } else {
            return false;
        }
    }

    public function addTTSAudio($newID, $audioContent, $audioTitle, $description): bool
    {
        $uploads_dir = dirname(dirname(__DIR__)) . '/uploads/Audio';

        if (!is_dir($uploads_dir)) {
            if (!mkdir($uploads_dir, 0755, true)) {
                return false;
            }
        }

        $file_extension = 'mp3';
        $file_name = $newID . "_" . $audioTitle . "." . $file_extension;
        $target_path = "$uploads_dir/$file_name";

        if (file_put_contents($target_path, $audioContent)) {
            $getID3 = new getID3();

            $fileInfo = $getID3->analyze($target_path);

            $duration = isset($fileInfo['playtime_seconds']) ? round($fileInfo['playtime_seconds']) : 0;

            $title = mysqli_real_escape_string($this->conn, $audioTitle);
            $description = mysqli_real_escape_string($this->conn, $description);
            $fileSize = filesize($target_path);

            $sql = "INSERT INTO audio (AudioID, Title, FileName, FileSize, Duration, Description, UploadDate) 
                    VALUES (?, ?, ?, ?, ?, ?, NOW())";
            $stmt = mysqli_prepare($this->conn, $sql);

            if ($stmt) {
                mysqli_stmt_bind_param($stmt, 'ssssss', $newID, $title, $file_name, $fileSize, $duration, $description);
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
        } else {
            return false;
        }
    }

    public function editAudioNew($id, $title, $tmp_name, $editAudioFileName, $description): bool
    {
        $sql = "SELECT FileName FROM audio WHERE AudioID = '$id'";
        $result = mysqli_query($this->conn, $sql);
        $row = mysqli_fetch_assoc($result);
        $old_file = '../uploads/Audio/' . $row['FileName'];
        $file_extension = pathinfo($old_file, PATHINFO_EXTENSION);

        if (file_exists($old_file)) {
            unlink($old_file);
        }

        $uploads_dir = '../uploads/Audio';
        $file_extension = pathinfo($editAudioFileName, PATHINFO_EXTENSION);
        $file_name = $id . "_" . $title . "." . $file_extension;
        $target_path = "$uploads_dir/$file_name";

        if (move_uploaded_file($tmp_name, $target_path)) {
            $getID3 = new getID3();
            $fileInfo = $getID3->analyze($target_path);
            $duration = isset($fileInfo['playtime_seconds']) ? round($fileInfo['playtime_seconds']) : 0;
            $fileSize = filesize($target_path);

            $sql = "UPDATE audio SET 
                    Title = ?,
                    FileName = ?,
                    FileSize = ?,
                    Duration = ?,
                    Description = ?
                    WHERE AudioID = '$id'";
            $stmt = mysqli_prepare($this->conn, $sql);
            if ($stmt) {
                mysqli_stmt_bind_param($stmt, 'sssss', $title, $file_name, $fileSize, $duration, $description);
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
        } else {
            return false;
        }
    }

    public function renameAudio($id, $title, $description): bool
    {
        $sql = "SELECT FileName FROM audio WHERE AudioID = '$id'";
        $result = mysqli_query($this->conn, $sql);
        $row = mysqli_fetch_assoc($result);
        $old_file = '../uploads/Audio/' . $row['FileName'];
        $file_extension = pathinfo($old_file, PATHINFO_EXTENSION);

        $new_file_name = $id . "_" . $title . "." . $file_extension;
        $new_file_path = '../uploads/Audio/' . $new_file_name;

        if (rename($old_file, $new_file_path)) {
            $sql = "UPDATE audio SET 
                    Title = ?,
                    FileName = ?,
                    Description = ?
                    WHERE AudioID = '$id'";
            $stmt = mysqli_prepare($this->conn, $sql);
            if ($stmt) {
                mysqli_stmt_bind_param($stmt, 'sss', $title, $new_file_name, $description);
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
        } else {
            return false;
        }
    }

    public function delAudio($id): bool
    {
        $sql = "SELECT FileName FROM audio WHERE AudioID = '$id'";
        $result = mysqli_query($this->conn, $sql);
        $row = mysqli_fetch_assoc($result);

        $uploads_dir = '../uploads/Audio';
        $file_path = "$uploads_dir/" . $row['FileName'];
        if (file_exists($file_path)) {
            if (unlink($file_path)) {
                echo "<script>console.log('Audio file deleted successfully!');</script>";
            } else {
                echo "<script>console.log('Failed to delete audio file!');</script>";
            }
        }

        $sql = "DELETE FROM audio WHERE AudioID = '$id'";
        $result = mysqli_query($this->conn, $sql);
        if ($result) {
            return true;
        } else {
            return false;
        }
    }

    public function getAllAudio(): array
    {
        $sql = "SELECT * FROM audio ";
        $result = mysqli_query($this->conn, $sql);
        $audio = [];
        while ($row = mysqli_fetch_assoc($result)) {
            $audio[] = $row;
        }
        return $audio;
    }

    public function getAudioNameById($id)
    {
        $audioSql = "SELECT Title FROM audio WHERE AudioID = ?";
        $stmt = mysqli_prepare($this->conn, $audioSql);
        if ($stmt) {
            mysqli_stmt_bind_param($stmt, 's', $id);
            if (mysqli_stmt_execute($stmt)) {
                $result = mysqli_stmt_get_result($stmt);
                $row = mysqli_fetch_assoc($result);
                return $row['Title'];
            } else {
                return false;
            }
        } else {
            return false;
        }
    }
}