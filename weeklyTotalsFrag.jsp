<%@ page language="java"
import="java.sql.*"
import="java.util.*" %>

<%
String weekNumber = request.getParameter("WeekNumber");
String userName = (String)session.getAttribute("UserName");

if(weekNumber == null || weekNumber.equalsIgnoreCase("empty"))
{
%>
MISSING WEEK NUMBER SELECTION. 
<%
}
else
{
   	String mysqlStatment = "";
   	String lastUpdated = "";
   	Connection LFFPCon = null;
	ResultSet rs = null;
	Statement stmt = null;	      	

	try
	{
		//ConnectLFFP.SetLFFPConnection();
		
		Class.forName ("com.mysql.jdbc.Driver").newInstance ();
		String user = "LFFP";
       	String password = "Whitesox12";
       	String url = "jdbc:mysql://10.6.166.43:3306/LFFP";
		LFFPCon = DriverManager.getConnection(url, user, password);
		stmt = (LFFPCon).createStatement();

		mysqlStatment = "select Last_Update from LFFP_Weekly_Totals" + 
           " where Week_Num = " + Integer.parseInt(weekNumber);

		rs = stmt.executeQuery(mysqlStatment);
		while(rs.next())
		{
			lastUpdated = rs.getString("Last_Update");
			rs.last();
		}
		//rs.close();
					
%>


<table width="80%" border="0" cellspacing="2" cellpadding="2">
      <tr>
        
    <td colspan="2"> 
      <p><b> <font color="#0000FF" size="2" face="Georgia, Times New Roman, Times, serif"> 
        Week #<%= weekNumber %> Standings updated as of: <font color="#ff0000"><%= lastUpdated %></font></font></b></p>
		
    </td>
      </tr>
      <tr>
        <td width="37%">
          <b>
            <font size="2" face="Georgia, Times New Roman, Times, serif">
              <u>Sorted by points won</u>
            </font></b>
        </td>
        <td width="63%">
          <b>
            <font size="2" face="Georgia, Times New Roman, Times, serif">
              <u>Sorted by points lost</u>
            </font></b>
        </td>
      </tr>
      <tr>
        
    <td width="37%" valign="top"> 
      <table class="weekly">

<%
		mysqlStatment = "select Name, Total_Wins from LFFP_Weekly_Totals" + 
           " where Week_Num = " + Integer.parseInt(weekNumber) + " order by Total_Wins desc";
		
		rs = stmt.executeQuery(mysqlStatment); 

		String playerName = "";
		double wins = 0.00;
		double winsSave = 0.00;
		int addToN = 0;
		int n = 1;
		while(rs.next())
		{
			//repeatInt = n;
			playerName = rs.getString("Name");
			wins = rs.getDouble("Total_Wins");
			if (wins == winsSave)
			{
				n = n-1 ;
				addToN++;
			}
			else
			{
				n = n + addToN;
				addToN = 0;
				winsSave = wins;
			} 				
%>
        <tr>
          <td><%= n %></td>
          <td><%= playerName %></td>
          <td><%= wins %></td>
        </tr>
<%
			n++;
		}			
		//rs.close();
%>
      </table>
    </td>
        
    <td width="63%" valign="top"> 
      <table class="weekly" >
			
<%
		mysqlStatment = "select Name, Total_Loses from LFFP_Weekly_Totals" + 
           " where Week_Num = " + Integer.parseInt(weekNumber) + " order by Total_Loses";
		
		rs = stmt.executeQuery(mysqlStatment); 
		
		double losses = 0.00;
		double lossesSave = 0.00;
		addToN = 0;
		n = 1;
		while(rs.next())
		{
			playerName = rs.getString("Name");				
			losses = rs.getDouble("Total_Loses");
			
			if (losses == lossesSave)
			{
				n = n-1 ;
				addToN++;
			}
			else
			{
				n = n + addToN;
				addToN = 0;
				lossesSave = losses;
			} 	
%>
        <tr>
          <td><%= n %></td>
          <td><%= playerName %></td>
          <td><%= losses %></td>
        </tr>
<%
			n++;
		}
%>	

      </table>
    </td>
      </tr>
    </table>
    <br />
    <hr align="left" size="2" width="50%" color="#000"/>
    <br />
<%
		if(userName == null)
		{
%>
<p>YOU MUST BE LOGGED INTO THE APPLICATION TO VIEW THE SUMMARIES. </p>
<%
		}
		else
		{
			boolean match = false;
			String name = "";
			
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
				playerName = "";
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
	}
	catch (SQLException se)
	{
	   	out.println(mysqlStatment);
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
} 
%>