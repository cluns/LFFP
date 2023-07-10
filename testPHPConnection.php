<?php

/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */
include 'config.php';
include 'opendb.php';
// Collects data from database 
$data = mysql_query("Select Name from LFFP_Users ". 			
			"ORDER BY Name")
                        or die('Error retrieving data from the database.');
//close the db
include 'closedb.php';
//$indx = 0;
//$imagesVector = array(array());
// loop through resutls and put into the $info array 
while($info = mysql_fetch_array( $data )) 
{
    //$resultsVector = array('name'=>$info['image_name'],'description'=>$info['description'] );    
    echo " <b>Name</b> = " .$info["Name"] . " <br>";
         
}



?>
