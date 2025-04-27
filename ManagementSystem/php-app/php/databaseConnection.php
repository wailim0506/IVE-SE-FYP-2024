<?php
$host = 'db';
$port = 3306;
$username = 'root';
$password = 'fyp2024';
$database = 'fyp2024';

$conn = mysqli_connect($host, $username, $password, $database, $port);

if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}
?>