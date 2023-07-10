<?php
	$totalPointsV = array();
	$mysqlStatment = "";
	$year = 0;
?>	

<table width="67%" border="0">
  <tr>
  <td>
    <form method="post" action="overallStandingsResults_NEW.php"><font size="4"><u><strong>
    
    LFFP Overall Standings - Update Page<br></strong></u></font><br> 
    
<table width="50%" border="1">
    <tr>
            <td><strong>Name</strong></td>
            <td><strong>Points<br></strong></td>
            <td><strong>TB1</strong></td>
            <td><strong>TB2</strong></td>
    </tr>
<?php 
        
        //Get TB2 Totals from LFFP_Weekly_Totals
        $mysqlStatment = 'SELECT name, Sum(Total_Wins) as "total" FROM LFFP_Weekly_Totals group by name';
        include 'config.php';
        include 'opendb.php';
        // Collects data from database 
        $data = mysql_query($mysqlStatment)
            or die('Error retrieving data from the database. '. $mysqlStatment); 

        while($info = mysql_fetch_array( $data )) 
        {
                //totalPointsV.addElement(rs.getObject(2));
                array_push($totalPointsV, $info["total"]);
        }
        //rs.close();

        //Get values of the LFFP_Overall_Standings and build the table
        $mysqlStatment = "Select Name, Points, TB1, Year from LFFP_Overall_Standings order by Name";
        // Collects data from database 
        $data = mysql_query($mysqlStatment)
            or die('Error retrieving data from the database. '. $mysqlStatment);  
        $i = 0;
        while($info = mysql_fetch_array( $data )) 
        {
            //this is to handle the '.' in Chris Jr.  
            $fieldKey = str_replace(' ', '', $info['Name']);
            $fieldKey = str_replace('.', '', $fieldKey);
?>
            <tr>
                    <td><input type="text" value="<?php echo $fieldKey; ?>" name="<?php echo $fieldKey; ?>name"></td>
                    <td><input type="text" value="<?php echo number_format($info["Points"],1); ?>" name="<?php echo $fieldKey; ?>points"></td>
                    <td><input type="text" value="<?php echo number_format($info["TB1"],1); ?>" name="<?php echo $fieldKey; ?>TB1"></td>
                    <td><input type="text" value="<?php echo number_format($totalPointsV[$i],1); ?>" name="<?php echo $fieldKey; ?>TB2"></td>
            </tr>		
<?php
            $year = $info["Year"];
            $i++;
        }

        //close the db
        include 'closedb.php'; 
?>
<input type="hidden" name="year" value="<?php echo $year; ?>">
</table> 
<p>
<input type="submit" value="Submit" name="Submit">     
</form>
</td></tr></table>    
