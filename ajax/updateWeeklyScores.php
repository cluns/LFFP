<?php 
    $_POST = json_decode(file_get_contents('php://input'),true);    
    $weekNumber = $_POST["weekNumber"];
    $resultV = array();
    $tempWinners = array();
    $arr = array();
    $mysqlStatment = "";
    $errMsg = "";
    $title = "";
    $mysqlStatment = "SELECT Name, Game_Num, Pick, Points FROM Weekly_Picks where week_num = " . $weekNumber . " order by Name, Game_Num";
    include 'config.php';
    include 'opendb.php';        /* Collects data from database */ 
    $data = mysql_query($mysqlStatment) or die('Error retrieving data from the database. ' . $mysqlStatment);
    $playerName = "";
    $playerNameSave = "";
    $totalWon = 0.00;
    $totalLost = 0.00;
    $resultString = "";
    $winner = "";
    $playerPick = "";
    $playerPts = 0;
    $playerPtsDouble = 0.00;
    $i = 1;
    $m = 1;
    while ($info = mysql_fetch_array($data)) 
    {
        $playerPick = $info["Pick"];
        $playerPts = $info["Points"];
        $playerPtsDouble = $playerPts;
        if ($i == 1) /* First Row.. */ 
        {
            $playerName = $info["Name"];
            $playerNameSave = $playerName;
            $winner = "winnerGame" . $m;                    /* if($_POST[$winner] != null) */ 
            //if (isset($_POST[$winner]))
            if(isset($_POST["winnerGame"][$m]))
            {
                if ($_POST["winnerGame"][$m] == "TIE") 
                {
                    $totalWon = number_format($playerPtsDouble / 2, 1);
                    $totalLost = number_format($playerPtsDouble / 2, 1);
                } 
                else 
                {
                    if ($playerPick == $_POST["winnerGame"][$m]) 
                    {
                        $totalWon = $playerPtsDouble;
                    } 
                    else 
                    {
                        $totalLost = $playerPtsDouble;
                    }
                }
            } 
            $i++;
            $m++;
        } 
        else 
        {
            $playerName = $info["Name"];
            if ($playerName != $playerNameSave) /* New Name, start new totals */ 
            {
                $resultString = $weekNumber . "#" . $playerNameSave . "#" . $totalWon . "#" . $totalLost;                
                array_push($resultV, $resultString);
                $m = 1;
                $totalWon = 0.00;
                $totalLost = 0.00;
                $playerNameSave = $playerName;
                $winner = "winnerGame" . $m;                    /* if(request.getParameter(winner)!= null) */ 
                if (isset($_POST["winnerGame"][$m])) 
                {
                    if ($_POST["winnerGame"][$m] == "TIE") 
                    {
                        $totalWon = number_format($playerPtsDouble / 2, 1);
                        $totalLost = number_format($playerPtsDouble / 2, 1);
                    } else 
                    {
                        if ($playerPick == $_POST["winnerGame"][$m]) 
                        {
                            $totalWon = $playerPtsDouble;
                        } 
                        else 
                        {
                            $totalLost = $playerPtsDouble;
                        }
                    }
                } 
                $m++;
            } 
            else 
            {
                $winner = "winnerGame" . $m;                     
                if (isset($_POST["winnerGame"][$m])) 
                {
                    if ($_POST["winnerGame"][$m] == "TIE") 
                    {
                        $totalWon = $totalWon + number_format($playerPtsDouble / 2, 1);
                        $totalLost = $totalLost + number_format($playerPtsDouble / 2, 1);
                    } 
                    else 
                    {
                        if ($playerPick == $_POST["winnerGame"][$m]) 
                        {
                            $totalWon = $totalWon + $playerPtsDouble;
                        } 
                        else 
                        {
                            $totalLost = $totalLost + $playerPtsDouble;
                        }
                    }
                } 
                $m++;
            }
        }
    }

    $resultString = $weekNumber . "#" . $playerNameSave . "#" . $totalWon . "#" . $totalLost;
    array_push($resultV, $resultString); 
    /* Build tempWinner vector to be used in the insert into the Temp table */ 
    for ($c = 1; $c < $m; $c++) 
    {
        $winner = "winnerGame" . $c;            /* if(request.getParameter(winner)!= null) */ 
        if (isset($_POST["winnerGame"][$c])) 
        { /* add game# and winner to the tempWinners vector */
            array_push($tempWinners, $c . "#" . $_POST["winnerGame"][$c]);
        }
    } /* DO INSERT OR UPDATE OF THE TOTAL SCORES		   FIRST CHECK TO SEE IF EXISTING */ 
