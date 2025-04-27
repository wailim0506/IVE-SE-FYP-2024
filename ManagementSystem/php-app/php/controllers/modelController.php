<?php

namespace controllers;

use models\modelModel;

require_once __DIR__ . '/../models/modelModel.php';
require_once __DIR__ . '/../databaseConnection.php';

class modelController
{
    private $modelModel;

    public function __construct($conn)
    {
        $this->modelModel = new modelModel($conn);
    }

    public function getAllModel()
    {
        $models = $this->modelModel->getAllModel();
        if (count($models) > 0) {
            foreach ($models as $row) {
                echo "<tr>";
                echo "<td class='id align-middle text-center'>" . $row['ModelID'] . "</td>";
                echo "<td class='align-middle text-center name'>" . $row['ModelName'] . "</td>";
                echo "<td class='preview text-center'><img style='height: 90px' src='../uploads/Model/Preview/" . $row['PreviewImgName'] . "'></td>";
                echo "<td class='align-middle text-center description'>" . $row['description'] . "</td>";
                echo "<td class='align-middle text-center'>";
                echo "<div class='action-buttons'>";
                echo "<button class='btn btn-warning btn-sm editBtn' data-bs-toggle='modal' data-bs-target='#EditModal'>Edit<i class='material-icons'>edit</i></button>";
                echo "<button class='btn btn-danger btn-sm delBtn'>Delete<i class='material-icons'>delete</i></button>";
                echo "</div>";
                echo "</td>";
                echo "</tr>";
            }
        } else {
            echo "<tr><td colspan='4' class='text-center'>No models found</td></tr>";
        }
    }

    public function delModel($id)
    {
        if ($this->modelModel->delModel($id)) {
            echo "<script>location.href='model.php?alert=delSuccess&id={$id}';</script>";
        } else {
            echo "<script>alert('Error deleting model')</script>";
        }
    }

    public function getNewID(): string
    {
        $newID = $this->modelModel->countModel() + 1;
        return "M" . str_pad($newID, 5, "0", STR_PAD_LEFT);
    }

    public function addModel($name, $model_tmp_name, $modelName, $preview_tmp_name, $previewName, $description,$model_glb_tem_name,$modelGLBName)
    {
        $newID = $this->getNewID();
        if ($this->modelModel->addModel($newID, $name, $model_tmp_name, $modelName, $preview_tmp_name, $previewName, $description,$model_glb_tem_name,$modelGLBName)) {
            echo "<script>console.log('Model added successfully!');</script>";
            echo "<script>location.href='model.php?alert=addSuccess&id={$newID}';</script>";
        } else {
            echo "<script>alert('Error adding model')</script>";
        }
    }

    public function getModelFileNameById($id)
    {
        return $this->modelModel->getModelFileNameById_USDZ($id);
    }

    public function getPreviewImgNameById($id)
    {
        return $this->modelModel->getPreviewImgNameById($id);
    }

    public function updateModel($name, $file_name, $preview_name, $id, $description,$file_name_glb)
    {
        if ($this->modelModel->updateModel($name, $file_name, $preview_name, $id, $description, $file_name_glb)) {
            echo "<script>location.href='model.php?alert=editSuccess&id={$id}';</script>";
        } else {
            echo "<script>alert('Error updating model')</script>";
        }
    }

    public function getModelFileNameById_GLB($id)
    {
        return $this->modelModel->getModelFileNameById_GLB($id);
    }
}