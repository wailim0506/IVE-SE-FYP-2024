<?php

namespace models;
require_once __DIR__ . '/../Tool/aes_gcm_utils.php';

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

    public function updatePassword($username, $currentPassword, $newPassword, $confirmPassword)
    {
        $sql = "SELECT Password FROM admin WHERE UserName = ?";
        $stmt = $this->conn->prepare($sql);
        $stmt->bind_param('s', $username);
        $stmt->execute();
        $result = $stmt->get_result();

        if ($result->num_rows > 0) {
            $row = $result->fetch_assoc();
            $password = $row['Password'];

            if (decryptData('key', $password) === $currentPassword) {
                if ($newPassword === $confirmPassword) {
                    $hashedPassword = encryptData('key', $newPassword);
                    $updateSql = "UPDATE admin SET Password = ? WHERE UserName = ?";
                    $updateStmt = $this->conn->prepare($updateSql);
                    $updateStmt->bind_param('ss', $hashedPassword, $username);
                    $updateStmt->execute();
                    $result = ['status' => 'success'];
                    return json_encode($result);
                } else {
                    $result = ['status' => 'error', 'type' => 'match'];
                    return json_encode($result);
                }
            } else {
                $result = ['status' => 'error', 'type' => 'current'];
                return json_encode($result);
            }
        } else {
            $result = ['status' => 'error', 'type' => 'user'];
            return json_encode($result);
        }
    }

    public function addAdmin($newAdminUsername, $adminEmail, $adminPassword, $confirmAdminPassword)
    {
        if ($adminPassword === $confirmAdminPassword) {
            // Check if username already exists
            $checkSql = "SELECT * FROM admin WHERE UserName = ? OR Email = ?";
            $checkStmt = $this->conn->prepare($checkSql);
            $checkStmt->bind_param('ss', $newAdminUsername, $adminEmail);
            $checkStmt->execute();
            $checkResult = $checkStmt->get_result();

            if ($checkResult->num_rows == 0) {
                // Get the next AdminID
                $idSql = "SELECT AdminID FROM admin ORDER BY AdminID DESC LIMIT 1";
                $idResult = $this->conn->query($idSql);

                if ($idResult->num_rows > 0) {
                    $lastId = $idResult->fetch_assoc()['AdminID'];
                    $numPart = intval(substr($lastId, 1));
                    $nextId = 'A' . str_pad($numPart + 1, 5, '0', STR_PAD_LEFT);
                } else {
                    $nextId = 'A00001';
                }

                $hashedPassword = encryptData('key', $adminPassword);
                $addSql = "INSERT INTO admin (AdminID, UserName, Email, Password) VALUES (?, ?, ?, ?)";
                $addStmt = $this->conn->prepare($addSql);
                $addStmt->bind_param('ssss', $nextId, $newAdminUsername, $adminEmail, $hashedPassword);
                $addStmt->execute();
                $result = ['status' => 'success', 'type' => 'adminadded'];
                return json_encode($result);
            } else {
                $result = ['status' => 'error', 'type' => 'userexists'];
                return json_encode($result);
            }
        } else {
            $result = ['status' => 'error', 'type' => 'match'];
            return json_encode($result);
        }
    }
}