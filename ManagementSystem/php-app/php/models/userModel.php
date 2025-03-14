<?php

namespace models;

class userModel
{
    private $conn;

    public function __construct($conn)
    {
        $this->conn = $conn;
    }

    public function editUser($editUserName, $editUserEmail, $editJoinDate, $editUserID): bool
    {
        $sql = "UPDATE user SET UserName=?, Email=?, JoinDate=? WHERE UserID=?";
        $stmt = mysqli_prepare($this->conn, $sql);
        if ($stmt) {
            mysqli_stmt_bind_param($stmt, 'ssss', $editUserName, $editUserEmail, $editJoinDate, $editUserID);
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

    public function delUser($delUserID): bool
    {
        $sql = "UPDATE user SET status='deleted' WHERE UserID=?";
        $stmt = mysqli_prepare($this->conn, $sql);

        if ($stmt) {
            mysqli_stmt_bind_param($stmt, 's', $delUserID);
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

    public function addUser($newUserID, $addUserName, $addUserEmail, $addUserPassword, $addJoinDate, $status): bool
    {
        $sql = "INSERT INTO user (UserID, UserName, Email, Password, JoinDate, Status) VALUES (?,?,?,?,?,?)";
        $stmt = mysqli_prepare($this->conn, $sql);
        if ($stmt) {
            mysqli_stmt_bind_param($stmt, 'ssssss', $newUserID, $addUserName, $addUserEmail, $addUserPassword, $addJoinDate, $status);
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

    public function countUser()
    {
        $sql = "SELECT COUNT(UserID) AS total FROM user";
        $result = mysqli_query($this->conn, $sql);
        $row = mysqli_fetch_assoc($result);
        return $row['total'];
    }

    public function getUser($status): array
    {
        $sql = "SELECT * FROM user";
        if ($status != 'all') {
            $sql = $sql . " WHERE Status='$status'";
        }
        $result = mysqli_query($this->conn, $sql);
        $users = [];
        while ($row = mysqli_fetch_assoc($result)) {
            $users[] = $row;
        }
        return $users;
    }
}