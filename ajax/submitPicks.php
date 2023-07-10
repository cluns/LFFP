<?php
    class PickInfo{

       var $pick;
       var $points;
       var $weekNumber;
       var $playerName;
       var $timeStamp;

       function PickInfo($pick, $points,$weekNumber,$playerName,$timeStamp) 
       {
           $this->pick = $pick;
           $this->points = $points;
           $this->weekNumber = $weekNumber;
           $this->playerName = $playerName;
           $this->timeStamp = $timeStamp;
       }   
    }    

    $_POST = json_decode(file_get_contents('php://input'),true);
    $weekNumber = $_POST["weekNumber"];
    $name = $_POST["userName"];
    $numberGames = $_POST["totalGames"];

    $strDateNow = "";

    $mysqlStatment = "";
    $errMsg = "";
    $title = "";
    $err = false;

    include 'config.php';
    include 'opendb.php';

    $ptsName = "";
    $points = 0;
    $strPoints = "";

    $picks = array();
    $arr = array();
    
    $timezone_identifier = 'America/New_York'; 
    date_default_timezone_set($timezone_identifier); 
    $strDateNow = date('l F d, Y h:i A T');


    for ($i=1; $i<=$numberGames;$i++)
    {
        $pick = $_POST["game"][$i];
        $points  = $_POST["points"][$i];            

        $mysqlStatment = "Insert into Weekly_Picks" . 
            " values (" . $weekNumber . ",'" . $name . "'," .
                $i . ",'" . $pick . "'," . $points . ",'" . $strDateNow . "')";
        $data = mysql_query($mysqlStatment)
            or die('Error retrieving data from the database. '. $mysqlStatment);  

        if( mysql_affected_rows() < 1)
        {
            $err = true;
            $i = $numberGames + 1;
            $errMsg = "There was an error while submitting your picks.  Please contact the "+
        "Commissioner.";
        }                        
        else
        {
            //$pickInfo = new PickInfo($pick,$points,$weekNumber,$name,$strDateNow);
            $pickInfo = $pick . "#" . $points ."#" . $weekNumber . "#" . $name;
    
            array_push($picks,$pickInfo);
        }
    }
    
    if(!$err)
    {
        array_push($arr,$picks);
        array_push($arr,$strDateNow);
    }
    

    include 'closedb.php';	

    echo $json_response = json_encode($arr);
?>
