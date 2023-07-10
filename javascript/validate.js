function validate(form)
{
	var validForm;
	validForm = checkFields(form);
	if(validForm)
	{
		alert("Please be patient while the update is submitted to the database. Please do not click the button again."); 
	}

	return validForm;
}

function validateLogin(form)
{
	var isGood;
	isGood = checkLogon(form);
	
	return isGood;
}

function checkLogon(form)
{
	//test for userID
	if(form.userName.value == "empty")
	{
		confirm("Please select a name from the User Name dropdown list.");
		form.userName.focus();
		return (false);
	}
	else{
		if(form.password.value == "")
		{
			confirm("Please enter your password.");
			form.password.focus();
			return (false);
		}
		else
		{
			return (true)
		}
	}	
}

function checkFields(form)
{
	//Test for Player Name.
	if(form.player.value == "empty")
	{
		alert("Please select a player name.");
		form.player.focus();
		return(false);
	}
	
	//Test for point total.
	if(!checkPointTotal(form))
	{
		alert("Please check your numbers.  Your point total must equal " + form.totalPoints.value + ".");
		return(false);
	}
	
	for(m=1; m<=form.totalGames.value; m++)
	{
		//if(form.elements[m].name.substring(0,4) == "game")
		if(m==1)
		{
                    if(!checkGameSelection(form.game1))
                    {
                            alert("Please choose a winner for the " + form.game1[0].value + 
                            " at " + form.game1[1].value + " game.");
                            //alert("You forgot to pick a winner in game number " + m);
                            form.game1[0].focus();
                            return(false);
                    }
                    else
                    {
                        if(!checkPointsEntered(form.points1, form.totalGames.value))
                        {
                            alert("Please enter a value points value for the " + form.game1[0].value + 
                                " at " + form.game1[1].value + " game.  Value must be greater than 0 and less than or equal to " + 
                                form.totalGames.value);
                                form.points1.focus();
                                return(false);
                        }
                    }                        
		}
		if(m==2)
		{
                    if(!checkGameSelection(form.game2))
                    {
                            alert("Please choose a winner for the " + form.game2[0].value + 
                            " at " + form.game2[1].value + " game.");
                            //alert("You forgot to pick a winner in game number " + m);
                            form.game2[0].focus();
                            return(false);
                    }
                    else
                    {
                        if(!checkPointsEntered(form.points2, form.totalGames.value))
                        {
                            alert("Please enter a value points value for the " + form.game2[0].value + 
                                " at " + form.game2[1].value + " game.  Value must be greater than 0 and less than or equal to " + 
                                form.totalGames.value);
                                form.points2.focus();
                                return(false);
                        }
                    }   
		}
		if(m==3)
		{
                    if(!checkGameSelection(form.game3))
                    {
                            alert("Please choose a winner for the " + form.game3[0].value + 
                            " at " + form.game3[1].value + " game.");
                            //alert("You forgot to pick a winner in game number " + m);
                            form.game3[0].focus();
                            return(false);
                    }
                    else
                    {
                        if(!checkPointsEntered(form.points3, form.totalGames.value))
                        {
                            alert("Please enter a value points value for the " + form.game3[0].value + 
                                " at " + form.game3[1].value + " game.  Value must be greater than 0 and less than or equal to " + 
                                form.totalGames.value);
                                form.points3.focus();
                                return(false);
                        }
                    }  
		}
		if(m==4)
		{
                    if(!checkGameSelection(form.game4))
                    {
                            alert("Please choose a winner for the " + form.game4[0].value + 
                            " at " + form.game4[1].value + " game.");
                            //alert("You forgot to pick a winner in game number " + m);
                            form.game4[0].focus();
                            return(false);
                    }
                    else
                    {
                        if(!checkPointsEntered(form.points4, form.totalGames.value))
                        {
                            alert("Please enter a value points value for the " + form.game4[0].value + 
                                " at " + form.game4[1].value + " game.  Value must be greater than 0 and less than or equal to " + 
                                form.totalGames.value);
                                form.points4.focus();
                                return(false);
                        }
                    }  
		}
		if(m==5)
		{
                    if(!checkGameSelection(form.game5))
                    {
                            alert("Please choose a winner for the " + form.game5[0].value + 
                            " at " + form.game5[1].value + " game.");
                            //alert("You forgot to pick a winner in game number " + m);
                            form.game5[0].focus();
                            return(false);
                    }
                    else
                    {
                        if(!checkPointsEntered(form.points5, form.totalGames.value))
                        {
                            alert("Please enter a value points value for the " + form.game5[0].value + 
                                " at " + form.game5[1].value + " game.  Value must be greater than 0 and less than or equal to " + 
                                form.totalGames.value);
                                form.points5.focus();
                                return(false);
                        }
                    }  
		}
		if(m==6)
		{
                    if(!checkGameSelection(form.game6))
                    {
                            alert("Please choose a winner for the " + form.game6[0].value + 
                            " at " + form.game6[1].value + " game.");
                            //alert("You forgot to pick a winner in game number " + m);
                            form.game6[0].focus();
                            return(false);
                    }
                    else
                    {
                        if(!checkPointsEntered(form.points6, form.totalGames.value))
                        {
                            alert("Please enter a value points value for the " + form.game6[0].value + 
                                " at " + form.game6[1].value + " game.  Value must be greater than 0 and less than or equal to " + 
                                form.totalGames.value);
                                form.points6.focus();
                                return(false);
                        }
                    }  
		}
		if(m==7)
		{
                    if(!checkGameSelection(form.game7))
                    {
                            alert("Please choose a winner for the " + form.game7[0].value + 
                            " at " + form.game7[1].value + " game.");
                            //alert("You forgot to pick a winner in game number " + m);
                            form.game7[0].focus();
                            return(false);
                    }
                    else
                    {
                        if(!checkPointsEntered(form.points7, form.totalGames.value))
                        {
                            alert("Please enter a value points value for the " + form.game7[0].value + 
                                " at " + form.game7[1].value + " game.  Value must be greater than 0 and less than or equal to " + 
                                form.totalGames.value);
                                form.points7.focus();
                                return(false);
                        }
                    }  
		}
		if(m==8)
		{
                    if(!checkGameSelection(form.game8))
                    {
                            alert("Please choose a winner for the " + form.game8[0].value + 
                            " at " + form.game8[1].value + " game.");
                            //alert("You forgot to pick a winner in game number " + m);
                            form.game8[0].focus();
                            return(false);
                    }
                    else
                    {
                        if(!checkPointsEntered(form.points8, form.totalGames.value))
                        {
                            alert("Please enter a value points value for the " + form.game8[0].value + 
                                " at " + form.game8[1].value + " game.  Value must be greater than 0 and less than or equal to " + 
                                form.totalGames.value);
                                form.points8.focus();
                                return(false);
                        }
                    }  
		}
		if(m==9)
		{
                    if(!checkGameSelection(form.game9))
                    {
                            alert("Please choose a winner for the " + form.game9[0].value + 
                            " at " + form.game9[1].value + " game.");
                            //alert("You forgot to pick a winner in game number " + m);
                            form.game9[0].focus();
                            return(false);
                    }
                    else
                    {
                        if(!checkPointsEntered(form.points9, form.totalGames.value))
                        {
                            alert("Please enter a value points value for the " + form.game9[0].value + 
                                " at " + form.game9[1].value + " game.  Value must be greater than 0 and less than or equal to " + 
                                form.totalGames.value);
                                form.points9.focus();
                                return(false);
                        }
                    }  
		}
		if(m==10)
		{
                    if(!checkGameSelection(form.game10))
                    {
                            alert("Please choose a winner for the " + form.game10[0].value + 
                            " at " + form.game10[1].value + " game.");
                            //alert("You forgot to pick a winner in game number " + m);
                            form.game10[0].focus();
                            return(false);
                    }
                    else
                    {
                        if(!checkPointsEntered(form.points10, form.totalGames.value))
                        {
                            alert("Please enter a value points value for the " + form.game10[0].value + 
                                " at " + form.game10[1].value + " game.  Value must be greater than 0 and less than or equal to " + 
                                form.totalGames.value);
                                form.points10.focus();
                                return(false);
                        }
                    }  
		}
		if(m==11)
		{
                    if(!checkGameSelection(form.game11))
                    {
                            alert("Please choose a winner for the " + form.game11[0].value + 
                            " at " + form.game11[1].value + " game.");
                            //alert("You forgot to pick a winner in game number " + m);
                            form.game11[0].focus();
                            return(false);
                    }
                    else
                    {
                        if(!checkPointsEntered(form.points11, form.totalGames.value))
                        {
                            alert("Please enter a value points value for the " + form.game11[0].value + 
                                " at " + form.game11[1].value + " game.  Value must be greater than 0 and less than or equal to " + 
                                form.totalGames.value);
                                form.points11.focus();
                                return(false);
                        }
                    }  
		}
		if(m==12)
		{
                    if(!checkGameSelection(form.game12))
                    {
                            alert("Please choose a winner for the " + form.game12[0].value + 
                            " at " + form.game12[1].value + " game.");
                            //alert("You forgot to pick a winner in game number " + m);
                            form.game12[0].focus();
                            return(false);
                    }
                    else
                    {
                        if(!checkPointsEntered(form.points12, form.totalGames.value))
                        {
                            alert("Please enter a value points value for the " + form.game12[0].value + 
                                " at " + form.game12[1].value + " game.  Value must be greater than 0 and less than or equal to " + 
                                form.totalGames.value);
                                form.points12.focus();
                                return(false);
                        }
                    }  
		}
		if(m==13)
		{
                    if(!checkGameSelection(form.game13))
                    {
                            alert("Please choose a winner for the " + form.game13[0].value + 
                            " at " + form.game13[1].value + " game.");
                            //alert("You forgot to pick a winner in game number " + m);
                            form.game13[0].focus();
                            return(false);
                    }
                    else
                    {
                        if(!checkPointsEntered(form.points13, form.totalGames.value))
                        {
                            alert("Please enter a value points value for the " + form.game13[0].value + 
                                " at " + form.game13[1].value + " game.  Value must be greater than 0 and less than or equal to " + 
                                form.totalGames.value);
                                form.points13.focus();
                                return(false);
                        }
                    }  
		}
		if(m==14)
		{
                    if(!checkGameSelection(form.game14))
                    {
                            alert("Please choose a winner for the " + form.game14[0].value + 
                            " at " + form.game14[1].value + " game.");
                            //alert("You forgot to pick a winner in game number " + m);
                            form.game14[0].focus();
                            return(false);
                    }
                    else
                    {
                        if(!checkPointsEntered(form.points14, form.totalGames.value))
                        {
                            alert("Please enter a value points value for the " + form.game14[0].value + 
                                " at " + form.game14[1].value + " game.  Value must be greater than 0 and less than or equal to " + 
                                form.totalGames.value);
                                form.points14.focus();
                                return(false);
                        }
                    }  
		}
		if(m==15)
		{
                    if(!checkGameSelection(form.game15))
                    {
                            alert("Please choose a winner for the " + form.game15[0].value + 
                            " at " + form.game15[1].value + " game.");
                            //alert("You forgot to pick a winner in game number " + m);
                            form.game15[0].focus();
                            return(false);
                    }
                    else
                    {
                        if(!checkPointsEntered(form.points15, form.totalGames.value))
                        {
                            alert("Please enter a value points value for the " + form.game15[0].value + 
                                " at " + form.game15[1].value + " game.  Value must be greater than 0 and less than or equal to " + 
                                form.totalGames.value);
                                form.points15.focus();
                                return(false);
                        }
                    }  
		}
		if(m==16)
		{
                    if(!checkGameSelection(form.game16))
                    {
                            alert("Please choose a winner for the " + form.game16[0].value + 
                            " at " + form.game16[1].value + " game.");
                            //alert("You forgot to pick a winner in game number " + m);
                            form.game16[0].focus();
                            return(false);
                    }
                    else
                    {
                        if(!checkPointsEntered(form.points16, form.totalGames.value))
                        {
                            alert("Please enter a value points value for the " + form.game16[0].value + 
                                " at " + form.game16[1].value + " game.  Value must be greater than 0 and less than or equal to " + 
                                form.totalGames.value);
                                form.points16.focus();
                                return(false);
                        }
                    }  
		}
	}

	return(true);
}

