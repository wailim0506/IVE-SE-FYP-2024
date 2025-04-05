<?php

namespace models;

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

    public function addModel($newID, $name, $model_tmp_name, $modelName, $preview_tmp_name, $previewName, $description,$model_glb_tem_name,$modelGLBName): bool
    {
        $uploads_dir = '../uploads/Model/Model/forIOS';
        //$tmp_name = $_FILES['addModel']['tmp_name'][0];
        $file_extension = pathinfo($modelName, PATHINFO_EXTENSION);
        $file_name = $newID . "_" . $name . "." . $file_extension;
        $target_path = "$uploads_dir/$file_name";
        if (move_uploaded_file($model_tmp_name, $target_path)) {
            echo "<script>console.log('File uploaded successfully!');</script>";
        } else {
            echo "<script>console.log('Failed to upload file!');</script>";
        }

        $uploads_dir = '../uploads/Model/Model';
        $file_extension = pathinfo($modelGLBName, PATHINFO_EXTENSION);
        $file_name_glb = $newID . "_" . $name . "." . $file_extension;
        $target_path = "$uploads_dir/$file_name_glb";
        if (move_uploaded_file($model_glb_tem_name, $target_path)) {
            echo "<script>console.log('File uploaded successfully!');</script>";
        } else {
            echo "<script>console.log('Failed to upload file!');</script>";
        }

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
            mysqli_stmt_bind_param($stmt, 'ssssss', $newID, $name, $file_name_glb,$file_name, $preview_name, $description);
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
        $sql = "SELECT ModelFileName,ModelFileNameForIos,PreviewImgName FROM model WHERE ModelID = ?";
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

    public function getModelFileNameById_USDZ($id)
    {
        $sql = "SELECT ModelFileNameForIos FROM model WHERE ModelID = ?";
        $stmt = mysqli_prepare($this->conn, $sql);
        if ($stmt) {
            mysqli_stmt_bind_param($stmt, 's', $id);
            if (mysqli_stmt_execute($stmt)) {
                $result = mysqli_stmt_get_result($stmt);
                $row = mysqli_fetch_assoc($result);
                return $row['ModelFileNameForIos'];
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

    public function updateModel($name, $file_name, $preview_name, $id, $description,$file_name_glb)
    {
        $sql = "UPDATE model SET ModelName = ?, ModelFileName = ?, ModelFileNameForIos = ?, PreviewImgName = ?, Description = ? WHERE ModelID = ?";
        $stmt = mysqli_prepare($this->conn, $sql);
        if ($stmt) {
            mysqli_stmt_bind_param($stmt, 'ssssss', $name, $file_name_glb,$file_name, $preview_name, $description, $id);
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

    public function getModelFileNameById_GLB($id)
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
}