<?php
//    if (!isset($_SESSION))
//    {    
//        session_start();
//    }
    
    $_POST = json_decode(file_get_contents('php://input'),true);
    //$inPassword = strtoupper($_GET["password"]);
    $inPassword = strtoupper($_POST["password"]);
    //console.log("password == :  " + $inPassword);
    
    $mysqlStatment = "Select Role from LFFP_Users where name = '". $_POST["userName"] .
		"' and password = '" . $inPassword . "'";
    include 'config.php';
    include 'opendb.php';
    // Collects data from database 
    $data = mysql_query($mysqlStatment)
                    or die('Error retrieving data from the database.');

    $loginInfo = array();
//    array_push($loginInfo, $inPassword);
//    array_push($loginInfo, $_POST["userName"]);
//    array_push($loginInfo, $mysqlStatment);
    
    // loop through results and put into the $info array 
    while($info = mysql_fetch_array( $data )) 
    {
        //$loginInfo[] = $info;    
        array_push($loginInfo,$info["Role"]);
//        $_SESSION['UserName']= $_POST["userName"];
//        $_SESSION['UserRole']= $info["Role"];
    }
    
    include 'closedb.php';

    echo $json_response = json_encode($loginInfo);
        
?>

