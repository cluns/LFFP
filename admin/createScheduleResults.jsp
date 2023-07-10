<%@ page language="java"
import="java.sql.*"
import="java.util.*" %>

<%
		int weekNumber = Integer.parseInt(request.getParameter("weekNumber"));
		int numberGames = Integer.parseInt(request.getParameter("numGames"));
      	int gameNumber = 0;
      	String team1Nm = "";
      	String team2Nm = "";
      	String dayInd = "";
      	int rowsUpdated = 0;
      	String updateType = "";
      	
      	String mysqlStatment = "";
      	boolean existing = false;
      	String errMsg = "";
      	String title = "";
      	
		Connection LFFPCon = null;
	    Statement stmt = null;
	    ResultSet rs = null;
	    
		try
		{
			//ConnectLFFP.SetLFFPConnection();
			Class.forName ("com.mysql.jdbc.Driver").newInstance ();
			String user = "LFFP";
        	String password = "Whitesox12";
        	String url = "jdbc:mysql://10.6.166.43:3306/LFFP";
			LFFPCon = DriverManager.getConnection(url, user, password);
			stmt = (LFFPCon).createStatement();
		
			mysqlStatment = "select Week_Num from LFFP_Weekly_Schedule" + 
            " where Week_Num = " + weekNumber;
			rs = stmt.executeQuery(mysqlStatment); 
			
			while(rs.next())
			{
				existing = true;
				rs.last();
			}
			
			for(int i=1;i<=numberGames;i++)
	      	{
	       		//weekNumber = String.valueOf(weekNumber);
	       		gameNumber = i;
	      		team1Nm = request.getParameter("game"+i+"team1");
	      		team2Nm = request.getParameter("game"+i+"team2");
	      		dayInd = request.getParameter("day"+i);

				if(existing)
				{//Do Update
					mysqlStatment = "update LFFP_Weekly_Schedule" + 
		            " set Team1 = '" + team1Nm + "', Team2 = '" + team2Nm + "'," +
		            " Day_Ind = '" + dayInd + "' where Week_Num = " + weekNumber + 
		            " and Game_Num = " + gameNumber;

					rowsUpdated = stmt.executeUpdate(mysqlStatment);
					
					updateType = "TABLE UPDATE Successfull.";
				}
				else
				{//Do Insert
			       	mysqlStatment =
			             "insert into LFFP_Weekly_Schedule" + 
			             " values (" +
			               weekNumber   + "," +
			               gameNumber + ",'" +
			               team1Nm + "','" +
			               team2Nm + "','" +
			               dayInd + "')";
			        rowsUpdated = stmt.executeUpdate(mysqlStatment);
			        
			        updateType = "TABLE INSERT Successfull.";
				}	      		
	      	}

			title = "Week Number " + weekNumber +" Schedule";

			//stmt.close();
			//ConnectLFFP.CloseLFFPConnection();
      	}
      	catch (SQLException se)
       	{
    	   	errMsg = "Insert or Update Failed...";
    	   	title = "Failure";
    	   	out.println(mysqlStatment);
			out.println(se.toString());     
		}
      	catch(Exception e)
		{
			errMsg = "Insert or Update Failed...";
    	   	title = "Failure";
			out.println(e.toString());
		}
		finally
		{
	        if (rs != null) rs.close();
	        if (stmt != null) stmt.close();
	        LFFPCon.close();
	    }
%>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=windows-1252">
<title><%= title %></title>
</head>

<body>
<table width="67%" border="0">
  <tr>
  <td>
<%
if(title.equals("Failure"))
{
%>
Submission FAILED.
<%
}
else
{
%>
<%= updateType %>
<%
}
%>
</td></tr></table>

</body>

</html>