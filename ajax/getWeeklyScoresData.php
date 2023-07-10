<?php
    class SheetGameInfo{       
       var $gameNumber;
       var $team1Name;
       var $team2Name;
       var $tieName;
       var $team1CheckedValue;
       var $team2CheckedValue;       
       var $tieCheckedValue;
       
       function SheetGameInfo($gameNumber,$team1Name,$team2Name,$tieName,$team1CheckedValue,$team2CheckedValue,$tieCheckedValue) 
       {
           $this->gameNumber = $gameNumber;
           $this->team1Name = $team1Name;
           $this->team2Name = $team2Name;
           $this->tieName = $tieName;
           $this->team1CheckedValue = $team1CheckedValue;
           $this->team2CheckedValue = $team2CheckedValue;
           $this->tieCheckedValue = $tieCheckedValue;
       }   
    }    

    $_POST = json_decode(file_get_contents('php://input'),true);
    $weekNumberSelected = $_GET["WeekNumber"]; 
    $arr = array();
    $gamesArr = array();

    $mysqlStatment = "select Game_Num, Winner from LFFP_Weekly_Winner_Temp where Week_Num = " . $weekNumberSelected . " order by Game_Num";
    include 'config.php';
    include 'opendb.php';
    $data = mysql_query($mysqlStatment) 
            or die('Error retrieving data from the database. ' . $mysqlStatment);
    $winners = array();
    while ($info = mysql_fetch_array($data)) 
    {
        $winners[$info['Game_Num']] = $info['Winner'];
    }
    array_push($arr, $winners);
    
    $mysqlStatment = "Select Game_Num, Team1, Team2 from LFFP_Weekly_Schedule " . "where Week_Num = " . $weekNumberSelected . " order by Game_Num";
    $data1 = mysql_query($mysqlStatment) 
            or die('Error retrieving data from the database. ' . $mysqlStatment);
    $i = 0;
    $gameNum = 0;
    $fullTeam1 = "";
    $fullTeam2 = "";
    $delimiter1 = 0;
    $delimiter2 = 0;
    $checked = "Checked";
    $emptySpace = "";
    $tieValue = "TIE";
    
    while ($info1 = mysql_fetch_array($data1)) 
    {
        $gameNum = $info1["Game_Num"];
        $st = explode('#',$info1["Team1"]);
        $team1Abbr = $st[1];
        $st = explode('#',$info1["Team2"]);
        $team2Abbr = $st[1];        
            
//        $i++;
        if (count($winners) == 0) 
        {
//            echo '<tr>'. 
//                    '<td width="107">Game' . $i . ' Winner:</td>' .
//                    '<td width="126"><input type="radio" name="winnerGame' . $i . '" value="' . substr($fullTeam1, $delimiter1) . '">' . substr($fullTeam1, $delimiter1) . '</td>' .
//                    '<td width="103"><input type="radio" name="winnerGame' . $i . '" value="' . substr($fullTeam2, $delimiter2) . '">' . substr($fullTeam2, $delimiter2) . '</td>' .
//                    '<td width="78"><input type="radio" name="winnerGame' . $i . '" value="TIE">TIE</td>' .
//                '</tr>';
            $sheetGameInfo = new SheetGameInfo($gameNum,$team1Abbr,$team2Abbr,$tieValue,$emptySpace,$emptySpace,$emptySpace);
            array_push($gamesArr,$sheetGameInfo);
        } 
        else 
        {
            if (isset($winners[$gameNum])) 
            {
//                echo '<tr>' 
//                        . '<td width="107">Game' . $i . '  Winner:</td>' 
//                        . '<td width="126"><input type="radio" name="winnerGame' . $i . '" ' . ($winners[$i] == substr($fullTeam1, $delimiter1) ? $checked : $emptySpace) . ' value="' . substr($fullTeam1, $delimiter1) . '">' . substr($fullTeam1, $delimiter1) . '</td>'
//                        . '<td width="103"><input type="radio" name="winnerGame' . $i . '" ' . ($winners[$i] == substr($fullTeam2, $delimiter2) ? $checked : $emptySpace) . ' value="' . substr($fullTeam2, $delimiter2) . '">' . substr($fullTeam2, $delimiter2) . '</td>'
//                        . '<td width="78"><input type="radio" name="winnerGame' . $i . '" ' . ($winners[$i] == "TIE" ? $checked : $emptySpace) . ' value="TIE">TIE </td>'
//                    . '</tr>';
                $sheetGameInfo = new SheetGameInfo($gameNum,$team1Abbr,$team2Abbr,$tieValue,($winners[$gameNum] == $team1Abbr ? $checked : $emptySpace),($winners[$gameNum] == $team2Abbr ? $checked : $emptySpace),($winners[$gameNum] == "TIE" ? $checked : $emptySpace));
                array_push($gamesArr,$sheetGameInfo);
            } 
            else 
            {
//                echo '<tr>'
//                        . '<td width="107">Game' . $i . '  Winner:</td>'
//                        . '<td width="126"><input type="radio" name="winnerGame' . $i . '" value="' . substr($fullTeam1, $delimiter1) . '">' . substr($fullTeam1, $delimiter1) . '</td>'
//                        . '<td width="103"><input type="radio" name="winnerGame' . $i . '" value="' . substr($fullTeam2, $delimiter2) . '">' . substr($fullTeam2, $delimiter2) . '</td>'
//                        . '<td width="78"><input type="radio" name="winnerGame' . $i . '" value="TIE">TIE</td>'
//                    . '</tr>';
                $sheetGameInfo = new SheetGameInfo($gameNum,$team1Abbr,$team2Abbr,$tieValue,$emptySpace,$emptySpace,$emptySpace);
                array_push($gamesArr,$sheetGameInfo);
            }
        }        
    }
    array_push($arr,$gamesArr);
    include 'closedb.php';
    
    echo $json_response = json_encode($arr);
?>

