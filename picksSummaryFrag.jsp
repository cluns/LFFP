<%@ page language="java"
import="java.sql.*"
import="java.util.*" 
import="LFFPObjects.*"
%>
<%
String weekNumber = request.getParameter("WeekNumber");
String userName = (String)session.getAttribute("UserName");

if(weekNumber == null || weekNumber.equalsIgnoreCase("empty"))
{
%>
<p>MISSING WEEK NUMBER SELECTION.</p> 
<%
}
else
{
	if(userName == null)
	{
%>
<p>YOU MUST BE LOGGED INTO THE APPLICATION TO VIEW THE SUMMARIES. </p>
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
<p>YOU MUST SUBMIT YOUR PICKS BEFORE VIEWING THE SUMMARIES. </p>
<%				
			}
			else
			{ //Show the Summary				
%>
	<p>Summary of picks entered for week <%= weekNumber %></p>
	<br />
  <table class="lookup">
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
					<td><%= playerName %></td>
					<td><%= rs.getString("Pick") %>  <%= rs.getInt("Points") %></td>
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
		
							<td><%= playerName %></td>
							<td><%= rs.getString("Pick") %>  <%= rs.getInt("Points") %></td>
<%
						}
						else
						{
%>
						<td><%= rs.getString("Pick") %>  <%= rs.getInt("Points") %></td>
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
<%
} 
%>