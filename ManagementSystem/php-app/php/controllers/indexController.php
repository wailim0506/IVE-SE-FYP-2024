<?php

namespace controllers;

use models\adminModel;

require_once __DIR__ . '/../models/adminModel.php';
require_once __DIR__ . '/../databaseConnection.php';
require_once __DIR__ . '/../Tool/aes_gcm_utils.php';

class indexController
{
    private $adminModel;

    public function __construct($conn)
    {
        $this->adminModel = new adminModel($conn);
    }

    public function verifyLoginPassword($uname, $pw)
    {
        $row = $this->adminModel->getPassword($uname);
        if ($row) {
            $encrypted_pw = $row['Password'];
            $decrypted_pw = decryptData('key', $encrypted_pw);
            if ($decrypted_pw === $pw) {
                //header("Location: ./php/home.php");
                return json_encode(array('status' => 'success'));
            } else {
                //header("Location: index.php?alert=error&type=pw");
                return json_encode(array('status' => 'error', 'type' => 'pw'));
            }
        } else {
            //header("Location: index.php?alert=error&type=user");
            return json_encode(array('status' => 'error', 'type' => 'user'));
        }
    }
}