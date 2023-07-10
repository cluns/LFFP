<?php
    
    class OverallStandingsInfo{       
        var $fieldKey;
        var $points;
        var $tb1;
        var $tb2;
        var $year;

        function OverallStandingsInfo($fieldKey,$points,$tb1,$tb2,$year) 
        {            
            $this->fieldKey = $fieldKey;
            $this->points = $points;
            $this->tb1 = $tb1;
            $this->tb2 = $tb2;
            $this->year = $year;
        }   
    }

    $totalPointsV = array();
    $mysqlStatment = "";
    $year = 0;
    $fieldKey = "";
    $points = 0;
    $tb1 = 0;
    $tb2 = 0;

    $arr = array();
    $standingsInfoArray = array();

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
        $points = number_format($info["Points"],1); 
        $tb1 = number_format($info["TB1"],1); 
        $tb2 = number_format($totalPointsV[$i],1); 
        $year = $info["Year"];
        
        $standingsInfo = new OverallStandingsInfo($fieldKey,$points,$tb1,$tb2,$year);
        array_push($standingsInfoArray,$standingsInfo);
        
        $i++;
    }

    //close the db
    include 'closedb.php';

    array_push($arr,$standingsInfoArray);    
    echo $json_response = json_encode($arr);
?>
