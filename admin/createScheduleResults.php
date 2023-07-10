<?php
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
      	
        $mysqlStatment = "select DISTINCT Week_Num from LFFP_Weekly_Schedule" . 
            " where Week_Num = " . $weekNumber;
	
        include '../config.php';
        include '../opendb.php';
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
            $team1Nm = $_POST["game".$i."team1"];
            $team2Nm = $_POST["game".$i."team2"];
            $dayInd = $_POST["day".$i];

            if($existing)
            {//Do Update
                $mysqlStatment = "update LFFP_Weekly_Schedule" . 
                        " set Team1 = '" . $team1Nm . "', Team2 = '" . $team2Nm . "'," .
                        " Day_Ind = '" . $dayInd . "' where Week_Num = " . $weekNumber . 
                        " and Game_Num = " . $gameNumber;

                $data = mysql_query($mysqlStatment)
                                or die('Error updating data in the database. '. $mysqlStatment);  
                
                $title = "Successful Submission";
                $updateType = "TABLE UPDATE Successfull.";                    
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
                    $title = "Failure";
                }                        
                else
                {
                    $title = "Successful Submission";
                    $updateType = "TABLE INSERT Successfull.";
                }       
            }	      		
        }

        //$title = "Week Number " . $weekNumber ." Schedule";
        //close the db
        include '../closedb.php';	
      	
?>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN">
<html>

    
<head>
<meta http-equiv="Content-Type" content="text/html; charset=windows-1252">
<title><?php echo $title; ?></title>
<link rel="stylesheet" href="../../css/master.css" type="text/css"/>
</head>
<script language="JavaScript" src="../javascript/validate.js">
</script> 
	<body>		
		<div id="container">
			<div id="masthead" class="clear-fix">
				<div id="branding-logo" class="links" >					 				
					<table align="center">
						<tr>
							<td><a href="lffpHQ.php"><img border="0" src="../images/logo.gif" alt="LFFP ONLINE"/></a> 
                                                            <br />
                                                            <table width="100%">
								    <tr>
									    <td><a href="../lffpLogonPage_NEW.php">Log on</a></td>
                                                                            <td align="center"><?php echo date('l F d, Y'); ?> </td>
									    <td align="right"><a href="../logout_NEW.php">Log Off</a></td>
								    </tr>
							    </table>
							</td>
						</tr>
					</table>						
				</div>
			</div>
			<div id="nav-main">
				<!-- This is the navigation bar -->
				<!-- On class, use first for the first button, last for the last button, and active to indicate an active button -->
				<table align="center">
					<tr>
						<td>
							<ul id="nav-main-primary-list">
								<li id="nav-main-primary-list-item-2" class="first">
									<form action="../weekNumberSelection-NEW.php" name="picksForm" method="post"> 
										<input type="hidden" value="pickSheet" name="formType">
										<a href="javascript:document.picksForm.submit();">Pick Sheets</a>
									</form>
								</li>
								<li id="nav-main-primary-list-item-3">
									<form action="../weekNumberSelection-NEW.php" name="pickSummary" method="post"> 
										<input type="hidden" value="PickSummary" name="formType">
										<a href="javascript:document.pickSummary.submit();">Pick Summaries</a>
									</form>	
								</li>
								<li id="nav-main-primary-list-item-4">
									<form action="../weekNumberSelection-NEW.php" name="standingsForm" method="post"> 
										<input type="hidden" value="WeeklyStandings" name="formType">
										<a href="javascript:document.standingsForm.submit();">Weekly Standings</a>
									</form>	
								</li>
								<li id="nav-main-primary-list-item-5">
									<a href="../overallStandings_NEW.php" id="nav-main-primary-list-item-5-link">Overall Standings</a>
								</li>
								<li id="nav-main-primary-list-item-6">
									<a href="../comments_NEW.php" id="nav-main-primary-list-item-6-link">Comments</a>
								</li>
								<li id="nav-main-primary-list-item-7">
									<a href="../history_NEW.php" id="nav-main-primary-list-item-7-link">History</a>
								</li>
								<li id="nav-main-primary-list-item-8" class="last">
									<a href="../adminMenu_NEW.php" id="nav-main-primary-list-item-8-link">Admin</a>
								</li>
							</ul>
						</td>
					</tr>
				</table>
			</div>
			<div id="page-utility" class="clear-fix"></div>
			<div id="page-body" class="clear-fix">

                            <table width="67%" border="0">
                                <tr>
                                    <td>
                                    <?php
                                    if($title == "Failure")
                                    {
                                        echo 'Submission FAILED.';
                                    }
                                    else
                                    {
                                        echo $updateType;
                                    }
                                    ?>
                                    </td>
                                </tr>
                            </table>
                            
                        </div>
		</div>
	</body>
</html>