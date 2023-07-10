
<table width="67%" border="0">
  <tr>
  <td>
  <p align="center"><b>Admin Screen - Enter Weekly Schedule<br></b></p>

<form name="weeklySchedule" method="post" action="admin/createScheduleResults.php" style="">

<?php		
        $mysqlStatment = "SELECT Team_Name_Full, Team_Name_Abbr FROM LFFP_Teams order by Team_Name_Full";		
        $fullNm = "";
        $abbrNm = "";
        $fullString = "";
        $teamsV = array();

        include 'config.php';
        include 'opendb.php';
        // Collects data from database 
        $data = mysql_query($mysqlStatment)
            or die('Error retrieving data from the database. '. $mysqlStatment);

        while($info = mysql_fetch_array( $data )) 
        {
            $fullNm = $info["Team_Name_Full"];
            $abbrNm  = $info["Team_Name_Abbr"];
            $fullString = $fullNm . "#" . $abbrNm;
            array_push($teamsV,$fullString); 
        }
        //close the db
       include 'closedb.php';			
?>


	<p><b>Select the Week:&nbsp; </b><select name="weekNumber">
	<option value="empty">-----</option>
<?php
	for($i=1;$i<=17;$i++)
	{
 ?>
		<option value="<?php echo $i; ?>"><?php echo $i; ?></option>
<?php
	}
?>
</select>
</p><strong>Select the match-ups:</strong><br>
<font size="2">
<table width="752" border="1" height="56">
<tr>
<td><strong>Game#</strong></td>
<td><strong>Team1&nbsp;</strong></td>
<td>&nbsp;</td>
<td><strong>Team2</strong></td>
<td><strong>Day</strong></td></tr>
<tr>
<?php
for($n=1;$n<=16;$n++)
{
?>
	<td><?php echo $n; ?></td>
	<td><select name="game<?php echo $n; ?>team1">	
	<option value="empty">-----</option>
<?php
	//loop through vector of games....
   	$teamFullNm = "";
        $teamAbbrNm = "";
        $inputValue = "";
    
        foreach ($teamsV as $teamsEntry)
        {	    
            $st = explode("#", $teamsEntry);
            $teamFullNm = $st[0];
            $teamAbbrNm = $st[1];        	
?>	
		<option value="<?php echo $teamsEntry; ?>"><?php echo $teamFullNm; ?></option>
<?php
	}
?>
	</select>
	</td>

	<td><b>AT</b></td>
	<td><select name="game<?php echo $n; ?>team2">	
	<option value="empty">-----</option>
<?php
	//loop through vector of games....
   	$teamFullNm = "";
        $teamAbbrNm = "";
        $inputValue = "";
    
        foreach ($teamsV as $teamsEntry)
        {	    
            $st = explode("#", $teamsEntry);
            $teamFullNm = $st[0];
            $teamAbbrNm = $st[1];        	
?>	
		<option value="<?php echo $teamsEntry; ?>"><?php echo $teamFullNm; ?></option>
<?php
	}
?>
	</select>
	</td>
	<td><select name="day<?php echo $n; ?>">
	<option value="empty">-----</option>
	<option value="WEDNESDAY">WED</option>
	<option value="THURSDAY">THURS</option>
	<option value="FRIDAY">FRI</option>
	<option value="SATURDAY">SAT</option>
	<option value="SUNDAY">SUN</option>
	<option value="MONDAY">MON</option>
	</select>
	</td></tr>
<?php
} 
?>
</table>
</font>
<br>Number of Games:&nbsp; <select name="numGames">
<option value="empty">-----</option>
<option value="13">13</option>
<option value="14">14</option>
<option value="15">15</option>
<option value="16">16</option>
</select>
<p> 

        <input type="submit" name="Submit" value="Submit Update" style="font-weight: bold">&nbsp; 
        <input type="reset" name="Reset" value="Reset Values" style="font-weight: bold"></p>
</form>
</td></tr></table>