function checkGameSelection(game)
{
	var gameSelected = false;
  	//alert("I'm in the CheckGameSelection method.  Lenght of object is " + game.length);
  	for(i=0; i<game.length;i++)
  	{
		if(game[i].checked)
		{
			gameSelected = true;
		}
	}
	if(!gameSelected)
	{
		return(false);
	}
	else
	{
	   return (true);
  	}
}

function checkPointsEntered(points, totalGames)
{
    if(points > 0 && points <= totalGames)
    {
        return (true);
    }
    else
    {
        return(false);
    }
}

function checkPointTotal(form)
{
  	var total = 0;
  	//alert("I'm in check Point Total Method.");
  	if(form.totalGames.value == 13)
	{
		total = parseInt(form.points1.value) + parseInt(form.points2.value)
		+ parseInt(form.points3.value)+ parseInt(form.points4.value)+ parseInt(form.points5.value)
		+ parseInt(form.points6.value)+ parseInt(form.points7.value)+ parseInt(form.points8.value)
		+ parseInt(form.points9.value)+ parseInt(form.points10.value)+ parseInt(form.points11.value)
		+ parseInt(form.points12.value)+ parseInt(form.points13.value)
	}
  	if(form.totalGames.value == 14)
	{
		total = parseInt(form.points1.value) + parseInt(form.points2.value)
		+ parseInt(form.points3.value)+ parseInt(form.points4.value)+ parseInt(form.points5.value)
		+ parseInt(form.points6.value)+ parseInt(form.points7.value)+ parseInt(form.points8.value)
		+ parseInt(form.points9.value)+ parseInt(form.points10.value)+ parseInt(form.points11.value)
		+ parseInt(form.points12.value)+ parseInt(form.points13.value)+ parseInt(form.points14.value)
	}
  	if(form.totalGames.value == 15)
	{
		total = parseInt(form.points1.value) + parseInt(form.points2.value)
		+ parseInt(form.points3.value)+ parseInt(form.points4.value)+ parseInt(form.points5.value)
		+ parseInt(form.points6.value)+ parseInt(form.points7.value)+ parseInt(form.points8.value)
		+ parseInt(form.points9.value)+ parseInt(form.points10.value)+ parseInt(form.points11.value)
		+ parseInt(form.points12.value)+ parseInt(form.points13.value)+ parseInt(form.points14.value)
		+ parseInt(form.points15.value)
	}
	if(form.totalGames.value == 16)
	{
		total = parseInt(form.points1.value) + parseInt(form.points2.value)
		+ parseInt(form.points3.value)+ parseInt(form.points4.value)+ parseInt(form.points5.value)
		+ parseInt(form.points6.value)+ parseInt(form.points7.value)+ parseInt(form.points8.value)
		+ parseInt(form.points9.value)+ parseInt(form.points10.value)+ parseInt(form.points11.value)
		+ parseInt(form.points12.value)+ parseInt(form.points13.value)+ parseInt(form.points14.value)
		+ parseInt(form.points15.value)+ parseInt(form.points16.value)
	}
	/*
	for(j=1; j<=form.totalGames.value; j++)
  	{
		total = total + parseInt(form.points1.value);
	}
	*/
	//alert("total ====== " + total);
	//alert("totalPoints ==== " + form.totalPoints.value) ;
	if(total == form.totalPoints.value)
	{
    	return(true);
	}
	else
	{
	  return (false);
  	}
}

function selectWeekNumber(form)
{
	var answer;
	answer = prompt("Please enter the week number;");
	
	if(answer == null)
	{
		alert("You didn't enter a number.");
	}
	else
	{
		form.WeekNumber.value = answer;
		form.submit();
	}
}
