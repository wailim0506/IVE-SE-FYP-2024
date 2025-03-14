<?php

namespace models;

class modelAnchorModel
{
    private $conn;

    public function __construct($conn)
    {
        $this->conn = $conn;
    }

    public function delModelAnchor($id)
    {
        $sql = "UPDATE model_anchor SET Status = 'deleted' WHERE ModelAnchorID = ?";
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
            return false;
        }
    }

    public function getAllModelAnchor()
    {
        $sql = "SELECT * FROM model_anchor x, hot_spot y WHERE x.Status = 'active' AND x.HotSpotID = y.HotSpotID";
        $result = mysqli_query($this->conn, $sql);
        $models = [];
        if (mysqli_num_rows($result) > 0) {
            while ($row = mysqli_fetch_assoc($result)) {
                $models[] = $row;
            }
        }
        echo "<script>console.log('" . json_encode($models) . "');</script>";
        return $models;
    }

    public function addModelAnchor($newRecordID, $modelID, $latitude, $longitude, $altitude, $audioID, $hotSpotID)
    {
        $sql = "INSERT INTO model_anchor (ModelAnchorID, ModelID, HotSpotID, AudioID, Status, Latitude, Longitude, Altitude) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        $stmt = mysqli_prepare($this->conn, $sql);
        if ($stmt) {
            $status = 'active';
            mysqli_stmt_bind_param($stmt, 'ssssssss', $newRecordID, $modelID, $hotSpotID, $audioID, $status, $latitude, $longitude, $altitude);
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

    public function countModelAnchor()
    {
        $sql = "SELECT COUNT(ModelAnchorID) AS total FROM model_anchor";
        $result = mysqli_query($this->conn, $sql);
        $row = mysqli_fetch_assoc($result);
        return $row['total'];
    }

    public function displayAnchorOnMap()
    {
//        $sql = "SELECT ma.*, m.ModelName
//                       FROM model_anchor ma
//                       JOIN model m ON ma.ModelID = m.ModelID
//                       WHERE ma.Status = 'active'";
        $sql = "SELECT * FROM model_anchor x, hot_spot y, model z WHERE x.Status = 'active' AND x.HotSpotID = y.HotSpotID AND x.ModelID = z.ModelID";
        $result = mysqli_query($this->conn, $sql);
        $models = [];
        if (mysqli_num_rows($result) > 0) {
            while ($row = mysqli_fetch_assoc($result)) {
                $models[] = $row;
            }
        }
        return $models;
    }

    public function displayModelOnMap()
    {
        $sql = "SELECT * FROM model_anchor x, model y WHERE x.Status = 'active' AND x.ModelID = y.ModelID";
        $result = mysqli_query($this->conn, $sql);
        $models = [];
        if (mysqli_num_rows($result) > 0) {
            while ($row = mysqli_fetch_assoc($result)) {
                $models[] = $row;
            }
        }
        return $models;
    }

    public function getAnchorByID($id)
    {
        $sql = "SELECT * FROM model_anchor,model WHERE ModelAnchorID = ? AND model.ModelID = model_anchor.ModelID";
        $stmt = mysqli_prepare($this->conn, $sql);
        if ($stmt) {
            mysqli_stmt_bind_param($stmt, 's', $id);
            mysqli_stmt_execute($stmt);
            $result = mysqli_stmt_get_result($stmt);
            $row = mysqli_fetch_assoc($result);
            return $row;
        } else {
            return false;
        }
    }

    public function editModelAnchor($id, $modelID, $latitude, $longitude, $altitude, $audioID, $hotSpotID, $tilt, $roll, $scale)
    {
        $sql = "UPDATE model_anchor SET ModelID = ?, Latitude = ?, Longitude = ?, Altitude = ?, AudioID = ?,HotSpotID = ?, Tilt = ?, Roll = ?, Scale = ? WHERE ModelAnchorID = ?";
        $stmt = mysqli_prepare($this->conn, $sql);
        if ($stmt) {
            mysqli_stmt_bind_param($stmt, 'ssssssssss', $modelID, $latitude, $longitude, $altitude, $audioID, $hotSpotID, $tilt, $roll, $scale, $id);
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

    public function getAllHotSpot()
    {
    }
}