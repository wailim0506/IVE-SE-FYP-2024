<?php

namespace models;

class hotSpotModel
{
    private $conn;

    public function __construct($conn)
    {
        $this->conn = $conn;
    }

    public function delHotSpot($id): bool
    {
        $sql = "UPDATE hot_spot SET Status='deleted' WHERE HotSpotID='$id'";
        $result = mysqli_query($this->conn, $sql);
        if ($result) {
            return true;
        } else {
            return false;
        }
    }

    public function editHotSpot($id, $name): bool
    {
        $sql = "UPDATE hot_spot SET Name=? WHERE HotSpotID=?";
        $stmt = mysqli_prepare($this->conn, $sql);
        if ($stmt) {
            mysqli_stmt_bind_param($stmt, 'ss', $name, $id);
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

    public function countHotSpot()
    {
        $sql = "SELECT COUNT(HotSpotID) AS total FROM hot_spot";
        $result = mysqli_query($this->conn, $sql);
        $row = mysqli_fetch_assoc($result);
        return $row['total'];
    }

    public function addHotSpot($newID, $imageName, $tmp_name, $addImageName, $name, $description, $latitude, $longitude): bool
    {
        $uploads_dir = '../uploads/HotSpot';
        $file_name = "";
        $image = $imageName;
        $file_extension = pathinfo($image, PATHINFO_EXTENSION);
        $file_name = $newID . "_" . $addImageName . "." . $file_extension;
        $target_path = "$uploads_dir/$file_name";
        if (move_uploaded_file($tmp_name, $target_path)) {
            echo "<script>console.log('File uploaded successfully!');</script>";
        } else {
            echo "<script>console.log('Failed to upload file!');</script>";
            echo "<script>console.log('Error: " . print_r($_FILES['addImage']['error'], true) . "');</script>";
        }

        $sql = "INSERT INTO hot_spot (HotSpotID, name, description, coverImage,latitude,longitude,altitude) VALUES (?, ?, ?, ?, ?, ?, 0)";
        $stmt = mysqli_prepare($this->conn, $sql);
        if ($stmt) {
            mysqli_stmt_bind_param($stmt, 'ssssss', $newID, $name, $description, $file_name, $latitude, $longitude);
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

    public function getAllHotSpot(): array
    {
        $sql = "SELECT * FROM hot_spot WHERE status='active'";
        $result = mysqli_query($this->conn, $sql);
        $hotSpots = [];
        while ($row = mysqli_fetch_assoc($result)) {
            $hotSpots[] = $row;
        }
        return $hotSpots;
    }

    public function getHotSpot($id): array
    {
        $sql = "SELECT * FROM hot_spot WHERE status='active'";
        if ($id != "") {
            $sql = $sql . " AND HotSpotID='$id'";
        }
        $result = mysqli_query($this->conn, $sql);
        $hotSpots = [];
        while ($row = mysqli_fetch_assoc($result)) {
            $hotSpots[] = $row;
        }
        return $hotSpots;
    }

    public function updateDesc($id, $desc)
    {
        $sql = "UPDATE hot_spot SET Description = ? WHERE HotSpotId = ?";
        $stmt = mysqli_prepare($this->conn, $sql);
        if ($stmt) {
            mysqli_stmt_bind_param($stmt, 'ss', $desc, $id);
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

    public function setCoverImage($id, $cover)
    {
        $sql = "UPDATE hot_spot SET CoverImage = ? WHERE HotSpotId = ?";
        $stmt = mysqli_prepare($this->conn, $sql);
        if ($stmt) {
            mysqli_stmt_bind_param($stmt, 'ss', $cover, $id);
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

    public function getOneHotSpot($id)
    {
        $sql = "SELECT * FROM hot_spot WHERE HotSpotId = '$id'";
        $result = mysqli_query($this->conn, $sql);
        $row = mysqli_fetch_assoc($result);
        return $row;
    }

    public function updateName($id, $name): bool
    {
        $sql = "UPDATE hot_spot SET Name = ? WHERE HotSpotId = ?";
        $stmt = mysqli_prepare($this->conn, $sql);
        if ($stmt) {
            mysqli_stmt_bind_param($stmt, 'ss', $name, $id);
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

    public function updateScope($id, $name): bool
    {
        $sql = "UPDATE hot_spot SET Scope = ? WHERE HotSpotId = ?";
        $stmt = mysqli_prepare($this->conn, $sql);
        if ($stmt) {
            mysqli_stmt_bind_param($stmt, 'ss', $name, $id);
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

    public function updateCoor($id, $latitude, $longitude)
    {
        $sql = "UPDATE hot_spot SET latitude = ?, longitude = ? WHERE HotSpotId = ?";
        $stmt = mysqli_prepare($this->conn, $sql);
        if ($stmt) {
            mysqli_stmt_bind_param($stmt, 'sss', $latitude, $longitude, $id);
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

    public function getAllHotSpotLatLng(): array
    {
        $sql = "SELECT HotSpotID, Name, latitude, longitude, Scope FROM hot_spot WHERE status='active'";
        $result = mysqli_query($this->conn, $sql);
        $hotSpots = [];
        while ($row = mysqli_fetch_assoc($result)) {
            $hotSpots[] = $row;
        }
        return $hotSpots;
    }
}