<?php
    $mysqlStatment = "Select Name from LFFP_Users order by Name";
    include 'config.php';
    include 'opendb.php';
    // Collects data from database 
    $data = mysql_query($mysqlStatment)
                    or die('Error retrieving data from the database.');

    $players = array();
    // loop through results and put into the $info array 
    while($info = mysql_fetch_array( $data )) 
    {
        array_push($players,$info["Name"]);    
    }
    
    include 'closedb.php';
        
    echo $json_response = json_encode($players);
        
?>

