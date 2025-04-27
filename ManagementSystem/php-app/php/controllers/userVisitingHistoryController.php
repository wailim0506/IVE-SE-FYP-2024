<?php

namespace controllers;

use models\userVisitingHistoryModel;

require_once __DIR__ . '/../models/userVisitingHistoryModel.php';
require_once __DIR__ . '/../databaseConnection.php';

class userVisitingHistoryController
{
    private $userVisitingHistoryModel;

    public function __construct($conn)
    {
        $this->userVisitingHistoryModel = new userVisitingHistoryModel($conn);
    }

    public function getTotalVisit()
    {
        return $this->userVisitingHistoryModel->getTotalVisit();
    }

    public function getUniqueUserNumber()
    {
        return $this->userVisitingHistoryModel->getUniqueUserNumber();
    }

    public function getUniqueLocationNumber()
    {
        return $this->userVisitingHistoryModel->getUniqueLocationNumber();
    }

    public function getMostVisitedLocation()
    {
        return $this->userVisitingHistoryModel->getMostVisitedLocation();
    }

    public function getVisitByLast30Day(): array
    {
        return $this->userVisitingHistoryModel->getVisitByLast30Day();
    }

    public function getVisitByTime(): array
    {
        return $this->userVisitingHistoryModel->getVisitByTime();
    }

    public function getModelLocationForSelectMenu(): array
    {
        return $this->userVisitingHistoryModel->getModelLocationForSelectMenu();
    }

    public function getVisitHistory(): array
    {
        return $this->userVisitingHistoryModel->getVisitHistory();
    }
}