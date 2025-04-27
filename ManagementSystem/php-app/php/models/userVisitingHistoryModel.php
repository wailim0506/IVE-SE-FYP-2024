<?php

namespace models;

class userVisitingHistoryModel
{
    private $conn;

    public function __construct($conn)
    {
        $this->conn = $conn;
    }

    public function getTotalVisit()
    {
        $sql = "SELECT COUNT(*) as total FROM user_visit_history a, model_anchor b WHERE a.ModelAnchorID = b.ModelAnchorID AND b.Status = 'active' ORDER BY RecordID DESC";
        $result = mysqli_query($this->conn, $sql);
        $row = mysqli_fetch_assoc($result);
        return $row['total'];
    }

    public function getUniqueUserNumber()
    {
        $sql = "SELECT COUNT(DISTINCT UserID) as unique_users FROM user_visit_history ORDER BY RecordID DESC";
        $result = mysqli_query($this->conn, $sql);
        $row = mysqli_fetch_assoc($result);
        return $row['unique_users'];
    }

    public function getUniqueLocationNumber()
    {
        $sql = "SELECT COUNT(DISTINCT b.ModelAnchorID) as unique_locations FROM user_visit_history a, model_anchor b WHERE b.Status = 'active' ORDER BY RecordID DESC";
        $result = mysqli_query($this->conn, $sql);
        $row = mysqli_fetch_assoc($result);
        return $row['unique_locations'];

    }

    public function getMostVisitedLocation()
    {
        $sql = "SELECT uvh.ModelAnchorID, hs.Name, m.ModelName, COUNT(*) as visit_count 
                     FROM user_visit_history uvh
                     JOIN model_anchor ma ON uvh.ModelAnchorID = ma.ModelAnchorID
                     JOIN hot_spot hs ON ma.HotSpotID = hs.HotSpotID
                     JOIN model m ON ma.ModelID = m.ModelID
                     Where ma.Status = 'active'
                     GROUP BY uvh.ModelAnchorID, hs.Name, m.ModelName 
                     ORDER BY visit_count DESC 
                     LIMIT 1";
        $result = mysqli_query($this->conn, $sql);
        $row = mysqli_fetch_assoc($result);
        return $row;
    }

    public function getVisitByLast30Day(): array
    {
        $sql = "SELECT VisitDate, COUNT(*) as visits, COUNT(DISTINCT UserID) as unique_users FROM user_visit_history GROUP BY VisitDate ORDER BY VisitDate LIMIT 30";
        $result = mysqli_query($this->conn, $sql);
        $visits = [];
        while ($row = mysqli_fetch_assoc($result)) {
            $visits[] = $row;
        }
        return $visits;
    }

    public function getVisitByTime(): array
    {
        $sql = "SELECT HOUR(STR_TO_DATE(VisitTime, '%H:%i')) as hour, COUNT(*) as visits FROM user_visit_history GROUP BY hour 
                ORDER BY hour";
        $result = mysqli_query($this->conn, $sql);
        $visits = [];
        while ($row = mysqli_fetch_assoc($result)) {
            $visits[] = $row;
        }
        return $visits;
    }

    public function getModelLocationForSelectMenu(): array
    {
        $sql = "SELECT DISTINCT ma.ModelAnchorID, hs.Name, m.ModelName 
                                                  FROM model_anchor ma 
                                                  INNER JOIN hot_spot hs ON ma.HotSpotID = hs.HotSpotID
                                                  INNER JOIN model m ON ma.ModelID = m.ModelID
                                                  WHERE ma.Status = 'active'
                                                  ORDER BY ma.ModelAnchorID";
        $result = mysqli_query($this->conn, $sql);
        $locations = [];
        while ($row = mysqli_fetch_assoc($result)) {
            $locations[] = $row;
        }
        return $locations;
    }

    public function getVisitHistory(): array
    {
        $sql = "SELECT * FROM user_visit_history x, model_anchor y, hot_spot z, model a WHERE x.ModelAnchorID = y.ModelAnchorID AND y.HotSpotID = z.HotSpotID AND y.ModelID = a.ModelID ORDER BY RecordID";
        $result = mysqli_query($this->conn, $sql);
        $visits = [];
        while ($row = mysqli_fetch_assoc($result)) {
            $visits[] = $row;
        }
        return $visits;
    }
}