<?php
      	$weekNumber = $_POST["WeekNo"];
	$name = $_POST["player"]; 

      	//LFFPPick entry = new LFFPPick();
      	//LFFPPickNew entry;      	
      	$strDateNow = "";

      	//entry.checkForExisting(weekNumber,name);
      	//boolean existing = entry.getExistingInd();

      	$existing = false;
      	$mysqlStatment = "";
      	$errMsg = "";
      	$title = "";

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
        
      	$ptsName = "";
      	$points = 0;
      	$strPoints = "";

      	if($existing) //Picks already have been submitted
        {
                $errMsg = "Picks have already been submitted for " . $name . " this week. Please contact the ".
                "Commissioner if you wish to make a change."; 
                $title = "Submit Failed";
        }
        else
        {
                $picks = array();
                $timezone_identifier = 'America/New_York'; 
                date_default_timezone_set($timezone_identifier); 
                $strDateNow = date('l F d, Y h:i A T');

                $numberGames = $_POST["totalGames"];		
                for ($i=1; $i<=$numberGames;$i++)
                {
                        //entry = new LFFPPickNew();
                        //entry.setWeekNum($weekNumber);
                        //entry.setName($name);
                        //entry.setGameNum($i);
                        $pick = $_POST["game".$i];
                        //$ptsName = "points".$i;
                        $points  = $_POST["points".$i];
                        //$points = $strPoints;
                        //entry.setPoints($points);
                        //entry.setSubmitDate($strDateNow);
                        
                        //picks.addElement(entry); //add entry to vector
                        array_push($picks,$pick . "#" . $points);
                        //insert the pick into the database
                        //entry.insertPick(LFFPCon);
                        $mysqlStatment = "Insert into Weekly_Picks" . 
                            " values (" . $weekNumber . ",'" . $name . "'," .
                                $i . ",'" . $pick . "'," . $points . ",'" . $strDateNow . "')";
                        $data = mysql_query($mysqlStatment)
                            or die('Error retrieving data from the database. '. $mysqlStatment);  
                        
                        if( mysql_affected_rows() < 1)
                        {
                            $errMsg = "There was an error while submitting your picks.  Please contact the "+
                        "Commissioner.";
                            $title = "Submit Failed";
                        }                        
                        else
                        {
                            $title = "Successful Submission";
                        }
                }
        }
        //close the db
        include 'closedb.php';	
?>

<?php 
if($errMsg == "")   //Successful submission
{
?>
  <p><b><i>Congratulations</i></b>, your picks have been successfully submitted.&nbsp; 
	Here&nbsp; is a confirmation of your picks if you wish to print them.</p>
	<p>Good luck this week!</p>
	<p>The Commish</p>
	<hr>
	<p>Entrant Name: <font color="#FF0000"><b><?php echo $name; ?></b></font></p>
	<p>Week Number: <font color="#FF0000"><b><?php echo $weekNumber; ?></b></font></p>
  <table border="1">
    <tr> 
      <?php
        foreach ($picks as $pickEntry)
        {	    
            $st = explode("#", $pickEntry);
            $pickName = $st[0];
            $pickPoint = $st[1]; 
      ?>		
            <td><font size="2"><?php echo $pickName . ' ' . $pickPoint; ?></font></td>
      <?php
      	}
      ?>
    </tr>
  </table>
  <br>
  <hr>
  	<p><b>Your entry was submitted with a Date/Time stamp of: <font color="#ff0000"><?php echo $strDateNow; ?></font></i></b></p>
	<p><b><i>Note: You can use the &quot;back&quot; button on your browser to enter 
	another set of picks if you wish.</i></b></p>
<?php
}
else   //Failure Message.
{
?>
<p align="center"><b><i>ERROR</i></b>. </p>
<p align="left"><b><?php echo $errMsg; ?></b></p>
<?php
}
?>