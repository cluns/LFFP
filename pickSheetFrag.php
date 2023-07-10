<?php 
	$weekNumber = $_POST["WeekNumber"];
	$mysqlStatment = "";
	$playerName = "";
	$gameNum = "";
	$team1Full ="";
	$team1Abbr = "";
	$team2Full ="";
	$team2Abbr = "";
	$team1Str = "";
	$team2Str ="";
	$dayInd = "";
	$dayIndSave = "";
	$vectorStrValue = "";
	$totalGames = 0;
	$totalPoints = 0;
	$players = array();
	$teams = array();
//out.println("from session, user name:  " + (String)session.getAttribute("UserName"));
if($weekNumber == null || $weekNumber == "empty")
{
    echo 'MISSING WEEK NUMBER SELECTION.'; 
}
else
{
		//Get PlayerNames
		$mysqlStatment = "Select Name from LFFP_Users order by Name";
		include 'config.php';
                include 'opendb.php';
                // Collects data from database 
                $data = mysql_query($mysqlStatment)
                    or die('Error retrieving data from the database. '. $mysqlStatment);
	
		while($info = mysql_fetch_array( $data )) 
                {
                    array_push($players,$info["Name"]);    
		}
		
		//Get TEAM Names and Day Indicator and total games count
		$mysqlStatment = "Select Game_Num, Team1, Team2, Day_Ind from LFFP_Weekly_Schedule" .
		" where Week_Num = " . $weekNumber . " order by Game_Num";
		 
                // Collects data from database 
                $data = mysql_query($mysqlStatment)
                    or die('Error retrieving data from the database. '. $mysqlStatment);

		while($info = mysql_fetch_array( $data )) 
                {
			$gameNum = $info["Game_Num"];
			$team1Str = $info["Team1"];
			$team2Str = $info["Team2"];
			$dayInd = $info["Day_Ind"];
			
			array_push($teams,$gameNum . "#" . $team1Str . "#" . $team2Str . "#" . $dayInd);

			$totalGames++;
		}
		
		//Get Total Points Value
		$mysqlStatment = "Select Total_Points from LFFP_Validation" .
                    " where Total_Games = " . $totalGames;
		// Collects data from database 
                $data = mysql_query($mysqlStatment)
                    or die('Error retrieving data from the database. '. $mysqlStatment);

		while($info = mysql_fetch_array( $data )) 
                {
			$totalPoints = $info["Total_Points"];
                }
                //close the db
                include 'closedb.php';	
?>

<form name="pickSheet" action="submitResults_NEW.php" onsubmit="return validate(document.pickSheet)" method="Post">
  
    <input type="hidden" name="WeekNo" value="<?php echo $weekNumber; ?>">
  <table width="60%" border="0">
  <tr>
  <td>
  <table align="left" width="100%" border="0">
    <tr>
      <td width="50%"><b><font color="red">Week #<?php echo $weekNumber; ?></font></b>&nbsp;&nbsp;(<?php echo $totalGames; ?> Games)</td>
      <td width="50%"> 
        <div align="right"><b>Player Name: </b>
          <select name="player">
            <option value="empty" selected>----------</option>
<?php					
                foreach ($players as $player)
                {
                    echo '<option value="'.$player.'">'.$player.'</option>'; 		
                }
?>
          </select>
        </div>
      </td>
    </tr>
  </table>
  </td>
  </tr>
  <tr>
  <td>

  <table align="left" width="100%" border="0" bgcolor="#CCCCCC">
<?php
	

    //for(int m=0; m < teams.size(); m++)
    foreach ($teams as $teamsEntry)
    {	    
        $st = explode("#", $teamsEntry);
        $gameNum = $st[0];
        $team1Full = $st[1];
        $team1Abbr = $st[2];
        $team2Full = $st[3];
        $team2Abbr = $st[4];
        $dayInd = $st[5];
       	
       	if($dayInd != $dayIndSave)
       	{  	//Include Day Row Header
?>
    	<tr bgcolor="#FFFFFF" bordercolor="#FFFFFF"> 
      		<td colspan="4"><font size="2" color="#000000"><b><?php echo $dayInd; ?></b></font></td>
    	</tr>
	    <tr> 
	      <td width="37%"> <font size="2"> 
	        <input type="radio" name="game<?php echo $gameNum; ?>" value="<?php echo $team1Abbr; ?>" style="font-weight: 700"><b>
	        <?php echo $team1Full; ?></b></font></td>
	      <td width="17%"> 
	        <div align="left"><b><font size="2">AT</font></b></div>
	      </td>
	      <td width="37%"> <font size="2"> 
	        <input type="radio" name="game<?php echo $gameNum; ?>" value="<?php echo $team2Abbr; ?>" style="font-weight: 700"><b>
	        <?php echo $team2Full; ?> </b> </font></td>
	      <td width="14%"> <font size="2"> 
	        <input type="text" maxlength="2" name="points<?php echo $gameNum; ?>" size="2">
	        </font></td>
	    </tr>             	
<?php
	}
        else
        { //display game selection row....
?>
	    <tr> 
	      <td width="37%"> <font size="2"> 
	        <input type="radio" name="game<?php echo $gameNum; ?>" value="<?php echo $team1Abbr; ?>" style="font-weight: 700"><b>
	        <?php echo $team1Full; ?></b></font></td>
	      <td width="17%"> 
	        <div align="left"><b><font size="2">AT</font></b></div>
	      </td>
	      <td width="37%"> <font size="2"> 
	        <input type="radio" name="game<?php echo $gameNum; ?>" value="<?php echo $team2Abbr; ?>" style="font-weight: 700"><b>
	        <?php echo $team2Full; ?> </b> </font></td>
	      <td width="14%"> <font size="2"> 
	        <input type="text" maxlength="2" name="points<?php echo $gameNum; ?>" size="2">
	        </font></td>
	    </tr>         
<?php
        }
        $dayIndSave = $dayInd;
    }
?>
    	<tr bgcolor="#FFFFFF" bordercolor="#FFFFFF"> 
      		<td colspan="4"><font size="2" color="Red">Please DO NOT "Double" click the submit button.</font></td>
    	</tr>
	    <tr> 
	      <td width="37%"> <font size="2"> 
	        <input type="submit" name="Submit" value="Submit Weekly Picks" style="font-weight: bold">
	        </font></td>
	      <td width="17%"> 
	        <div align="left"></div>
	      </td>
	      <td width="37%" align="center"> <font size="2"> 
	        <input type="reset" name="Reset" value="Reset Values" style="font-weight: bold">
	        </font></td>
	      <td width="14%">&nbsp;</td>
	    </tr>
	  </table>
	  </td>
	  </tr></table>
	  
  	<p> 
    <input type="hidden" name="totalPoints" value="<?php echo $totalPoints; ?>">
    <input type="hidden" name="totalGames" value= "<?php echo $totalGames; ?>">
  </p>
</form>
<?php
} 
?>