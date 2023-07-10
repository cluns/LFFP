<?php
$mysqlStatment = "Select Name from LFFP_Users order by Name";
include 'config.php';
include 'opendb.php';
// Collects data from database 
$data = mysql_query($mysqlStatment)
                or die('Error retrieving data from the database.');

//Get PlayerNames
//$info = mysql_fetch_array( $data );

$players = array();
// loop through results and put into the $info array 
while($info = mysql_fetch_array( $data )) 
{
    array_push($players,$info["Name"]);    
}
//
//
//$mysqlStatment = 'select now() as "rightNow" from dual';
//$data = mysql_query($mysqlStatment)
//                or die('Error retrieving data from the database. '. $mysqlStatment);
//while($info = mysql_fetch_array( $data )) 
//{
//    $rightNow = $info["rightNow"];    
//}

//close the db
include 'closedb.php';
//
//		while(rs.next())
//
//		{
//
//			players.addElement(rs.getString("Name"));
//
//		}
//
//	}	    
//
//    catch (SQLException se)
//
//    {
//
//   	   	out.println(mysqlStatment);
//
//		out.println(se.toString());     
//
//	}
//
//	catch(Exception e)
//
//	{
//
//		out.println(e.toString());
//
//	}
//
//	finally
//
//	{
//
//        if (rs != null) rs.close();
//
//        if (stmt != null) stmt.close();
//
//        LFFPCon.close();
//
//	}	

?>

	<form name="logon" method="POST" action="welcome_NEW.php" onsubmit="return validateLogin(document.logon)">
	 <table align="center" width="100%" border="0">
		<tr>
			<td colspan="2">Please Log on with your User Name and Password</td>
		<tr>
			<td height="50" width="104">User Name:</td>
			<td width="495">
			<select name="userName">
	            	<option value="empty" selected>----------</option>
<?php					
				foreach ($players as $player)
				{
                                    echo '<option value="'.$player.'">'.$player.'</option>'; 		
				}
?>
	       		</select>
	    	</td>
		</tr>
		<tr>
			<td width="104">Password:</td>
			<td width="495">
				<input type="password" name="password" size="10" tabindex="2">
			</td>
		</tr>  				
		<tr>
			<td height="50" width="104">&nbsp;</td>
			<td width="495">
				<input type="image"  name="Go" src="images/login_button.gif" border="0">
			</td>
		</tr>  				
	  </table>
	</form>
