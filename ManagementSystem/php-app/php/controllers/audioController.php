<?php

namespace controllers;

use models\audioModel;

require_once __DIR__ . '/../models/audioModel.php';
require_once __DIR__ . '/../databaseConnection.php';

class audioController
{
    private $audioModel;

    public function __construct($conn)
    {
        $this->audioModel = new audioModel($conn);
    }

    public function getNewAudioID(): string
    {
        $newAudioID = $this->audioModel->countAudio() + 1;
        return "A" . str_pad($newAudioID, 5, "0", STR_PAD_LEFT);
    }

    public function addAudio($newID, $tmp_name, $audioFileName, $audioTitle, $description)
    {
        if ($this->audioModel->addAudio($newID, $tmp_name, $audioFileName, $audioTitle, $description)) {
            echo "<script>location.href='audio.php?alert=addSuccess&id={$newID}';</script>";
        } else {
            echo "<script>alert('Error adding audio')</script>";
        }
    }

    public function editAudioNew($id, $title, $tmp_name, $editAudioFileName, $description)
    {
        if ($this->audioModel->editAudioNew($id, $title, $tmp_name, $editAudioFileName, $description)) {
            echo "<script>location.href='audio.php?alert=editSuccess&id={$id}';</script>";
        } else {
            echo "<script>alert('Error editing audio')</script>";
        }
    }

    public function renameAudio($id, $title, $description)
    {
        if ($this->audioModel->renameAudio($id, $title, $description)) {
            echo "<script>location.href='audio.php?alert=editSuccess&id={$id}';</script>";
        } else {
            echo "<script>alert('Failed to update audio!');</script>";
        }
    }

    public function delAudio($id)
    {
        if ($this->audioModel->delAudio($id)) {
            echo "<script>location.href='audio.php?alert=delSuccess&id={$id}';</script>";
        } else {
            echo "<script>alert('Failed to delete audio!');</script>";
        }
    }

    public function displayAudio()
    {
        $audio = $this->audioModel->getAllAudio();
        if (count($audio) > 0) {
            foreach ($audio as $row) {
                $duration = gmdate("i:s", $row['Duration']);
                $size = number_format($row['FileSize'] / (1024 * 1024), 2) . ' MB';
                $uploadDate = date('Y-m-d', strtotime($row['UploadDate']));
                $timestamp = time();
                echo "<tr class='align-middle'>";
                echo "<td class='text-center'>" . $row['AudioID'] . "</td>";
                echo "<td class='text-center'>" . $row['Title'] . "</td>";
                echo "<td class='text-center'>" . $duration . "</td>";
//                echo "<td class='text-center'>" . $uploadDate . "</td>";
                echo "<td class='text-center'>" . $size . "</td>";
                echo "<td class='text-center'>" . $row['Description'] . "</td>";
                echo "<td class='text-center'>
                                                        <div class='action-buttons'>
                                                            <button class='btn btn-info btn-sm playBtn' data-file='" . $row['FileName'] . "?t=" . $timestamp . "'>
                                                                Play<i class='material-icons'>play_arrow</i>
                                                            </button>
                                                            <button class='btn btn-warning btn-sm editBtn' data-bs-toggle='modal' data-bs-target='#EditAudioModal'>
                                                                Edit<i class='material-icons'>edit</i>
                                                            </button>
                                                            <button class='btn btn-danger btn-sm delBtn'>
                                                                Delete<i class='material-icons'>delete</i>
                                                            </button>
                                                        </div>
                                                      </td>";
                echo "</tr>";
            }
        }
    }

    public function addTTSAudio($audioContent, $audioTitle, $description)
    {
        $newID = $this->getNewAudioID();
        if ($this->audioModel->addTTSAudio($newID, $audioContent, $audioTitle, $description)) {
            return $newID;
        } else {
            return false;
        }
    }
}