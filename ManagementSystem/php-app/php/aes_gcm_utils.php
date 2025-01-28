<?php
    function deriveKey($password, $salt, $iterations = 100000) {
        return hash_pbkdf2("sha256", $password, $salt, $iterations, 32, true);
    }

    function encryptData($password, $data) {
        $salt = random_bytes(16);
        $iv = random_bytes(12);

        $key = deriveKey($password, $salt);

        $ciphertext = openssl_encrypt($data, 'aes-256-gcm', $key, OPENSSL_RAW_DATA, $iv, $tag);

        $combined = $salt . $iv . $ciphertext . $tag;

        return base64_encode($combined);
    }

    function decryptData($password, $encryptedData) {
        $combined = base64_decode($encryptedData);

        $salt = substr($combined, 0, 16);
        $iv = substr($combined, 16, 12);
        $ciphertext = substr($combined, 28, -16);
        $tag = substr($combined, -16);

        $key = deriveKey($password, $salt);

        return openssl_decrypt($ciphertext, 'aes-256-gcm', $key, OPENSSL_RAW_DATA, $iv, $tag);
    }
?>