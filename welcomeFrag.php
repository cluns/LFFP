<?php
//<%@ page language="java" import="java.util.*" import="java.sql.*"%>
//<% 
	$role = "";
	$mysqlStatment = "";
	$err = false;
	$errMsg = "";

//    session = null;
    // kill an existing session
//    if (request.isRequestedSessionIdValid()) 
//    {
//        session = request.getSession(false);
//        session.invalidate();
//    }   
    // create a new session
//    session = request.getSession(true);	
    // timeout after 60 minutes (60 seconds * 60). this is a long time but
    // there are not going to be a lot of users
//    session.setMaxInactiveInterval(3600);
  
//    Connection LFFPCon = null;
//    Statement stmt = null;
//    ResultSet rs = null;	
        
//	try
//	{
		$inPassword = strtoupper($_POST["password"]);


		//Get PlayerNames
		$mysqlStatment = "Select Role from LFFP_Users where name = '". $_POST["userName"] .
		"' and password = '" . $inPassword  . "'";
		
		include 'config.php';
                include 'opendb.php';
                // Collects data from database 
                $data = mysql_query($mysqlStatment)
                                or die('Error retrieving data from the database.');

                //Get PlayerNames
                //$info = mysql_fetch_array( $data );

                // loop through results and put into the $info array 
                while($info = mysql_fetch_array( $data )) 
                {
                    $role = $info["Role"];
                    $_SESSION['UserName']=$_POST["userName"];
                    $_SESSION['UserRole']=$role;
                }
		if($role == "")
		{
			$err = true;
			$errMsg = "Invalid Password.  Please try again.";
		}		
	//}	    
if($err)
{     
    echo $errMsg;
}
else
{
    echo '<p>Welcome to the LFFP Online Website!  Please use the links above to navigate around the site.</p>';
}
?>   
<br />
<p>Enjoy,</p>
<br />
<p><img border="0" src="commissioner.jpg" width="250" height="187"></p>
<p>The Commissioner</p>
