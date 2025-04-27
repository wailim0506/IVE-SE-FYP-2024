<?php

namespace models;

class adminModel
{
    private $conn;

    public function __construct($conn)
    {
        $this->conn = $conn;
    }

    public function getPassword($uname)
    {
        $sql = "SELECT Password FROM admin WHERE UserName = ?";
        $stmt = mysqli_prepare($this->conn, $sql);
        if ($stmt) {
            mysqli_stmt_bind_param($stmt, 's', $uname);
            if (mysqli_stmt_execute($stmt)) {
                $result = mysqli_stmt_get_result($stmt);
                if (mysqli_num_rows($result) == 0) {
                    return false;
                } else {
                    $row = mysqli_fetch_assoc($result);
                    return $row;
                }
            } else {
                return false;
            }
        } else {
            return false;
        }
    }
}