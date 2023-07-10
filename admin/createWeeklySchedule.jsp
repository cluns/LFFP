
<%@ page language="java"
import="java.sql.*" 
import="java.util.*" %>

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN">
<html>
<head>
<title>Create Weekly Schedule</title>
<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1">
</head>
<body bgcolor="#E9E9E9" text="#000000">
<table width="67%" border="0">
  <tr>
  <td>
  <p align="center"><b>Admin Screen - Enter Weekly Schedule<br></b></p>

<form name="weeklySchedule" method="post" action="createScheduleResults.jsp" style="">

<%
	Vector teamsV = new Vector();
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
		mysqlStatment = "SELECT Team_Name_Full, Team_Name_Abbr FROM LFFP_Teams order by Team_Name_Full";
		rs = stmt.executeQuery(mysqlStatment);
		String fullNm = "";
		String abbrNm = "";
		String fullString = "";
		
		while(rs.next())
		{
			fullNm = rs.getString("Team_Name_Full");
			abbrNm  = rs.getString("Team_Name_Abbr");
			fullString = fullNm + "#" + abbrNm;
			teamsV.addElement(fullString);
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
 %>


	<p><b>Select the Week:&nbsp; </b><select name="weekNumber">
	<option value="empty">-----</option>
<%
	for(int i=1;i<=18;i++)
	{
 %>
		<option value="<%= i %>"><%= i %></option>
<%
	}
%>
</select>
</p><strong>Select the match-ups:</strong><br>
<font size="2">
<table width="752" border="1" height="56">
<tr>
<td><strong>Game#</strong></td>
<td><strong>Team1&nbsp;</strong></td>
<td>&nbsp;</td>
<td><strong>Team2</strong></td>
<td><strong>Day</strong></td></tr>
<tr>
<%
for(int n=1;n<=16;n++)
{
%>
	<td><%= n %></td>
	<td><select name="game<%= n %>team1">	
	<option value="empty">-----</option>
<%
	//loop through vector of games....
   	String teamFullNm = "";
    String teamAbbrNm = "";
    String inputValue = "";
    
	for(int m=0;m<teamsV.size();m++)
	{
		inputValue = (String)teamsV.elementAt(m);
		StringTokenizer st = new StringTokenizer(inputValue, "#");
        while(st.hasMoreTokens())
        {
            teamFullNm = st.nextToken();
            teamAbbrNm = st.nextToken();
        }
%>	
		<option value="<%= inputValue %>"><%= teamFullNm %></option>
<%
	}
%>
	</select>
	</td>

	<td><b>AT</b></td>
	<td><select name="game<%= n %>team2">	
	<option value="empty">-----</option>
<%
	//loop through vector of games....
	for(int m=0;m<teamsV.size();m++)
	{
		inputValue = (String)teamsV.elementAt(m);
		StringTokenizer st = new StringTokenizer(inputValue, "#");
        while(st.hasMoreTokens())
        {
            teamFullNm = st.nextToken();
            teamAbbrNm = st.nextToken();
        }
%>	
		<option value="<%= inputValue %>"><%= teamFullNm %></option>
<%
	}
%>
	</select>
	</td>
	<td><select name="day<%= n %>">
	<option value="empty">-----</option>
	<option value="WEDNESDAY">WED</option>
	<option value="THURSDAY">THURS</option>
	<option value="FRIDAY">FRI</option>
	<option value="SATURDAY">SAT</option>
	<option value="SUNDAY">SUN</option>
	<option value="MONDAY">MON</option>
	</select>
	</td></tr>
<%
} 
%>
</table>
</font>
<br>Number of Games:&nbsp; <select name="numGames">
<option value="empty">-----</option>
<option value="13">13</option>
<option value="14">14</option>
<option value="15">15</option>
<option value="16">16</option>
</select>
<p> 

        <input type="submit" name="Submit" value="Submit Update" style="font-weight: bold">&nbsp; 
        <input type="reset" name="Reset" value="Reset Values" style="font-weight: bold"></p>
</form>
</td></tr></table>
</body>
</html>