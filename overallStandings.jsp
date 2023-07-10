<%@ page language="java"
import="java.sql.*"
import="java.util.*" %>

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=windows-1252">
<title>LFFP Overall Standings</title>
</head>
<body>
      <table border="0" cellpadding="2" width="351">
        <tr>
        	<td colspan="3" align="left"><b><u>Overall Standings</u></b></td>
        	<td width="34" align="right"><b><u>TB1</u></b></td>
        	<td width="49" align="right"><b><u>TB2</u></b></td>
        </tr>
<%
		String mysqlStatment = "";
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
			
			mysqlStatment = "SELECT Name, Points, TB1, TB2 FROM LFFP_Overall_Standings " +
							"ORDER BY Points DESC , TB1 DESC , TB2 DESC"; 
									
			rs = stmt.executeQuery(mysqlStatment); 

			String playerName = "";
			double totPoints = 0.00;
			double TB1value = 0.00;
			double TB2value = 0.00;
			int n = 1;
			while(rs.next())
			{
				//repeatInt = n;
				playerName = rs.getString("Name");
				totPoints = rs.getDouble("Points");
				TB1value = rs.getDouble("TB1");
				TB2value = rs.getDouble("TB2");			
%>
		        <tr> 
		          <td width="46"><b><%= n %></b></td>
		          <td width="108"><b><%= playerName %></b></td>
		          <td width="91"><b><%= totPoints %></b></td>
		          <td width="34"><div align="right"><b><%= TB1value %></b></div></td>
		          <td width="49"><div align="right"><b><%= TB2value %></b></div></td>
		        </tr>
<%
				n++;
			}			
      	}
      	catch (SQLException se)
       	{
    	   	System.out.println(mysqlStatment);
			System.out.println(se.toString());     
		}
      	catch(Exception e)
		{
			System.out.println(e.toString());
		}
		finally
		{
	        if (rs != null) rs.close();
	        if (stmt != null) stmt.close();
	        LFFPCon.close();
	    }		
%>  
      </table>
  </body>

</html>