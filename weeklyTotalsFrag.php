<?php
$weekNumber = $_POST["WeekNumber"];
$userName = "";
if(isset($_SESSION['UserName']))
{
    $userName = $_SESSION['UserName'];
}

if($weekNumber == null || $weekNumber == "empty")
{
echo 'MISSING WEEK NUMBER SELECTION.'; 
}
else
{
   	$mysqlStatment = "";
   	$lastUpdated = "";
	$mysqlStatment = "select Last_Update from LFFP_Weekly_Totals". 
           " where Week_Num = ". $weekNumber;
        include 'config.php';
        include 'opendb.php';
        // Collects data from database 
        $data = mysql_query($mysqlStatment)
                        or die('Error retrieving data from the database.  '. $mysqlStatment);

        while($info = mysql_fetch_array( $data )) 
        {
            $lastUpdated = $info["Last_Update"];
        }
?>

<table width="80%" border="0" cellspacing="2" cellpadding="2">
      <tr>
        
    <td colspan="2"> 
      <p><b> <font color="#0000FF" size="2" face="Georgia, Times New Roman, Times, serif"> 
        Week #<?php echo $weekNumber; ?> Standings updated as of: <font color="#ff0000"><?php echo $lastUpdated; ?></font></font></b></p>
		
    </td>
      </tr>
      <tr>
        <td width="37%">
          <b>
            <font size="2" face="Georgia, Times New Roman, Times, serif">
              <u>Sorted by points won</u>
            </font></b>
        </td>
        <td width="63%">
          <b>
            <font size="2" face="Georgia, Times New Roman, Times, serif">
              <u>Sorted by points lost</u>
            </font></b>
        </td>
      </tr>
      <tr>
        
    <td width="37%" valign="top"> 
      <table class="weekly">

<?php
		$mysqlStatment = "select Name, Total_Wins from LFFP_Weekly_Totals" . 
           " where Week_Num = " . $weekNumber . " order by Total_Wins desc";
		
		// Collects data from database 
        $data = mysql_query($mysqlStatment)
                        or die('Error retrieving data from the database.  '. $mysqlStatment);        

        $playerName = "";
        $wins = 0.00;
        $winsSave = 0.00;
        $addToN = 0;
        $n = 1;
        //$winsDisplay = 0.00;
                
        while($info = mysql_fetch_array( $data )) 
        {
			//repeatInt = n;
			$playerName = $info["Name"];
                        $wins = $info["Total_Wins"];
			//wins = rs.getDouble("Total_Wins");
			if ($wins == $winsSave)
			{
				$n = $n-1 ;
				$addToN++;
			}
			else
			{
				$n = $n + $addToN;
				$addToN = 0;
				$winsSave = $wins;
			}
?>
        <tr>
          <td><?php echo $n; ?></td>
          <td><?php echo $playerName; ?></td>
          <td><?php echo number_format($wins, 1); ?></td>
        </tr>
<?php
			$n++;
		}			
?>
      </table>
    </td>
        
    <td width="63%" valign="top"> 
      <table class="weekly" >
			
<?php
		$mysqlStatment = "select Name, Total_Loses from LFFP_Weekly_Totals" . 
           " where Week_Num = " . $weekNumber . " order by Total_Loses";
		
		 $data = mysql_query($mysqlStatment)
                        or die('Error retrieving data from the database.  '. $mysqlStatment);   
		
		$losses = 0.00;
		$lossesSave = 0.00;
		$addToN = 0;
		$n = 1;
                
		while($info = mysql_fetch_array( $data )) 
                {
			$playerName = $info["Name"];				
			$losses = $info["Total_Loses"];
			
			if ($losses == $lossesSave)
			{
                            if ($losses != 0)
                            {
                                $n = $n-1;
                            }
                            $addToN++;
			}
			else
			{
                            $n = $n + $addToN;
                            $addToN = 0;
                            $lossesSave = $losses;
			} 	
?>
        <tr>
          <td><?php echo $n; ?></td>
          <td><?php echo $playerName; ?></td>
          <td><?php echo number_format($losses, 1); ?></td>
        </tr>
<?php
                    if ($losses != 0)
                    {
                        $n++;
                    }
		}
?>	

      </table>
    </td>
      </tr>
    </table>
    <br />
    <hr align="left" size="2" width="50%" color="#000"/>
    <br />
<?php
		if($userName == "")
		{
echo '<p>YOU MUST BE LOGGED INTO THE APPLICATION TO VIEW THE SUMMARIES. </p>';
		}
		else
		{
			$match = false;
			$name = "";
			
			$mysqlStatment = "SELECT Name FROM Weekly_Picks where week_num = " .
			   $weekNumber . " group by name";
			$data = mysql_query($mysqlStatment)
                            or die('Error retrieving data from the database.  '. $mysqlStatment);
			while($info = mysql_fetch_array( $data )) 
                        {
                            $name = $info["Name"];
                            if($name == $userName)
                            {
                                $match = true;
                            }
			}
			if(!$match) //NO MATCH
			{
echo '<p>YOU MUST SUBMIT YOUR PICKS BEFORE VIEWING THE SUMMARIES. </p>';				
			}
			else
			{ //Show the Summary				
?>
<p>Summary of picks entered for week <?php echo $weekNumber; ?></p>
<br />
<table class="lookup">
<tr> 
<?php
        $mysqlStatment = "SELECT Name, game_num, Pick, Points FROM Weekly_Picks where week_num = " .
        $weekNumber . " order by Name, game_num";

        $data = mysql_query($mysqlStatment)
            or die('Error retrieving data from the database.  '. $mysqlStatment); 
        $playerName = "";
        $playerNameSave = "";
        $i = 1;
        while($info = mysql_fetch_array( $data )) 
        {                               
            if ($i == 1)  //First Row..
            {
                $playerName = $info["Name"];
                $playerNameSave = $playerName;

                echo '<td>'.$playerName.'</td>';
                echo '<td>'.$info["Pick"].' '.$info["Points"].'</td>';
                $i++;
            }
            else
            {					
                $playerName = $info["Name"];
                if($playerName != $playerNameSave)  //New Name, start new row...
                {
                    $playerNameSave = $playerName;
                    echo '</tr>';
                    echo '<tr>';
                    echo '<td>'.$playerName.'</td>';
                    echo '<td>'.$info["Pick"].' '.$info["Points"].'</td>';
                }
                else
                {
                    echo '<td>'.$info["Pick"].' '.$info["Points"].'</td>';
                }
            }
        }                      
?>
</tr>
    </table> 
<?php
                        }
                }
        //close the db
        include 'closedb.php';        
}
?>
       
