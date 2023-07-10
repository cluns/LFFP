<%@ page language="java" import="java.util.*"%>

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN">
<html>
  <head>
    <title></title>
</head>

<body leftmargin="10" marginwidth="0" topmargin="0" rightmargin="0" bottommargin="0" marginheight="0">
	<br>
	<br>
		<a href="lffpLogonPage.jsp" target="mainFrame"><img border="0" alt="Log into LFFP" src="images/logon_button.gif"></a>
	<br>
	<br>
	<form action="weekNumberSelection.jsp" name="picksForm" target="mainFrame" method="post"> 
			<input type="image"  alt="Enter Pick Sheets" name="pickSheetSubmit" src="images/picksheets_button.gif" border="0">
			<input type="hidden" value="pickSheet" name="formType">
	</form>	

	<form action="weekNumberSelection.jsp" name="pickSummary" target="mainFrame" method="post"> 
			<input type="image"  alt="View Weekly Pick Summaries" name="pickSummarySubmit" src="images/picksummaries_button.gif" border="0">
			<input type="hidden" value="PickSummary" name="formType">
	</form>	

	<form action="weekNumberSelection.jsp" name="standingsForm" target="mainFrame" method="post"> 
		<input type="image"  alt="View Weekly Standings" name="standingsSubmit" src="images/standings_button.gif" border="0">
		<input type="hidden" value="WeeklyStandings" name="formType">
	</form>		
	
		<a href="overallStandings.jsp" target="mainFrame"><img border="0" alt="View Overall Standings" src="images/overallStandings_button.gif"></a>
	<br>
	<br>
		<a href="comments.htm" target="mainFrame"><img border="0" alt="View Commissioner Comments" src="images/comments_button.gif"></a>
	<br>
	<br>
		<a href="history.htm" target="mainFrame"><img border="0" alt="View LFFP History" src="images/history_button.gif"></a>
	<br>	
	<br>
		<a href="/lffp/admin/adminMenu.jsp" target="mainFrame"><img border="0" alt="Admin. Menu" src="images/admin_button.gif"></a>
	<br>
	<br>
		<a href="logout.jsp" target="mainFrame"><img border="0" alt="Log Out of LFFP" src="images/logout_button.gif"></a>
	<br>
 </body>
</html>

  