<%@ page language="java"
import="java.sql.*"
import="java.util.*" 
import="LFFPObjects.*"
%>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN">

<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=windows-1252">
<title>Picks Summary</title>
</head>
<body>
<%
String weekNumber = request.getParameter("WeekNumber");
String userName = (String)session.getAttribute("UserName");

if(weekNumber == null || weekNumber.equalsIgnoreCase("empty"))
{
%>
<p>
</p><p> 
<br><font size="4" face="Trebuchet MS"><strong>
MISSING WEEK NUMBER SELECTION. 
</strong></font>
</body>
</html>
<%
}
else
{
	if(userName == null)
	{
%>
<p>
</p><p> 
<br><font size="4" face="Trebuchet MS"><strong>
YOU MUST BE LOGGED INTO THE APPLICATION TO VIEW THE SUMMARIES. 
</strong></font>
</body>
</html>
<%
	}
	else
	{
		String mysqlStatment = "";
		Connection LFFPCon = null;
		ResultSet rs = null;
		Statement stmt = null;	
		boolean match = false;
		String name = "";
		try
		{
			//ConnectLFFP.SetLFFPConnection();
			
			Class.forName ("com.mysql.jdbc.Driver").newInstance ();
			String user = "LFFP";
        	String password = "Whitesox12";
        	String url = "jdbc:mysql://10.6.166.43:3306/LFFP";
			LFFPCon = DriverManager.getConnection(url, user, password);
			stmt = (LFFPCon).createStatement();
		
			mysqlStatment = "SELECT Name FROM Weekly_Picks where week_num = " +
			   Integer.parseInt(weekNumber) + " group by name";
			rs = stmt.executeQuery(mysqlStatment);
			while(rs.next())
			{
				name = rs.getString("Name");
				if(name.equals(userName))
				{
					match = true;
					rs.last();
				}
			}
			//rs.close(); 		
			
			if(!match) //NO MATCH
			{
%>
<p>
</p><p> 
<br><font size="4" face="Trebuchet MS"><strong>
YOU MUST SUBMIT YOUR PICKS BEFORE VIEWING THE SUMMARIES. 
</strong></font>
</body>
</html>
<%				
			}
			else
			{ //Show the Summary				
%>
	<p><b><font size="4">Summary of picks entered for week <%= weekNumber %></font></b></p>
  <table border="1" cellpadding="2">
    <tr> 
<%
				mysqlStatment = "SELECT name, game_num, pick, points FROM Weekly_Picks where week_num = " +
				   Integer.parseInt(weekNumber) + " order by name, game_num";
				rs = stmt.executeQuery(mysqlStatment); 
				String playerName = "";
				String playerNameSave = "";
				int i = 1;
				while(rs.next())
				{
					if (i == 1)  //First Row..
					{
						playerName = rs.getString("Name");
						playerNameSave = playerName;
%>
					<td><font size="2"><%= playerName %></font></td>
					<td><font size="2"><%= rs.getString("Pick") %>  <%= rs.getInt("Points") %></font></td>
<%
						i++;
					}
					else
					{
					
						playerName = rs.getString("Name");
						if(!playerName.equals(playerNameSave))  //New Name, start new row...
						{
							playerNameSave = playerName;
%>
						</tr>
						<tr>
		
							<td><font size="2"><%= playerName %></font></td>
							<td><font size="2"><%= rs.getString("Pick") %>  <%= rs.getInt("Points") %></font></td>
<%
						}
						else
						{
%>
						<td><font size="2"><%= rs.getString("Pick") %>  <%= rs.getInt("Points") %></font></td>
<%
						}
					}
				}
			}	
      	}
	    catch (SQLException se)
	    {
	   	   	out.println(mysqlStatment);
			out.println(se.toString());     
		}      	
		catch(Exception e)
		{
			out.println(mysqlStatment);
			out.println(e.toString());
		}
		finally
		{
        	if (rs != null) rs.close();
        	if (stmt != null) stmt.close();
			LFFPCon.close();	
		}
	}
%>
   </tr>
  </table>
</body>
</html>
<%
} 
%>