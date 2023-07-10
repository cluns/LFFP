<%@ page language="java"
import="java.sql.*"
import="java.util.*" %>

<%
String role = (String)session.getAttribute("UserRole");

if(role != null && role.equalsIgnoreCase("Admin"))
{
%>
	
<p>Please select the function you wish to perform: </p>
<br />
	    	<a href="createWeeklySchedule.jsp" target="_self"><img border="0" alt="Create Weekly Schedule" src="images/createWeeklySchedule_button.gif"></a> 
	     
	    <form name="updateWeeklyWinnersForm" action="weekNumberSelection-NEW.jsp" method="post"> 
	       	<input type="image"  alt="Update Weekly Winners" name="updateWeeklyWinnersSubmit" src="images/updateWeeklyScores_button.gif" border="0">
	    	<input type="hidden" value="udpateWeeklyWinners" name="formType">
	    </form> 
	    	<a href="updateOverallStandings.jsp"><img border="0" alt="Update Overall Standings" src="images/updateOverallStandings_button.gif"></a> 
<%
}
else
{
%>
	 Sorry, you do not have sufficient access rights to use this link.
	
<%
}
%>