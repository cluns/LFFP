<%@ page language="java"
import="java.sql.*"
import="java.util.*"
%>

<table width="80%" border="0">
  <tr>
  <td>
  <div align="center"><b>Admin Screen - Update Weekly Picks</b></div>
<form name="pickSheet" method="post" action="updateResults_NEW.jsp">
	<input type="hidden" name="year" value="2007">
	<input type="hidden" name="weekNum" value="<%= request.getParameter("WeekNumber") %>">
	<b>Week#:  <%= request.getParameter("WeekNumber") %></b>
	<table border="1" width="90%" id="table1">
<%				

		    Connection LFFPCon = null;
		    Statement stmt = null;
		    ResultSet rs = null;
			String mysqlStatment = "";
			try
			{
				//ConnectLFFP.SetLFFPConnection();
				
				Class.forName ("com.mysql.jdbc.Driver").newInstance ();
				String user = "LFFP";
		       	String password = "Whitesox12";
        		String url = "jdbc:mysql://10.6.166.43:3306/LFFP";
				LFFPCon = DriverManager.getConnection(url, user, password);
				stmt = (LFFPCon).createStatement();
				
				//build hashtable of values that have already been saved to the temp table for the given week.
				mysqlStatment = "select Game_Num, Winner from LFFP_Weekly_Winner_Temp where Week_Num = " + Integer.parseInt(request.getParameter("WeekNumber")) + 
								" order by Game_Num"; 
				rs = stmt.executeQuery(mysqlStatment); 
				Hashtable winners = new Hashtable();
				
				while(rs.next())
				{
					winners.put(rs.getInt("Game_Num"), rs.getString("Winner"));
				}
							
				//retrieve the full set of games
				mysqlStatment = "Select Game_Num, Team1, Team2 from LFFP_Weekly_Schedule " +
				  "where Week_Num = " + Integer.parseInt(request.getParameter("WeekNumber")) + " order by Game_Num;";
				rs = stmt.executeQuery(mysqlStatment); 

				int i = 0;
	 			String fullTeam1 = "";
	 			String fullTeam2 = "";
	 			int delimiter1 = 0;
	 			int delimiter2 = 0;
				while(rs.next())
				{
					fullTeam1 = rs.getString("Team1");
					fullTeam2 = rs.getString("Team2");
					delimiter1 = fullTeam1.indexOf("#") +1;
					delimiter2 = fullTeam2.indexOf("#")+ 1;
					i++;
					if(winners.isEmpty())
					{
		%>
						<tr>
							<td width="107">Game<%= i %> Winner:</td>
							<td width="126"><input type="radio" name="winnerGame<%= i %>" value="<%= fullTeam1.substring(delimiter1) %>"><%= fullTeam1.substring(delimiter1) %></td>
							<td width="103"><input type="radio" name="winnerGame<%= i %>" value="<%= fullTeam2.substring(delimiter2) %>"><%= fullTeam2.substring(delimiter2) %></td>
							<td width="78"><input type="radio" name="winnerGame<%= i %>" value="TIE">TIE
						</tr>
		<%
					}
					else
					{
						if(winners.get(i) != null)
						{
		%>
							<tr>
								<td width="107">Game<%= i %> Winner:</td>
								<td width="126"><input type="radio" name="winnerGame<%= i %>" <%=(winners.get(i).equals(fullTeam1.substring(delimiter1))?"Checked":"")%> value="<%= fullTeam1.substring(delimiter1) %>"><%= fullTeam1.substring(delimiter1) %></td>
								<td width="103"><input type="radio" name="winnerGame<%= i %>" <%=(winners.get(i).equals(fullTeam2.substring(delimiter2))?"Checked":"")%> value="<%= fullTeam2.substring(delimiter2) %>"><%= fullTeam2.substring(delimiter2) %></td>
								<td width="78"><input type="radio" name="winnerGame<%= i %>" <%=(winners.get(i).equals("TIE")?"Checked":"")%> value="TIE">TIE
							</tr>
		<%				
						}
						else
						{
		%>
							<tr>
								<td width="107">Game<%= i %> Winner:</td>
								<td width="126"><input type="radio" name="winnerGame<%= i %>" value="<%= fullTeam1.substring(delimiter1) %>"><%= fullTeam1.substring(delimiter1) %></td>
								<td width="103"><input type="radio" name="winnerGame<%= i %>" value="<%= fullTeam2.substring(delimiter2) %>"><%= fullTeam2.substring(delimiter2) %></td>
								<td width="78"><input type="radio" name="winnerGame<%= i %>" value="TIE">TIE
							</tr>
		<%
						}
					}
				}
			}
	      	catch (SQLException se)
	       	{
				out.println(se.toString());     
			}
			catch(Exception e)
			{
				out.println(e.toString());
			}
			finally
			{
		        if (rs != null) rs.close();
		        if (stmt != null) stmt.close();
		        LFFPCon.close();
			}	

		%>
	</table>
	<p> <font size="2"> 
        <input type="submit" name="Submit" value="Submit Update" style="font-weight: bold">&nbsp; 
        <input type="reset" name="Reset" value="Reset Values" style="font-weight: bold"></font></p>
</form>
</td></tr>
</table>
