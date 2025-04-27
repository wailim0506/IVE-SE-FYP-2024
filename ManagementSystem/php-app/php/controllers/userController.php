<?php

namespace controllers;

use models\userModel;

require_once __DIR__ . '/../models/userModel.php';
require_once __DIR__ . '/../databaseConnection.php';


class userController
{
    private $userModel;

    public function __construct($conn)
    {
        $this->userModel = new userModel($conn);
    }

    public function editUser($editUserName, $editUserEmail, $editJoinDate, $editUserID)
    {
        if ($this->userModel->editUser($editUserName, $editUserEmail, $editJoinDate, $editUserID)) {
            echo "<script>console.log('user updated successfully')</script>";
            echo "<script>location.href='user.php?alert=editSuccess&id={$editUserID}'</script>";
        } else {
            echo "<script>alert('Error updating user')</script>";
        }
    }

    public function delUser($delUserID)
    {
        if ($this->userModel->delUser($delUserID)) {
            echo "<script>console.log('user deleted successfully')</script>";
            echo "<script>location.href='user.php?alert=delSuccess&id={$delUserID}'</script>";
        } else {
            echo "<script>alert('Error deleting user')</script>";
        }
    }

    public function addUser($newUserID, $addUserName, $addUserEmail, $addUserPassword, $addJoinDate, $status)
    {
        if ($this->userModel->addUser($newUserID, $addUserName, $addUserEmail, $addUserPassword, $addJoinDate, $status)) {
            echo "<script>console.log('user added successfully')</script>";
            echo "<script>location.href='user.php?alert=addSuccess&id={$newUserID}'</script>";
        } else {
            echo "<script>alert('Error adding user')</script>";
        }
    }

    public function getNewUserID(): string
    {
        $newUserID = $this->userModel->countUser() + 1;
        return "U" . str_pad($newUserID, 5, "0", STR_PAD_LEFT);
    }

    public function getUser($status)
    {
        $users = $this->userModel->getUser($status);
        foreach ($users as $row) {
            echo "<tr>";
            echo "<td class='id align-middle text-center'>" . $row['UserID'] . "</td>";
            echo "<td class='align-middle text-center name'>" . $row['UserName'] . "</td>";
            echo "<td class='align-middle text-center email'>" . $row['Email'] . "</td>";
            echo "<td class='align-middle text-center date'>" . $row['JoinDate'] . "</td>";
            echo "<td class='align-middle text-center status'>" . ucfirst($row['Status']) . "</td>";
            echo "<td class='align-middle text-center'>";
            echo "<div class='action-buttons'>";
            echo "<button class='btn btn-warning btn-sm editBtn' data-bs-toggle='modal' data-bs-target='#EditUserModal'>Edit<i class='material-icons'>edit</i></button>";
            echo "<button class='btn btn-danger btn-sm delBtn'>Delete<i class='material-icons'>delete</i></button>";
            echo "</div>";
            echo "</td>";
            echo "</tr>";
        }
    }

    public function updatePassword($username, $currentPassword, $newPassword, $confirmPassword)
    {
        $result = json_decode($this->userModel->updatePassword($username, $currentPassword, $newPassword, $confirmPassword));
        if ($result->status == 'success') {
            echo "<script>location.href='accountSetting.php?alert=success'</script>";
        } else {
            echo "<script>location.href='accountSetting.php?alert=error&type={$result->type}'</script>";
        }
    }

    public function addAdmin($newAdminUsername, $adminEmail, $adminPassword, $confirmAdminPassword)
    {
        $result = json_decode($this->userModel->addAdmin($newAdminUsername, $adminEmail, $adminPassword, $confirmAdminPassword));
        if ($result->status == 'success') {
            echo "<script>location.href='accountSetting.php?alert=success&type=adminadded'</script>";
        } else {
            echo "<script>location.href='accountSetting.php?alert=error&type={$result->type}'</script>";
        }
    }
}