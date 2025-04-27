<?php

namespace controllers;

use models\hotSpotModel;

require_once __DIR__ . '/../models/hotSpotModel.php';
require_once __DIR__ . '/../databaseConnection.php';

class viewHotSpotController
{
    private $hotSpotModel;

    public function __construct($conn)
    {
        $this->hotSpotModel = new hotSpotModel($conn);
    }

    public function updateDesc($id, $desc)
    {
        if ($this->hotSpotModel->updateDesc($id, $desc)) {
            echo "<script>location.href='viewHotSpot.php?id={$id}&alert=desc';</script>";
        } else {
            echo "<script>alert('Error updating description')</script>";
        }
    }

    public function setCover($id, $cover)
    {
        if ($this->hotSpotModel->setCoverImage($id, $cover)) {
            echo "<script>location.href='viewHotSpot.php?id=$id';</script>";
        } else {
            echo "<script>alert('Error setting cover image')</script>";
        }
    }

    public function getOneHotSpot($id)
    {
        return $this->hotSpotModel->getOneHotSpot($id);
    }

    public function renameHotSpot($id, $name)
    {
        if ($this->hotSpotModel->updateName($id, $name)) {
            echo "<script>location.href='viewHotSpot.php?id={$id}&alert=name';</script>";
        } else {
            echo "<script>alert('Error updating name')</script>";
        }
    }

    public function editHotSpotScope ($id, $scope)
    {
        if ($this->hotSpotModel->updateScope($id, $scope)) {
            echo "<script>location.href='viewHotSpot.php?id={$id}&alert=scope';</script>";
        } else {
            echo "<script>alert('Error updating scope')</script>";
        }
    }


    public function updateCoordinate($id, $latitude, $longitude)
    {
        $latitude = (string)$latitude;
        $longitude = (string)$longitude;
        if ($this->hotSpotModel->updateCoor($id, $latitude, $longitude)) {
            echo "<script>location.href='viewHotSpot.php?id={$id}&alert=coor';</script>";
        } else {
            echo "<script>alert('Error updating coordinate')</script>";
        }
    }
}