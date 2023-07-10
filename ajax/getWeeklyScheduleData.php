<?php		
        $mysqlStatment = "SELECT Team_Name_Full, Team_Name_Abbr FROM LFFP_Teams order by Team_Name_Full";		
        $fullNm = "";
        $abbrNm = "";
        $fullString = "";
        $teamsV = array();

        include 'config.php';
        include 'opendb.php';
        // Collects data from database 
        $data = mysql_query($mysqlStatment)
            or die('Error retrieving data from the database. '. $mysqlStatment);

        while($info = mysql_fetch_array( $data )) 
        {
            $fullNm = $info["Team_Name_Full"];
            $abbrNm  = $info["Team_Name_Abbr"];
            $fullString = $fullNm . "#" . $abbrNm;
            array_push($teamsV,$fullString); 
        }
        //close the db
       include 'closedb.php';
       
       echo $json_response = json_encode($teamsV);
?>