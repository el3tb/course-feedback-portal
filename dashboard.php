<?php

session_start();

if (!isset($_SESSION["user_id"])) {
    header("Location: auth/login.php");
    exit;
}

if (
    !isset($_SESSION["department_id"]) ||
    $_SESSION["department_id"] === null
) {
    header("Location: auth/login.php");
    exit;
}

header("Location: courses.php");
exit;

?>