//    $existing = false;
//    $mysqlStatment = "select name from LFFP_Weekly_Totals" . " where week_Num = " . $weekNumber . " AND Name = '" . $playerNameSave . "'";
//    $data = mysql_query($mysqlStatment) or die('Error retrieving data from the database. ' . $mysqlStatment);
//    while ($info = mysql_fetch_array($data)) 
//    {
//        $existing = true;
//    } 
    $rowsUpdated = 0;
    $timezone_identifier = 'America/New_York';
    date_default_timezone_set($timezone_identifier);
    $strDateNow = date('l F d, Y h:i A T');   /* strDateNow = strDateNow + " EST"; */ 
    foreach ($resultV as $resultEntry) 
    {
        $st = explode("#", $resultEntry);
        $weekNo = $st[0];
        $name = $st[1];
        $won = number_format($st[2], 1);
        $lost = number_format($st[3], 1);
        
        $existing = false;
        $mysqlStatment = "select name from LFFP_Weekly_Totals" . " where week_Num = " . $weekNo . " AND Name = '" . $name . "'";
        $data = mysql_query($mysqlStatment) or die('Error retrieving data from the database. ' . $mysqlStatment);
        while ($info = mysql_fetch_array($data)) 
        {
            $existing = true;
        } 
        
        if ($existing) /* DO UPDATE */ 
        {
            $mysqlStatment = "update LFFP_Weekly_Totals" . " SET Total_Wins = " . $won . ", Total_Loses = " . $lost . ", Last_Update = '" . $strDateNow . "' where Week_Num = " . $weekNo . " and Name = '" . $name . "'";
            $data = mysql_query($mysqlStatment) or die('Error updating data into the database. ' . $mysqlStatment);
        } 
        else 
        { /* INSERT */
            $mysqlStatment = "insert into LFFP_Weekly_Totals" . " values (" . $weekNo . ",'" . $name . "'," . $won . "," . $lost . ",'" . $strDateNow . "')";
            $data = mysql_query($mysqlStatment) or die('Error Inserting data into the database. ' . $mysqlStatment);
            if (mysql_affected_rows() < 1) 
            {
                $errMsg = "There was an error while INSERTING the picks.  Please contact the " . "Commissioner.";
            }
        }
    } 
    /* insert into temp table.  First delete, then insert        delete existing values */ 
    $mysqlStatment = "delete from LFFP_Weekly_Winner_Temp where Week_Num = " . $weekNumber;
    $data = mysql_query($mysqlStatment) or die('Error Deleting temp table data in the database. ' . $mysqlStatment);

    foreach ($tempWinners as $tempWinnersEntry) 
    {
        $st = explode("#", $tempWinnersEntry);
        $gameNum = $st[0];
        $actualWinner = $st[1]; 
        $mysqlStatment = "insert into LFFP_Weekly_Winner_Temp values (" . $weekNumber . "," . $gameNum . ",'" . $actualWinner . "')";
        $data = mysql_query($mysqlStatment) or die('Error Inserting temp table data in the database. ' . $mysqlStatment);
        if (mysql_affected_rows() < 1) 
        {
            $errMsg = "There was an error while INSERTING the picks into the Temp Table.  Please contact the " . "Commissioner.";
        }
    } 
    /* close the db */ 
    include 'closedb.php';
    
    array_push($arr,"Successful Update");
    
    echo $json_response = json_encode($arr);
?>
