<?php
$weekNumber = $_POST["WeekNumber"];
$userName = "";
if(isset($_SESSION['UserName']))
{
    $userName = $_SESSION['UserName'];
}

if($weekNumber == null || $weekNumber == "empty")
{
    echo '<p>MISSING WEEK NUMBER SELECTION.</p>'; 
}
else
{
    if($userName == "")
    {
        echo '<p>YOU MUST BE LOGGED INTO THE APPLICATION TO VIEW THE SUMMARIES. </p>';
    }
    else
    {
		$mysqlStatment =  "SELECT Name FROM Weekly_Picks where week_num = ".
			   $weekNumber ." group by name";
//		Connection LFFPCon = null;
//		ResultSet rs = null;
//		Statement stmt = null;
                include 'config.php';
                include 'opendb.php';
                // Collects data from database 
                $data = mysql_query($mysqlStatment)
                                or die('Error retrieving data from the database.');
                
		$match = false;
		$name = "";
			//ConnectLFFP.SetLFFPConnection();
			
//			Class.forName ("com.mysql.jdbc.Driver").newInstance ();
//			String user = "LFFP";
//        	String password = "Whitesox12";
//        	String url = "jdbc:mysql://10.6.166.43:3306/LFFP";
//			LFFPCon = DriverManager.getConnection(url, user, password);
//			stmt = (LFFPCon).createStatement();
//		
//			mysqlStatment = "SELECT Name FROM Weekly_Picks where week_num = " +
//			   Integer.parseInt(weekNumber) + " group by name";
//			rs = stmt.executeQuery(mysqlStatment);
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
                    echo '<p>Summary of picks entered for week '. $weekNumber. '</p>
                    <br />
                    <table class="lookup">
                       <tr>'; 

                        $mysqlStatment = "SELECT Name, game_num, Pick, Points FROM Weekly_Picks where week_num = ".
                            $weekNumber . " order by Name, game_num";
                        
                        $data = mysql_query($mysqlStatment)
                                or die('Error retrieving data from the database.');
			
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
                    }
                //close the db
                include 'closedb.php';
      	}
//	    catch (SQLException se)
//	    {
//	   	   	out.println(mysqlStatment);
//			out.println(se.toString());     
//		}      	
//		catch(Exception e)
//		{
//			out.println(mysqlStatment);
//			out.println(e.toString());
//		}
//		finally
//		{
//        	if (rs != null) rs.close();
//        	if (stmt != null) stmt.close();
//			LFFPCon.close();	
//		}
}
  echo '</tr>';
  echo '</table>';

?>
