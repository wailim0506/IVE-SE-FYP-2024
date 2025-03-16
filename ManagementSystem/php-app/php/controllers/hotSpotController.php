<?php

namespace controllers;

use models\hotSpotModel;

require_once __DIR__ . '/../models/hotSpotModel.php';
require_once __DIR__ . '/../databaseConnection.php';

class hotSpotController
{
    private $hotSpotModel;

    public function __construct($conn)
    {
        $this->hotSpotModel = new hotSpotModel($conn);
    }

    public function delHotSpot($id)
    {
        if ($this->hotSpotModel->delHotSpot($id)) {
            echo "<script>console.log('Tourist place deleted successfully!');</script>";
            echo "<script>location.href='hotSpot.php?alert=delSuccess&id={$id}';</script>";
        } else {
            echo "<script>alert('Error deleting hotspot')</script>";
        }
    }

    public function editHotSpot($id, $name)
    {
        if ($this->hotSpotModel->editHotSpot($id, $name)) {
            echo "<script>console.log('Tourist place updated successfully!');</script>";
            echo "<script>location.href='hotSpot.php?alert=editSuccess&id={$id}';</script>";
        } else {
            echo "<script>alert('Error updating hotspot')</script>";
        }
    }

    public function getNewID(): string
    {
        $newID = $this->hotSpotModel->countHotSpot() + 1;
        return "H" . str_pad($newID, 5, "0", STR_PAD_LEFT);
    }

    public function addHotSpot($imageName, $tmp_name, $addImageName, $name, $description, $latitude, $longitude)
    {
        $newID = $this->getNewID();
        if ($this->hotSpotModel->addHotSpot($newID, $imageName, $tmp_name, $addImageName, $name, $description, $latitude, $longitude)) {
            echo "<script>console.log('Hot Spot added successfully!');</script>";
            echo "<script>location.href='hotSpot.php?alert=addSuccess&id={$newID}';</script>";
        } else {
            echo "<script>alert('Error adding hotspot')</script>";
        }
    }

    public function populateSelectMenu($selected, $id)
    {
        $hotSpots = $this->hotSpotModel->getAllHotSpot();
        $resultCheck = count($hotSpots);
        echo "<script>console.log($resultCheck);</script>";
        $result = $hotSpots;

        if ($selected) {
            if ($id == 'all') {
                echo "<option value='all' selected>All</option>";
                for ($i = 0; $i < $resultCheck; $i++) {
                    $row = $result[$i];
                    echo "<option value='" . $row['HotSpotID'] . "'>" . $row['HotSpotID'] . "</option>";
                }
            } else {
                echo "<option value='all'>All</option>";
                for ($i = 0; $i < $resultCheck; $i++) {
                    $row = $result[$i];
                    if ($id == $row['HotSpotID']) {
                        echo "<option value='" . $row['HotSpotID'] . "' selected>" . $row['HotSpotID'] . "</option>";
                    } else {
                        echo "<option value='" . $row['HotSpotID'] . "'>" . $row['HotSpotID'] . "</option>";
                    }
                }
            }
        } else {
            echo "<option value='all' selected>All</option>";
            for ($i = 0; $i < $resultCheck; $i++) {
                $row = $result[$i];
                echo "<option value='" . $row['HotSpotID'] . "'>" . $row['HotSpotID'] . "</option>";
            }
        }
    }

    public function displayHotSpot($id)
    {
        $hotSpots = $this->hotSpotModel->getHotSpot($id);
        $resultCheck = count($hotSpots);
        echo "<script>console.log($resultCheck);</script>";
        $result = $hotSpots;

        if ($resultCheck > 0) {
            foreach ($result as $row) {
                echo "<tr class='align-middle'>";
                echo "<td class='id text-center'>" . $row['HotSpotID'] . "</td>";
                echo "<td class='name text-center'>" . $row['Name'] . "</td>";
                // echo "<td class='location text-center'>" . $row['Location'] . "</td>";
                echo "<td class='text-center'><img src='../uploads/HotSpot/" . $row['CoverImage'] . "' alt='" . $row['Name'] . "' style='width: 250px; height: auto;' class='rounded'></td>";
                echo "<td class='text-center'>";
                echo "<div class='action-buttons'>";
                echo "<a href='viewHotSpot.php?id=" . $row['HotSpotID'] . "' class='btn btn-info btn-sm'>View<i class='material-icons'>visibility</i></a>";
                //echo "<button class='btn btn-warning btn-sm editBtn' data-bs-toggle='modal' data-bs-target='#EditModal'>Edit<i class='material-icons'>edit</i></button>";
                echo "<button class='btn btn-danger btn-sm delBtn'>Delete<i class='material-icons'>delete</i></button>";
                echo "</div>";
                echo "</td>";
                echo "</tr>";
            }
        } else {
            echo "<tr><td colspan='5' class='text-center'>No data found</td></tr>";
        }
    }

    public function getAllHotSpotLatLng()
    {
        $hotSpots = $this->hotSpotModel->getAllHotSpotLatLng();
        $resultCheck = count($hotSpots);
        echo "<script>console.log($resultCheck);</script>";
        $result = $hotSpots;

        if ($resultCheck > 0) {
            return json_encode($result);
        } else {
            return "No data found";
        }
    }
}