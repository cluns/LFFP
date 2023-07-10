<?php 
    $_POST = json_decode(file_get_contents('php://input'),true);
    $arr = array();
    $formArray = $_POST;
    
    $namesV = array();
    $mysqlStatment = "";
    $rowsUpdated = 0;
    $playerNm = "";
    $err = false;
    $resultMessage = "";
    $i = 0;
    $points = 0;
    $tb1 = 0;
    $tb2 = 0;
    $year = "";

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
        $points = $formArray[$i]['points'];
        $tb1 = $formArray[$i]['tb1'];
        $tb2 = $formArray[$i]['tb2'];
        $year = $formArray[$i]['year'];        
        
        $mysqlStatment = "update LFFP_Overall_Standings " .
        "set Points = " . number_format($points,1) . ", " .
        "TB1 =  " . number_format($tb1,1) . ", " .
        "TB2 =  " . str_replace(',','',$tb2) . ", " .
        "year =  " . $year . 
        " where name = '" . $playerNm . "'";
        
//        $fieldKey = str_replace(' ', '', $playerNm);
//        $fieldKey = str_replace('.', '', $fieldKey);
//        
//        //set values of the LFFP_Overall_Standings and update the table
//        $mysqlStatment = "update LFFP_Overall_Standings " .
//        "set Points = " . number_format($_POST['points'.$fieldKey],1) . ", " .
//        "TB1 =  " . number_format($_POST['TB1'.$fieldKey],1) . ", " .
//        "TB2 =  " . str_replace(',','',$_POST['TB2'.$fieldKey]) . ", " .
//        "year =  " . $_POST["year"] . 
//        " where name = '" . $playerNm . "'";

        $data = mysql_query($mysqlStatment)
                    or die('Error Updating data into the database. '. $mysqlStatment);
        
        $i++;
    }
    //close the db
    include 'closedb.php';
    
    if($err)
    {
        $resultMessage = "Error.  Try Again.";
    }
    else
    {
        $resultMessage = "Successful Update";
    }
    
    array_push($arr,$resultMessage);    
    echo $json_response = json_encode($arr);
?>

