<%@ page language="java" import="java.util.*" import="java.text.SimpleDateFormat"%>

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN">
<html>
  <head>
    <title></title>
</head>
<body leftmargin="0" marginwidth="0" topmargin="2" rightmargin="0" bottommargin="0" marginheight="0">
<table width="100%"  border="0" cellspacing="0" cellpadding="0">
	<tr>
		<td align="center" width="200" valign="top"><font size="2"><b>Today's Date: <br>

<% 	
	
	Locale locale = Locale.ENGLISH;
	SimpleDateFormat sdf = new SimpleDateFormat("EEEE MMMM dd, yyyy", locale);
	TimeZone tz = TimeZone.getTimeZone("America/New_York");
	sdf.setTimeZone(tz);
	java.util.Date today = new java.util.Date();
	String strDateNow = sdf.format(today);
	
%>  

<%= strDateNow %></b></font></td>
		<td align="center"><img alt="" src="images/logo.gif" border="0"></td>
<!-- <td width="62"><img src="images/headerBack.gif" border="0"></td>  -->		
		<td width="62">&nbsp;</td>
	</tr>
</table>
</body>
</html>
