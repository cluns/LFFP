<%@ page language="java"
import="java.sql.*"
import="java.util.*" %>

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN">
<html>
  <head>
    <title>Admin Menu Page</title>
  </head>
  <body>
  <p>&nbsp;</p>
  <p>&nbsp;</p>
<%
String role = (String)session.getAttribute("UserRole");

if(role != null && role.equalsIgnoreCase("Admin"))
{
%>
	<font size="4"><em><strong> 
	    Please select the function you wish to perform: </strong></em></font><br>
	    <br>
	    	<a href="createWeeklySchedule.jsp" target="_self"><img border="0" alt="Create Weekly Schedule" src="../images/createWeeklySchedule_button.gif"></a> 
	     
	    <form name="updateWeeklyWinnersForm" action="../weekNumberSelection.jsp" target="mainFrame" method="post"> 
	       	<input type="image"  alt="Update Weekly Winners" name="updateWeeklyWinnersSubmit" src="../images/updateWeeklyScores_button.gif" border="0">
	    	<input type="hidden" value="udpateWeeklyWinners" name="formType">
	    </form> 
	    	<a href="updateOverallStandings.jsp" target="_self"><img border="0" alt="Update Overall Standings" src="../images/updateOverallStandings_button.gif"></a> 
	  </body>
	</html>
<%
}
else
{
%>
	 <font size="4"><b>Sorry, you do not have sufficient access rights to use this button.</b></font>
	 </body>
	 </html>
	
<%
}
%>