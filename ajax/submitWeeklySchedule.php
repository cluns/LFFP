<?php
    $_POST = json_decode(file_get_contents('php://input'),true);
    $weekNumber = $_POST["weekNumber"];
    $numberGames = $_POST["numGames"];
    $gameNumber = 0;
    $team1Nm = "";
    $team2Nm = "";
    $dayInd = "";
    $updateType = "";

    $existing = false;
    $errMsg = "";
    $title = "";
    
    $arr = array();

    $mysqlStatment = "select DISTINCT Week_Num from LFFP_Weekly_Schedule" . 
        " where Week_Num = " . $weekNumber;

    include 'config.php';
    include 'opendb.php';
    // Collects data from database 
    $data = mysql_query($mysqlStatment)
        or die('Error retrieving data from the database. '. $mysqlStatment);

    while($info = mysql_fetch_array( $data )) 
    {			
        $existing = true;
    }

    for($i=1;$i<=$numberGames;$i++)
    {
        //weekNumber = String.valueOf(weekNumber);
        $gameNumber = $i;
        $team1Nm = $_POST["team1game"][$i];
        $team2Nm = $_POST["team2game"][$i];
        $dayInd = $_POST["day"][$i];

        if($existing)
        {//Do Update
            $mysqlStatment = "update LFFP_Weekly_Schedule" . 
                    " set Team1 = '" . $team1Nm . "', Team2 = '" . $team2Nm . "'," .
                    " Day_Ind = '" . $dayInd . "' where Week_Num = " . $weekNumber . 
                    " and Game_Num = " . $gameNumber;

            $data = mysql_query($mysqlStatment)
                            or die('Error updating data in the database. '. $mysqlStatment);  

            $updateType = "TABLE UPDATE Successfull.";
            array_push($arr, $updateType);
        }
        else
        {//Do Insert
            $mysqlStatment =
                    "insert into LFFP_Weekly_Schedule" . 
                    " values (" .
                    $weekNumber   . "," .
                    $gameNumber . ",'" .
                    $team1Nm . "','" .
                    $team2Nm . "','" .
                    $dayInd . "')";
            $data = mysql_query($mysqlStatment)
                                    or die('Error inserting data into the database. '. $mysqlStatment);  

            if( mysql_affected_rows() < 1)
            {
                $errMsg = "There was an error while INSERTING your picks.  Please contact the " .
            "Commissioner.";
            }                        
            else
            {
                $updateType = "TABLE INSERT Successfull.";
                array_push($arr, $updateType);
            }       
        }	      		
    }

    //close the db
    include 'closedb.php';	
      	
    echo $json_response = json_encode($arr);
?>