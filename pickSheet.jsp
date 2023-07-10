<%@ page language="java"
import="java.sql.*"
import="java.util.*" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN">
<% 
	String weekNumber = request.getParameter("WeekNumber");
	String mysqlStatment = "";
	String playerName = "";
	String gameNum = "";
	String team1Full ="";
	String team1Abbr = "";
	String team2Full ="";
	String team2Abbr = "";
	String team1Str = "";
	String team2Str ="";
	String dayInd = "";
	String dayIndSave = "";
	String vectorStrValue = "";
	int totalGames = 0;
	int totalPoints = 0;
	Vector players = new Vector();
	Vector teams = new Vector();
%>
<html>
<head>
<title>New LFFP Week <%= weekNumber %> Picksheet</title>

<script language="JavaScript" src="javascript/validate.js">
</script>
</head>
<body  text="#000000">
<%
//out.println("from session, user name:  " + (String)session.getAttribute("UserName"));
if(weekNumber == null || weekNumber.equalsIgnoreCase("empty"))
{
%>
MISSING WEEK NUMBER SELECTION. 
</body>
</html>
<%
}
else
{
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
		//Connection conn = (Connection)session.getAttribute("Connection");

		//Get PlayerNames
		mysqlStatment = "Select Name from LFFP_Users order by Name";
		rs = stmt.executeQuery(mysqlStatment); 
	
		while(rs.next())
		{
			players.addElement(rs.getString("Name"));
		}
		//rs.close();
		
		//Get TEAM Names and Day Indicator and total games count
		mysqlStatment = "Select Game_Num, Team1, Team2, Day_Ind from LFFP_Weekly_Schedule" +
		" where Week_Num = " + Integer.parseInt(weekNumber) + " order by Game_Num";
		rs = stmt.executeQuery(mysqlStatment); 

		while(rs.next())
		{
			gameNum = String.valueOf(rs.getInt("Game_Num"));
			team1Str = rs.getString("Team1");
			team2Str = rs.getString("Team2");
			dayInd = rs.getString("Day_Ind");
			
			teams.addElement(gameNum + "#" + team1Str + "#" + team2Str +"#" + dayInd);

			totalGames++;
		}
		
		//Get Total Points Value
		mysqlStatment = "Select Total_Points from LFFP_Validation" +
		" where Total_Games = " + totalGames;
		rs = stmt.executeQuery(mysqlStatment); 

		while(rs.next())
		{
			totalPoints = rs.getInt("Total_Points");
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

%>

<form name="pickSheet" action="submitResults.jsp" onsubmit="return validate(document.pickSheet)">
  
    <input type="hidden" name="WeekNo" value="<%= weekNumber %>">
  <table width="60%" border="0">
  <tr>
  <td>
  <table align="left" width="100%" border="0">
    <tr>
      <td width="50%"><b><font color="red">Week #<%= weekNumber %></font></b>&nbsp;&nbsp;(<%= totalGames %> Games)</td>
      <td width="50%"> 
        <div align="right"><b>Player Name: </b>
          <select name="player">
            <option value="empty" selected>----------</option>
<%				
				for(int i=0;i<players.size();i++)
				{
%>
            		<option value="<%= players.elementAt(i) %>"><%= players.elementAt(i) %></option>
<%	
				}
%>
          </select>
        </div>
      </td>
    </tr>
  </table>
  </td>
  </tr>
  <tr>
  <td>

  <table align="left" width="100%" border="0" bgcolor="#CCCCCC">
<%
	for(int m=0; m < teams.size(); m++)
	{		
		StringTokenizer st = new StringTokenizer((String)teams.elementAt(m), "#");
        while(st.hasMoreTokens())
        {
            gameNum = st.nextToken();
            team1Full = st.nextToken();
            team1Abbr = st.nextToken();
            team2Full = st.nextToken();
            team2Abbr = st.nextToken();
            dayInd = st.nextToken();
        }
       	
       	if(!dayInd.equals(dayIndSave))
       	{  	//Include Day Row Header
%>
    	<tr bgcolor="#FFFFFF" bordercolor="#FFFFFF"> 
      		<td colspan="4"><font size="2" color="#000000"><b><%= dayInd %></b></font></td>
    	</tr>
	    <tr> 
	      <td width="37%"> <font size="2"> 
	        <input type="radio" name="game<%= gameNum %>" value="<%= team1Abbr %>" style="font-weight: 700"><b>
	        <%= team1Full %></b></font></td>
	      <td width="17%"> 
	        <div align="left"><b><font size="2">AT</font></b></div>
	      </td>
	      <td width="37%"> <font size="2"> 
	        <input type="radio" name="game<%= gameNum %>" value="<%= team2Abbr %>" style="font-weight: 700"><b>
	        <%= team2Full %> </b> </font></td>
	      <td width="14%"> <font size="2"> 
	        <input type="text" maxlength="2" name="points<%= gameNum %>" size="2">
	        </font></td>
	    </tr>             	
<%
		}
        else
        { //display game selection row....
%>
	    <tr> 
	      <td width="37%"> <font size="2"> 
	        <input type="radio" name="game<%= gameNum %>" value="<%= team1Abbr %>" style="font-weight: 700"><b>
	        <%= team1Full %></b></font></td>
	      <td width="17%"> 
	        <div align="left"><b><font size="2">AT</font></b></div>
	      </td>
	      <td width="37%"> <font size="2"> 
	        <input type="radio" name="game<%= gameNum %>" value="<%= team2Abbr %>" style="font-weight: 700"><b>
	        <%= team2Full %> </b> </font></td>
	      <td width="14%"> <font size="2"> 
	        <input type="text" maxlength="2" name="points<%= gameNum %>" size="2">
	        </font></td>
	    </tr>        
<%
        }
        dayIndSave = dayInd;
	}
%>
    	<tr bgcolor="#FFFFFF" bordercolor="#FFFFFF"> 
      		<td colspan="4"><font size="2" color="Red">Please DO NOT "Double" click the submit button.</font></td>
    	</tr>
	    <tr> 
	      <td width="37%"> <font size="2"> 
	        <input type="submit" name="Submit" value="Submit Weekly Picks" style="font-weight: bold">
	        </font></td>
	      <td width="17%"> 
	        <div align="left"></div>
	      </td>
	      <td width="37%" align="center"> <font size="2"> 
	        <input type="reset" name="Reset" value="Reset Values" style="font-weight: bold">
	        </font></td>
	      <td width="14%">&nbsp;</td>
	    </tr>
	  </table>
	  </td>
	  </tr></table>
	  
  	<p> 
    <input type="hidden" name="totalPoints" value="<%= String.valueOf(totalPoints) %>">
    <input type="hidden" name="totalGames" value= "<%= String.valueOf(totalGames) %>">
  </p>
</form>
</body>
</html>
<%
} 
%>