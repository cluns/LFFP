<?php 
	$namesV = array();
	$mysqlStatment = "";
	$rowsUpdated = 0;
	$playerNm = "";
	$err = false;
        
        $mysqlStatment = "SELECT Name from LFFP_Overall_Standings order by Name";
        include 'config.php';
        include 'opendb.php';
        // Collects data from database 
        $data = mysql_query($mysqlStatment)
            or die('Error retrieving data from the database. '. $mysqlStatment);  
	
	while($info = mysql_fetch_array( $data )) 
        {
            //namesV.addElement(rs.getString(1));
            array_push($namesV, $info["Name"]);
        }
		
        //for(int i=0;i<namesV.size();i++)
        foreach ($namesV as $namesVEntry)
        {
            //this is to handle the "Chris Jr." value
            $playerNm = $namesVEntry;
            $fieldKey = str_replace(' ', '', $playerNm);
            $fieldKey = str_replace('.', '', $fieldKey);

            //set values of the LFFP_Overall_Standings and update the table
            $mysqlStatment = "update LFFP_Overall_Standings " .
            "set Points = " . number_format($_POST[$fieldKey.'points'],1) . ", " .
            "TB1 =  " . number_format($_POST[$fieldKey.'TB1'],1) . ", " .
            "TB2 =  " . str_replace(',','',$_POST[$fieldKey.'TB2']) . ", " .
            "year =  " . $_POST["year"] . 
            " where name = '" . $playerNm . "'";

            $data = mysql_query($mysqlStatment)
                        or die('Error Updating data into the database. '. $mysqlStatment);  
        }
	//close the db
        include 'closedb.php';
?>
<table width="67%" border="0">
  <tr>
  <td>
<p>
<p>

<?php
if($err)
{
 ?>    
Submit Failed!!!
<?php
}
else
{
 ?>
Submit was successful!! 
<?php
}
 ?>   
</td></tr></table> 

