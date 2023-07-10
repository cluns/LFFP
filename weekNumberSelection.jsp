<%@ page language="java"%>
<html>
  <head>
    <title></title>
  </head> 

<body>

<%
	String formType = request.getParameter("formType");
	String formName = "";
	if(formType != null && formType.equalsIgnoreCase("PickSummary"))
	{
		formName = "pickSummaryForm";
%>
		<form method="post" action="picksSummary.jsp" name="pickSummaryForm" target="mainFrame"> 
<%
	}
	if(formType != null && formType.equalsIgnoreCase("WeeklyStandings"))
	{
		formName = "weeklyTotalsForm";
%>
			<form method="post" action="weeklyTotals.jsp" name="weeklyTotalsForm" target="mainFrame">
<%
	}
	if(formType != null && formType.equalsIgnoreCase("pickSheet"))
	{
		formName = "WeekSelectionForm";
%>				
			<form method="post" action="pickSheet.jsp" name="WeekSelectionForm" target="mainFrame">
<%
	}
	if(formType != null && formType.equalsIgnoreCase("udpateWeeklyWinners"))
	{
		formName = 	"updateWeeklyWinnersForm";
%>
			<form method="post" action="/lffp/admin/updateWeeklyWinners.jsp" name="updateWeeklyWinnersForm" target="mainFrame">		
<%	
	}
%>

<table width="50%" border="0" bgcolor="#ffffff">
<tr>
<td><br><strong>Select the week number:&nbsp;</strong>   
	<select name="WeekNumber" onchange="javascript:<%= formName %>.submit()"> 
		<option value="empty">---------</option> 
		<option value="1">1</option> 
		<option value="2">2</option> 
		<option value="3">3</option> 
		<option value="4">4</option> 
		<option value="5">5</option> 
		<option value="6">6</option> 
		<option value="7">7</option> 
		<option value="8">8</option> 
		<option value="9">9</option> 
		<option value="10">10</option> 
		<option value="11">11</option> 
		<option value="12">12</option> 
		<option value="13">13</option> 
		<option value="14">14</option> 
		<option value="15">15</option> 
		<option value="16">16</option> 
		<option value="17">17</option></select></td>
</tr>
</table>
<table width="50%" border="0" bgcolor="#ffffff">
	<tr>
		<td><hr size="2" color="Dark Blue"></td>
	</tr>
</table>
</form>
</body>
</html>
