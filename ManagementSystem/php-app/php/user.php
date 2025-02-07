<?php
    include 'databaseConnection.php';
?>

<?php 
    if (isset($_POST['editUserID'])) {
        $editUserID = $_POST['editUserID'];
        $editUserName = $_POST['editUserName'];
        $editUserEmail = $_POST['editUserEmail'];
        $editJoinDate = $_POST['editJoinDate'];

        $sql = "UPDATE user SET UserName='$editUserName', Email='$editUserEmail', JoinDate='$editJoinDate' WHERE UserID='$editUserID'";
        if (mysqli_query($conn, $sql)) {
            echo "<script>console.log('user updated successfully')</script>";
            echo "<script>location.href='user.php?alert=editSuccess&id={$editUserID}'</script>";
        }else{
            echo "<script>console.log('Error updating user: ".mysqli_error($conn)."')</script>";
        }
    }elseif (isset($_GET['del'])) {
        $delUserID = $_GET['del'];
        $sql = "UPDATE user SET status='deleted' WHERE UserID='$delUserID'";
        if (mysqli_query($conn, $sql)) {
            echo "<script>console.log('user deleted successfully')</script>";
            echo "<script>location.href='user.php?alert=delSuccess&id={$delUserID}'</script>";
        }else{
            echo "<script>console.log('Error deleting user: ".mysqli_error($conn)."')</script>";
        }
    }elseif (isset($_POST['addUserName'])) {
        $sql = "SELECT COUNT(UserID) AS total FROM user";
        $result = mysqli_query($conn, $sql);
        $row = mysqli_fetch_assoc($result);
        $newUserID = $row['total'] + 1;

        $newUserID = "U".str_pad($newUserID, 5, "0", STR_PAD_LEFT);

        $addUserName = $_POST['addUserName'];
        $addUserEmail = $_POST['addUserEmail'];
        $addUserPassword = $_POST['addUserPassword'];
        $addJoinDate = $_POST['addJoinDate'];

        $sql = "INSERT INTO user (UserID, UserName, Email, Password, JoinDate, Status) VALUES ('$newUserID', '$addUserName', '$addUserEmail', '$addUserPassword', '$addJoinDate', 'active')";
        if (mysqli_query($conn, $sql)) {
            echo "<script>console.log('user added successfully')</script>";
            echo "<script>location.href='user.php?alert=addSuccess&id={$newUserID}'</script>";
        }else{
            echo "<script>console.log('Error adding user: ".mysqli_error($conn)."')</script>";

        }  
    }else if (isset($_GET['alert'])){
        $alert = $_GET['alert'];
        $id = $_GET['id'];
        if ($alert == 'editSuccess') {
            echo "<div class='alert alert-success alert-dismissible fade show ms-1 me-1 text-center' role='alert' style='position: fixed; bottom: 0; left: 50%; transform: translateX(-50%); width: 80%; z-index: 100;'>";
            echo " User {$id} updated successfully!";
        } else if ($alert == 'delSuccess') {
            echo "<div class='alert alert-danger alert-dismissible fade show ms-1 me-1 text-center' role='alert' style='position: fixed; bottom: 0; left: 50%; transform: translateX(-50%); width: 80%; z-index: 100;'>";
            echo " User {$id} deleted successfully!";
        } else if ($alert == 'addSuccess') {
            echo "<div class='alert alert-success alert-dismissible fade show ms-1 me-1 text-center' role='alert' style='position: fixed; bottom: 0; left: 50%; transform: translateX(-50%); width: 80%; z-index: 100;'>";
            echo " User {$id} added successfully!";
        }
        echo "<button type='button' class='btn-close d-none' data-bs-dismiss='alert' aria-label='Close'></button></div>";
        echo "<script>
                setTimeout(function() {
                    document.querySelector('.alert').classList.remove('show');
                }, 1500);
            </script>";
    }
?>

