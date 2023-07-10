<?php

    class SheetGameInfo{

       var $gameNum;
       var $team1FullName;
       var $team1AbbrName;
       var $team2FullName;
       var $team2AbbrName;
       var $dayInd;

       function SheetGameInfo($gameNum, $team1FullName, $team1AbbrName, $team2FullName,$team2AbbrName,$dayInd) 
       {
           $this->gameNum = $gameNum;
           $this->team1FullName = $team1FullName;
           $this->team1AbbrName = $team1AbbrName;
           $this->team2FullName = $team2FullName;
           $this->team2AbbrName = $team2AbbrName;
           $this->dayInd = $dayInd;
       }   
    }
    
    $weekNumber = $_GET["WeekNumber"];
    
    include 'config.php';
    include 'opendb.php';
        
    //$teams = array();
    $gamesArr = array();
    $arr = array();
    $dayIndSave = "";
    $m=0;
    
    //Get TEAM Names and Day Indicator and total games count
    $mysqlStatment = "Select Game_Num, Team1, Team2, Day_Ind from LFFP_Weekly_Schedule" .
    " where Week_Num = " . $weekNumber . " order by Game_Num";

    // Collects data from database 
    $data = mysql_query($mysqlStatment)
        or die('Error retrieving data from the database. '. $mysqlStatment);

    while($info = mysql_fetch_array( $data )) 
    {
        $gameNum = $info["Game_Num"];
        $st = explode("#",$info["Team1"]);
        $team1Full = $st[0];
        $team1Abbr = $st[1];
        $st = explode("#",$info["Team2"]);
        $team2Full = $st[0];
        $team2Abbr = $st[1];
        $dayInd = $info["Day_Ind"];
        if ($dayIndSave != $dayInd)
        {
            $sheetGameInfo = new SheetGameInfo(0,"","","","",$dayInd);
            array_push($gamesArr,$sheetGameInfo);
            $dayIndSave = $dayInd;
        }            
        $sheetGameInfo = new SheetGameInfo($gameNum,$team1Full,$team1Abbr,$team2Full,$team2Abbr,$dayInd);
        array_push($gamesArr,$sheetGameInfo);
        $m++;
    }
    
    array_push($arr, $gamesArr);
      
    $totalPoints = 0;
    $totalGames = $m;

    $mysqlStatment = "Select Total_Points from LFFP_Validation" .
                " where Total_Games = " . $totalGames;
            // Collects data from database 
    $data = mysql_query($mysqlStatment)
        or die('Error retrieving data from the database. '. $mysqlStatment);

    while($info = mysql_fetch_array( $data )) 
    {
            $totalPoints = $info["Total_Points"];
    }
    
    array_push($arr, $totalPoints);
    array_push($arr, $totalGames);
        

    include 'closedb.php';

    echo $json_response = json_encode($arr);

?>

