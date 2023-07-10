<?php

    $_POST = json_decode(file_get_contents('php://input'),true);
    $weekNumber = $_POST["weekNumber"];
    $name = $_POST["userName"]; 

    $arr = array();      	
    
//    $strDateNow = "";

    //entry.checkForExisting(weekNumber,name);
    //boolean existing = entry.getExistingInd();

    $existing = false;
    $mysqlStatment = "";
    $errMsg = "";

    $mysqlStatment = "select name from Weekly_Picks" . 
        " where week_Num = " . $weekNumber  . " AND Name = '" . $name . "'";

    include 'config.php';
    include 'opendb.php';
    // Collects data from database 
    $data = mysql_query($mysqlStatment)
                    or die('Error retrieving data from the database. '. $mysqlStatment);                 

    while($info = mysql_fetch_array( $data )) 
    {
            $existing = true;
    }

    if($existing) //Picks already have been submitted
    {
            $errMsg = "Picks have already been submitted for " . $name . " this week. Please contact the ".
            "Commissioner if you wish to make a change.";
            array_push($arr, $errMsg);
    }
    
    include 'closedb.php';
    
    echo $json_response = json_encode($arr);

?>