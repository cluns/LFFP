<?php
	$formType = $_POST["formType"];
	$formName = "";
	if($formType != null && $formType == "PickSummary")
	{
		$formName = "pickSummaryForm";
		echo '<form method="post" action="picksSummary_NEW.php" name="pickSummaryForm">'; 
	}
	if($formType != null && $formType == "WeeklyStandings")
	{
		$formName = "weeklyTotalsForm";
		echo '<form method="post" action="weeklyTotals_NEW.php" name="weeklyTotalsForm">';
	}
	if($formType != null && $formType== "pickSheet")
	{
		$formName = "WeekSelectionForm";
		echo '<form method="post" action="pickSheet_NEW.php" name="WeekSelectionForm">';
	}
	if($formType != null && $formType == "udpateWeeklyWinners")
	{
		$formName = "updateWeeklyWinnersForm";
		echo '<form method="post" action="updateWeeklyWinners.php" name="updateWeeklyWinnersForm">';		
	}
?>

<table align="center" width="50%" border="0">
<tr>
<td align="center">Select the week number:&nbsp;   
	<?php echo '<select name="WeekNumber" onchange="javascript:'.$formName.'.submit()">'; ?> 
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
		<option value="17">17</option>
        <option value="18">18</option></select></td>
</tr>
</table>
<table  align="center" width="50%" border="0">
	<tr>
		<td><hr size="2" color="#8B4500"></td>
	</tr>
</table>
</form>