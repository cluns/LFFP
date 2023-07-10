<?php
    $weekNumber = $_GET["WeekNumber"];
    $loggedIn = $_GET["loggedIn"];
    $userName = $_GET["userName"];
    
    include 'config.php';
    include 'opendb.php';
        
    $arr = array();
    
    //create pickSummary array if usre is logged in.
    if($loggedIn)
    {
        //check if picks are submitted
        $mysqlStatment = "SELECT * FROM Weekly_Picks where week_num = " .
                                       $weekNumber . " and name = '" . $userName ."'";
            
        $result = mysql_query($mysqlStatment)
                or die('Error retrieving data from the database.  '. $mysqlStatment);
        
        if(mysql_num_rows($result) > 0)
        {       
            $picksArray = array();
            $mysqlStatment = "SELECT Name, game_num, Pick, Points FROM Weekly_Picks where week_num = " .
                $weekNumber . " order by Name, game_num";
            
            $data = mysql_query($mysqlStatment)
                or die('Error retrieving data from the database. '. $mysqlStatment);

            $playerName = "";
            $pickPoints = "";
            $playerNameSave = "";
            $i = 1;
            $pickEntry = array();
            
            while($info = mysql_fetch_array( $data )) 
            {                               
                if ($i == 1)  //First Row..
                {
                    $playerName = $info["Name"];
//                    if($playerName == "Valori")
//                    {
//                       $playerName = "Glantz-Culver"; 
//                    }
                    $playerNameSave = $playerName;

                    array_push($pickEntry,$playerName);
                    array_push($pickEntry,$info["Pick"].' '.$info["Points"]);
                    $i++;
                }
                else
                {					
                    $playerName = $info["Name"];
//                    if($playerName == "Valori")
//                    {
//                       $playerName = "Glantz-Culver"; 
//                    }
                    if($playerName != $playerNameSave)  //New Name, start new row...
                    {
                        $playerNameSave = $playerName;
                        array_push($picksArray,$pickEntry);
                        $pickEntry = array();
                        array_push($pickEntry,$playerName);
                        array_push($pickEntry,$info["Pick"].' '.$info["Points"]);
                    }
                    else
                    {
                        array_push($pickEntry,$info["Pick"].' '.$info["Points"]);
                    }
                }
            }
            array_push($picksArray,$pickEntry);
            
            array_push($arr, $picksArray);

            $mysqlStatment = "SELECT game_num, winner FROM LFFP_Weekly_Winner_Temp where week_num = " .
                $weekNumber . " order by game_num";
            
            $data1 = mysql_query($mysqlStatment)
                or die('Error retrieving data from the database. '. $mysqlStatment);
            
            $Winners = array();
            
            while($info1 = mysql_fetch_array( $data1 )) 
            {                               
                array_push($Winners, $info1["winner"]);
            }
            
            array_push($arr, $Winners);
            
            $mysqlStatment = "select a.pick from (SELECT pick, count(pick) as 'count' FROM Weekly_Picks WHERE week_num = " .
                    $weekNumber . " group by pick) a where a.count = 1";
            
            $data2 = mysql_query($mysqlStatment)
                or die('Error retrieving data from the database. '. $mysqlStatment);
            
            $redPicks = array();
            
            while($info1 = mysql_fetch_array( $data2 )) 
            {                               
                array_push($redPicks, $info1["pick"]);
            }
            
            array_push($arr, $redPicks);            
        }
    }

    include 'closedb.php';

    echo $json_response = json_encode($arr);
        
?>

