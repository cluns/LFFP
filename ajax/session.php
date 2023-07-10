<?php

if (!isset($_SESSION))
{    
    session_start();
}    

//$_SESSION['variable'] = "hello world";

$sessions = array();

//$sessions['variable'] = $_SESSION['variable'];
$sessions['UserName'] = $_SESSION['UserName'];
$sessions['UserRole'] = $_SESSION['UserRole'];

header('Content-Type: application/json');
echo json_encode($sessions);

?>

