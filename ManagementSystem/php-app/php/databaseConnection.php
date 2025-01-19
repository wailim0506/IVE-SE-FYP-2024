<?php
$host = 'db';        // Service name in Docker Compose
$port = 3306;        // Default MySQL port
$username = 'root';  // MySQL root username
$password = 'fyp2024'; // MySQL root password
$database = 'fyp2024'; // Database name

// Create connection
$conn = mysqli_connect($host, $username, $password, $database, $port);

// Check connection
if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}
?>