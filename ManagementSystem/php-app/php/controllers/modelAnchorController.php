<?php

namespace controllers;

use models\modelAnchorModel;
use models\modelModel;
use models\audioModel;

require_once __DIR__ . '/../models/modelAnchorModel.php';
require_once __DIR__ . '/../models/modelModel.php';
require_once __DIR__ . '/../models/audioModel.php';
require_once __DIR__ . '/../databaseConnection.php';

class modelAnchorController
{
    private $modelAnchorModel;
    private $model;
    private $audio;

    public function __construct($conn)
    {
        $this->modelAnchorModel = new modelAnchorModel($conn);
        $this->model = new modelModel($conn);
        $this->audio = new audioModel($conn);
    }

    public function delModelAnchor($id)
    {
        if ($this->modelAnchorModel->delModelAnchor($id)) {
            echo "<script>window.location.href='modelAnchor.php?alert=delSuccess&id={$id}';</script>";
        } else {
            echo "<script>alert('Error deleting model anchor')</script>";
        }
    }

    public function displayAllModelAnchor()
    {
        foreach ($this->modelAnchorModel->getAllModelAnchor() as $row) {
            echo "<tr>";
            echo "<td class='id text-center'>{$row['ModelAnchorID']}</td>";
            $modelName = $this->model->getModelNameById($row['ModelID']);
            echo "<td class='text-center mId' data-modelId='{$row['ModelID']}'>{$modelName}</td>";
            $audioName = $this->audio->getAudioNameById($row['AudioID']);
            echo "<td class='text-center mId' data-audioId='{$row['AudioID']}'>{$audioName}</td>";
            // Add data attributes for latitude and longitude
            echo "<td class='latlong text-center' data-lat='{$row['Latitude']}' data-lng='{$row['Longitude']}' data-alt='{$row['Altitude']}'>";
            echo "{$row['Latitude']}, {$row['Longitude']}, {$row['Altitude']}</td>";
            echo "<td class='text-center'>";
            echo "<div class='action-buttons'>";
            echo "<button class='btn btn-primary btn-sm me-1 viewBtn'>View<i class='material-icons'>visibility</i></button>";
            echo "<button class='btn btn-warning btn-sm me-1 editBtn' onclick=\"location.href='editModelAnchor.php?id={$row['ModelAnchorID']}'\">Edit<i class='material-icons'>edit</i></button>";
            echo "<button class='btn btn-danger btn-sm delBtn'>Delete<i class='material-icons'>delete</i></button>";
            echo "</div>";
            echo "</td>";
            echo "</tr>";
        }
    }

    public function populatedModalModelSelect()
    {
        $result = $this->model->getAllModel();
        foreach ($result as $row) {
            echo "<option value='{$row['ModelID']}'>{$row['ModelID']} - {$row['ModelName']}</option>";
        }
    }

    public function populatedModalAudioSelect()
    {
        $result = $this->audio->getAllAudio();
        foreach ($result as $row) {
            echo "<option value='{$row['AudioID']}'>{$row['AudioID']} - {$row['Title']}</option>";
        }
    }

    public function getNewId()
    {
        $newId = $this->modelAnchorModel->countModelAnchor() + 1;
        return "MA" . str_pad($newId, 5, "0", STR_PAD_LEFT);
    }

    public function addModelAnchor($modelID, $latitude, $longitude, $altitude, $audioID)
    {
        $newId = $this->getNewId();
        if($this->modelAnchorModel->addModelAnchor($newId, $modelID, $latitude, $longitude, $altitude, $audioID)){
            echo "<script>window.location.href='modelAnchor.php?alert=addSuccess&id={$newId}';</script>";
        }else{
            echo "<script>alert('Error adding model anchor')</script>";
        }
    }

    public function displayAnchorOnMap()
    {
        return $this->modelAnchorModel->displayAnchorOnMap();
    }
}