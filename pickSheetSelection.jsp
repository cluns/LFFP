<SCRIPT language="JavaScript">
function submitform()
{
  document.WeekSelectionForm.submit();
}
</SCRIPT>

<form method="post" action="pickSheet.jsp" name="WeekSelectionForm"> 
<table width="100%" border="0" bgcolor="#ffffff">
<tr>

<td><br><div align="center"><strong>Select the week number:&nbsp;</strong>   
	<select name="WeekNumber" onchange="submitform()"> 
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
		<option value="17">17</option></select></div></td>
</tr>
</table>
</form> 
<hr width="50%" size="2" color="Dark Blue"> 