<!DOCTYPE html>
<html id="html" lang="en" data-bs-theme="light">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>AR Geospatial Management System - User</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">
    <script src="../js/sortTable.js"></script>
    <script src="../js/user.js"></script>
    <link rel="stylesheet" href="../css/styles.css">
    <link rel="stylesheet" href="../css/shared-styles.css">
    <link rel="stylesheet" href="../css/user.css">
    <link rel="icon" type="image/x-icon" href="/favicon.ico">
    <script src="../js/tooltip.js"></script>

</head>

<body>
    <?php include 'components/navbar.php'; ?>

    <div class="main">
        <div class="container mt-4">
            <div class="row animated-fade">
                <div class="col-md-12">
                    <div class="card">
                        <div class="card-header d-flex justify-content-between align-items-center">
                            <h5 class="mb-0 ms-1">User Management</h5>
                            <div class="d-flex align-items-center gap-2">
                                <select class="form-select form-select-sm" id="userStatusFilter" style="width: 96px;">
                                    <?php 
                                        if (isset($_GET['status'])) {
                                            $status = $_GET['status'];
                                            if ($status == 'all') {
                                                echo "<option value='all' selected>All</option>
                                                    <option value='active'>Active</option>
                                                    <option value='deleted'>Deleted</option>";
                                            }elseif ($status == 'active') {
                                                echo "<option value='all'>All</option>
                                                    <option value='active' selected>Active</option>
                                                    <option value='deleted'>Deleted</option>";
                                            }elseif ($status == 'deleted') {
                                                echo "<option value='all'>All</option>
                                                    <option value='active'>Active</option>
                                                    <option value='deleted' selected>Deleted</option>";
                                            }
                                        }else{
                                            echo "<option value='all'>All</option>
                                                    <option value='active'>Active</option>
                                                    <option value='deleted'>Deleted</option>";
                                        };
                                    ?>
                                </select>
                                <button class="btn btn-primary btn-sm d-flex align-items-center" data-bs-toggle="modal" data-bs-target="#AddUserModal">
                                    <i class='material-icons me-1' style='font-size:inherit'>add</i>Add User
                                </button>
                                <button class="btn btn-info btn-sm d-flex align-items-center" onclick="location.href='user.php'">
                                    <i class='material-icons me-1' style='font-size:inherit'>refresh</i>Refresh
                                </button>
                            </div>
                        </div>
                        <div class="card-body">
                            <div class="table-responsive">
                                <table class="table" id="userTable">
                                    <thead>
                                    <tr>
                                        <th class="text-center" style="width: 10%" onclick="sortTable(0,`userTable`)">User ID <i
                                                class="material-icons sort-icon">arrow_upward</i></th>
                                        <th class="text-center" style="width: 20%" onclick="sortTable(1,`userTable`)">User Name <i
                                                class="material-icons sort-icon">arrow_upward</i></th>
                                        <th class="text-center" style="width: 20%" onclick="sortTable(2,`userTable`)">Email <i
                                                class="material-icons sort-icon">arrow_upward</i></th>
                                        <th class="text-center" style="width: 20%" onclick="sortTable(3,`userTable`)">Join Date <i
                                                class="material-icons sort-icon">arrow_upward</i></th>
                                        <th class="text-center" style="width: 10%" onclick="sortTable(4,`userTable`)">Status <i class="material-icons sort-icon">arrow_upward</i></th>
                                        <th class="text-center" style="width: 30%">Actions</th>
                                    </tr>
                                    </thead>
                                    <tbody id="userList">
                                    <?php 
                                        $sql = "SELECT * FROM user";
                                        if (isset($_GET['status'])){
                                            $status = $_GET['status'];
                                            if ($status != 'all') {
                                               $sql = $sql." WHERE Status='$status'";
                                            }
                                        }
                                        $result = mysqli_query($conn, $sql);
                                        if (mysqli_num_rows($result) > 0) {
                                            while($row = mysqli_fetch_assoc($result)) {
                                                echo "<tr>";
                                                echo "<td class='id align-middle text-center'>".$row['UserID']."</td>";
                                                echo "<td class='align-middle text-center name'>".$row['UserName']."</td>";
                                                echo "<td class='align-middle text-center email'>".$row['Email']."</td>";
                                                echo "<td class='align-middle text-center date'>".$row['JoinDate']."</td>";
                                                echo "<td class='align-middle text-center status'>".ucfirst($row['Status'])."</td>";
                                                echo "<td class='align-middle text-center'>";
                                                echo "<div class='action-buttons'>";
                                                echo "<button class='btn btn-warning btn-sm editBtn' data-bs-toggle='modal' data-bs-target='#EditUserModal'>Edit<i class='material-icons'>edit</i></button>";
                                                echo "<button class='btn btn-danger btn-sm delBtn'>Delete<i class='material-icons'>delete</i></button>";
                                                echo "</div>";
                                                echo "</td>";
                                                echo "</tr>";
                                            }
                                        }else {
                                            echo "<script>console.log('0 results')</script>";
                                        }
                                    ?>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Modals with updated styling -->
    <div class="modal fade" id="AddUserModal">
        <div class="modal-dialog modal-lg modal-dialog-centered">
            <div class="modal-content">
                <div class="modal-header">
                    <h4 class="modal-title">Add New User</h4>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <form id="addUserForm" method="post" action="user.php">
                        <div class="mb-3">
                            <label for="addUserName" class="form-label">User Name</label>
                            <input type="text" class="form-control" id="addUserName" name="addUserName"
                                   required>
                        </div>
                        <div class="mb-3">
                            <label for="addUserEmail" class="form-label">Email</label>
                            <input type="email" class="form-control" id="addUserEmail" name="addUserEmail"
                                   required>
                        </div>
                        <div class="mb-3">
                            <label for="addUserPassword" class="form-label">Password</label>
                            <input type="password" class="form-control" id="addUserPassword" name="addUserPassword" required>
                        </div>
                        <div class="mb-3">
                            <label for="addJoinDate" class="form-label">Join Date</label>
                            <input type="date" class="form-control" id="addJoinDate" name="addJoinDate" readonly
                                   value="" data-bs-toggle="tooltip" title="Read Only">
                            <script>
                                document.getElementById('addJoinDate').valueAsDate = new Date();
                            </script>
                        </div>
                        <div class="d-flex justify-content-end">
                            <button type="submit" class="btn btn-primary">Add User</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>

    <div class="modal fade" id="EditUserModal">
        <div class="modal-dialog modal-lg modal-dialog-centered">
            <div class="modal-content">
                <div class="modal-header">
                    <h4 class="modal-title">Edit User</h4>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <form id="editUserForm" method="post" action="user.php"> 
                        <div class="mb-3">
                            <label for="editUserID" class="form-label">User ID</label>
                            <input type="text" class="form-control" id="editUserID" readonly
                                style='background-color:#f0f0f0' data-bs-toggle="tooltip" title="Read Only" name="editUserID">
                        </div>
                        <div class="mb-3">
                            <label for="editUserName" class="form-label">User Name</label>
                            <input type="text" class="form-control" id="editUserName" name="editUserName"
                                   required>
                        </div>
                        <div class="mb-3">
                            <label for="editUserEmail" class="form-label">Email</label>
                            <input type="email" class="form-control" id="editUserEmail" name="editUserEmail"
                                   required>
                        </div>
                        <div class="mb-3">
                            <label for="editJoinDate" class="form-label">Join Date</label>
                            <input type="date" class="form-control" id="editJoinDate" name="editJoinDate"
                                   readonly data-bs-toggle="tooltip" title="Read Only">
                        </div>
                        <div class="d-flex justify-content-end">
                            <button type="submit" class="btn btn-primary">Save Changes</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>

    <?php include 'components/footer.php'; ?>


    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>