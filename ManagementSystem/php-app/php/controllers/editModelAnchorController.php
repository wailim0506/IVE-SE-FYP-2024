<?php

namespace controllers;
use models\modelAnchorModel;
use models\audioModel;
use models\modelModel;

require_once __DIR__ . '/../models/modelAnchorModel.php';
require_once __DIR__ . '/../models/audioModel.php';
require_once __DIR__ . '/../models/modelModel.php';
require_once __DIR__ . '/../databaseConnection.php';
class editModelAnchorController
{
    private $modelAnchorModel;
    private $modelModel;
    private $audioModel;

    public function __construct($conn)
    {
        $this->modelAnchorModel = new modelAnchorModel($conn);
        $this->modelModel = new modelModel($conn);
        $this->audioModel = new audioModel($conn);
    }

    public function getAnchorByID($id)
    {
        return $this->modelAnchorModel->getAnchorByID($id);
    }

    public function editModelAnchor($id,$modelID,$latitude,$longitude,$altitude,$audioID)
    {
        if ($this->modelAnchorModel->editModelAnchor($id,$modelID,$latitude,$longitude,$altitude,$audioID)) {
            echo "<script>window.location.href='modelAnchor.php?alert=editSuccess&id={$id}';</script>";
        } else {
            echo "<script>alert('Error updating model anchor')</script>";
        }
    }

    public function populateModelMenu($id)
    {
        foreach ($this->modelModel->getAllModel() as $modelRow) {
            $selected = $modelRow['ModelID'] == $id ? 'selected' : '';
            echo "<option value='{$modelRow['ModelID']}' {$selected}>{$modelRow['ModelID']} - {$modelRow['ModelName']}</option>";
        }
    }

    public function populateAudioMenu($id)
    {
        foreach($this->audioModel->getAllAudio() as $audioRow){
            $selected = $audioRow['AudioID'] == $id ? 'selected' : '';
            echo "<option value='{$audioRow['AudioID']}' {$selected}>{$audioRow['AudioID']} - {$audioRow['Title']}</option>";
        }
    }
}