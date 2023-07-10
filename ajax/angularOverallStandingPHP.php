<?php
        $mysqlStatment = "SELECT Name, Points, TB1, TB2 FROM LFFP_Overall_Standings " .
                                        "ORDER BY Points DESC , TB1 DESC , TB2 DESC"; 

        include 'config.php';        
        include 'opendb.php';

        // Collects data from database 
        $data = mysql_query($mysqlStatment)
            or die('Error retrieving data from the database. '. $mysqlStatment);

//        $playerName = "";
//        $totPoints = 0.00;
//        $TB1value = 0.00;
//        $TB2value = 0.00;
//        $n = 1;
        $arr = array();
        
        while($info = mysql_fetch_array( $data )) 
        {            
//            $playerName = $info["Name"];
//            $totPoints = $info["Points"];
//            $TB1value = $info["TB1"];
//            $TB2value = $info["TB2"];
            $arr[] = $info;
        }
        
       //close the db
        include 'closedb.php';
        
        echo $json_response = json_encode($arr);
        
?>

