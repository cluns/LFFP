      <table align="center" border="0"  cellpadding="2" width="381">
        <tr>
        	<td  colspan="3" align="left"><u>Overall Standings</u></td>
        	<td width="34" align="right"><u>TB1</u></td>
        	<td width="79" align="right"><u>TB2</u></td>
        </tr>
<?php
        $mysqlStatment = "SELECT Name, Points, TB1, TB2 FROM LFFP_Overall_Standings " .
                                        "ORDER BY Points DESC , TB1 DESC , TB2 DESC"; 

        include 'config.php';
        include 'opendb.php';
        // Collects data from database 
        $data = mysql_query($mysqlStatment)
            or die('Error retrieving data from the database. '. $mysqlStatment);

        $playerName = "";
        $totPoints = 0.00;
        $TB1value = 0.00;
        $TB2value = 0.00;
        $n = 1;
        
        while($info = mysql_fetch_array( $data )) 
        {            
            //repeatInt = n;
            $playerName = $info["Name"];
            $totPoints = $info["Points"];
            $TB1value = $info["TB1"];
            $TB2value = $info["TB2"];			
?>
        <tr> 
            <td width="46"><?php echo $n; ?></td>
            <td width="108"><?php echo $playerName; ?></td>
            <td width="91"><?php echo number_format($totPoints,1); ?></td>
            <td width="34"><div align="right"><?php echo number_format($TB1value,1); ?></div></td>
            <td width="79"><div align="right"><?php echo number_format($TB2value,1); ?></div></td>
        </tr>
<?php
                $n++;
        }			
        //close the db
        include 'closedb.php';	
?>  
      </table>