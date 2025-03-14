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
}