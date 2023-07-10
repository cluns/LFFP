<%@ page language="java"
import="java.sql.*"
import="java.util.*"
import="LFFPObjects.*"
import="java.text.SimpleDateFormat"  %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN">
<%
      	int weekNumber = Integer.parseInt(request.getParameter("WeekNo"));
		String name = request.getParameter("player"); 
      	
      	//LFFPPick entry = new LFFPPick();
      	LFFPPickNew entry;
      	Vector picks = null;
      	String strDateNow = "";

      	//entry.checkForExisting(weekNumber,name);
      	//boolean existing = entry.getExistingInd();
      	boolean existing = false;
      	String mysqlStatment = "";
      	String errMsg = "";
      	String title = "";
      	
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
			
			mysqlStatment = "select name from Weekly_Picks" + 
            " where week_Num = " + weekNumber  + " AND Name = '" + name + "'";
			rs = stmt.executeQuery(mysqlStatment); 
			
			while(rs.next())
			{
				existing = true;
			}

		}
	    catch (SQLException se)
	    {
			errMsg = "SQL Error....";
			title = "Submit Failed";	   	   	
	   	   	out.println(mysqlStatment);
			out.println(se.toString());     
		}		
		catch(Exception e)
		{
			errMsg = "Error....";
			title = "Submit Failed";
			out.println(mysqlStatment);
			out.println(e.toString());
		}
		finally
		{
        	if (rs != null) rs.close();
        	if (stmt != null) stmt.close();
		}			
      	String ptsName = "";
      	int points = 0;
      	String strPoints = "";
      	
      	if(existing) //Picks already have been submitted
		{
			errMsg = "Picks have already been submitted for " + name + " this week. Please contact the "+
			"Commissioner if you wish to make a change."; 
			title = "Submit Failed";
		}
		else
		{
			picks = new Vector();
			Locale locale = Locale.ENGLISH;
			SimpleDateFormat sdf = new SimpleDateFormat("EEEE MMMM dd, yyyy KK:mm aa",locale);
			java.util.Date today = new java.util.Date();
			TimeZone tz = TimeZone.getTimeZone("America/New_York");
			sdf.setTimeZone(tz);		
			//today.setHours(today.getHours());
			strDateNow = sdf.format(today);
			int j = strDateNow.indexOf(":");
			String hour = strDateNow.substring(j-2,j);
			if(hour.equals("00"))
			{
				hour = "12";
			}
			strDateNow = strDateNow.substring(0,j-2) + hour + strDateNow.substring(j) + " EST";
	
			int numberGames = Integer.parseInt(request.getParameter("totalGames"));		
			for (int i=1; i<=numberGames;i++)
			{
				entry = new LFFPPickNew();
				entry.setWeekNum(weekNumber);
				entry.setName(name);
				entry.setGameNum(i);
				entry.setPick(request.getParameter("game"+i));
				ptsName = "points" + i;
				strPoints  = request.getParameter(ptsName);
				points = Integer.parseInt(strPoints);
				entry.setPoints(points);
				entry.setSubmitDate(strDateNow);
				picks.addElement(entry); //add entry to vector
				//insert the pick into the database
				entry.insertPick(LFFPCon);
				if(entry.getError())
				{
					errMsg = "There was an error while submitting your picks.  Please contact the "+
			        "Commissioner.";
			        title = "Submit Failed";
				}
				else
				{
					title = "Successful Submission";
				}
			}
		}
		LFFPCon.close();	
%>

<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=windows-1252">
<title><%= title %> </title>
</head>

<body>

<% 
if(errMsg.equals(""))   //Successful submission
{
%>
  <p><b><i>Congratulations</i></b>, your picks have been successfully submitted.&nbsp; 
	Here&nbsp; is a confirmation of your picks if you wish to print them.</p>
	<p>Good luck this week!</p>
	<p>The Commish</p>
	<hr>
	<p>Entrant Name: <font color="#FF0000"><b><%= name %></b></font></p>
	<p>Week Number: <font color="#FF0000"><b><%= weekNumber %></b></font></p>
  <table border="1">
    <tr> 
      <%
      	for (int i=0; i<picks.size();i++)
		{
			entry = (LFFPPickNew)picks.elementAt(i);
			//entry.insertPick();
	  %>		
      <td><font size="2"><%= entry.getPick() %> <%= entry.getPoints() %> </font></td>
      <%
      	}
      %>

    </tr>
  </table>
  <br>
  <hr>
  	<p><b>Your entry was submitted with a Date/Time stamp of: <font color="#ff0000"><%= strDateNow %></font></i></b></p>
	<p><b><i>Note: You can use the &quot;back&quot; button on your browser to enter 
	another set of picks if you wish.</i></b></p>
	
<%
}
else   //Failure Message.
{
%>
<p align="center"><b><i>ERROR</i></b>. </p>
<p align="left"><b><%= errMsg %></b></p>
<%
}
%>
</body>
</html>