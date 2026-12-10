<?php

$host = "127.0.0.1";
$username = "cfp_app";
$password = "Portal_Test_2026!";
$database = "course_feedback_db";
$port = 3307;

mysqli_report(MYSQLI_REPORT_ERROR | MYSQLI_REPORT_STRICT);

$conn = new mysqli(
    $host,
    $username,
    $password,
    $database,
    $port
);

$conn->set_charset("utf8mb4");
