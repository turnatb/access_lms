<?php
session_start();

// Check if user is logged in
if (!isset($_SESSION['userID'])) {
    header("Location: index.php");
    exit();
}

// Destroy all session data
session_unset();
session_destroy();

// Redirect to home page
header("Location: index.php");
exit();
?>
