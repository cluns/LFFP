<%@ page language="java"
import="java.sql.*"
import="java.util.*"
import="java.text.SimpleDateFormat" 
 %>

<%
      	int weekNumber = Integer.parseInt(request.getParameter("weekNum"));
      	Vector resultV = new Vector();
		Vector tempWinners = new Vector();
      	String mysqlStatment = "";
      	String errMsg = "";
      	String title = "";
      	
      	Connection LFFPCon = null;
	    Statement stmt = null;
	    ResultSet rs = null;      	     	
      	
		try
		{
			//ConnectLFFP.SetLFFPConnection();
			
			Class.forName ("com.mysql.jdbc.Driver").newInstance ();
			String user = "LFFP";
        	String password = "Whitesox12";
        	String url = "jdbc:mysql://10.6.166.43:3306/LFFP";
			LFFPCon = DriverManager.getConnection(url, user, password);
			stmt = (LFFPCon).createStatement();
			
			mysqlStatment = "SELECT name, game_num, pick, points FROM Weekly_Picks where week_num = " +
			     weekNumber + " order by name, game_num";
			rs = stmt.executeQuery(mysqlStatment); 
			String playerName = "";
			String playerNameSave = "";
			double totalWon = 0.00;
			double totalLost = 0.00;
			String resultString = "";
			String winner = "";
			String playerPick = "";
			int playerPts = 0;
			double playerPtsDouble = 0.00;
			int i = 1;
			int m = 1;
			while(rs.next())
			{
				playerPick = rs.getString("Pick");
				playerPts  = rs.getInt("Points");
				playerPtsDouble  = playerPts;
				
				if (i == 1)  //First Row..
				{
					playerName = rs.getString("Name");
					playerNameSave = playerName;
					winner = "winnerGame"+m;
										
					if(request.getParameter(winner)!= null)
					{					
						if(request.getParameter(winner).equals("TIE"))
						{
							totalWon = playerPtsDouble/2;
							totalLost = playerPtsDouble/2;
						}
						else
						{
							if(playerPick.equals(request.getParameter(winner)))
							{
								totalWon = playerPtsDouble;
							}
							else
							{
								totalLost = playerPtsDouble;
							}
						}
					}
					i++;
					m++;
				}
				else
				{
					playerName = rs.getString("Name");
					if(!playerName.equals(playerNameSave))  //New Name, start new totals
					{
						resultString = weekNumber + "#" + playerNameSave + "#" + totalWon + "#" + totalLost;
						resultV.addElement(resultString);
						m = 1;
						totalWon = 0.00;
						totalLost = 0.00;
						
						playerNameSave = playerName;
						winner = "winnerGame"+m;
					
						if(request.getParameter(winner)!= null)
						{
							if(request.getParameter(winner).equals("TIE"))
							{
								totalWon = playerPtsDouble/2;
								totalLost = playerPtsDouble/2;
							}
							else
							{
								if(playerPick.equals(request.getParameter(winner)))
								{
									totalWon = playerPtsDouble;
								}
								else
								{
									totalLost = playerPtsDouble;
								}
							}
						}
						m++;

					}
					else
					{
						winner = "winnerGame"+m;
						
						if(request.getParameter(winner)!= null)
						{
							if(request.getParameter(winner).equals("TIE"))
							{
								totalWon = totalWon + playerPtsDouble/2;
								totalLost = totalLost + playerPtsDouble/2;
							}
							else
							{
								if(playerPick.equals(request.getParameter(winner)))
								{
									totalWon = totalWon + playerPtsDouble;
								}
								else
								{
									totalLost = totalLost + playerPtsDouble;
								}
							}
						}
						m++;
					}
				}
			}
			
			//rs.close();

			resultString = weekNumber + "#" + playerNameSave + "#" + totalWon + "#" + totalLost;
			resultV.addElement(resultString);
			
//Build tempWinner vector to be used in the insert into the Temp table
			for(int c=1;c<m;c++)
			{
				winner = "winnerGame"+c;
				if(request.getParameter(winner)!= null)
				{
					//add game# and winner to the tempWinners vector
					tempWinners.addElement(c + "#" + request.getParameter("winnerGame"+c));	
				}
			}
			
// DO INSERT OR UPDATE OF THE TOTAL SCORES		
//FIRST CHECK TO SEE IF EXISTING

			boolean existing = false;
			
			mysqlStatment = "select name from LFFP_Weekly_Totals" + 
            " where week_Num = " + weekNumber + " AND Name = '" + playerNameSave + "'";
			
			rs = stmt.executeQuery(mysqlStatment); 
			
			while(rs.next())
			{
				existing = true;
			}
			
			//rs.close();
			
			int rowsUpdated = 0;
			
			Locale locale = Locale.ENGLISH;
			SimpleDateFormat sdf = new SimpleDateFormat("EEEE MMMM dd, yyyy KK:mm aa z",locale);
			java.util.Date today = new java.util.Date();
			TimeZone tz = TimeZone.getTimeZone("America/New_York");
			sdf.setTimeZone(tz);		
			//today.setHours(today.getHours() + 3);
			String strDateNow = sdf.format(today);
			//strDateNow = strDateNow + " EST";
			
			
			for(int j=0;j<resultV.size();j++)
			{
	            StringTokenizer st = new StringTokenizer((String)resultV.elementAt(j), "#");
    	        String weekNo = "";
    	        String name = "";
    	        double won = 0.0;
    	        double lost = 0.0;
	            while(st.hasMoreTokens())
	            {
	                weekNo = st.nextToken();
	                name = st.nextToken();
	                won = Double.parseDouble(st.nextToken());
	                lost = Double.parseDouble(st.nextToken());
	            } 			
			
				if(existing)  //DO UPDATE
				{
						mysqlStatment =
			             "update LFFP_Weekly_Totals" + 
			             " SET Total_Wins = " +
			               won  + ", Total_Loses = " +
			               lost + ", Last_Update = '" +
			               strDateNow + "' where Week_Num = " + weekNo  +  
			              " and Name = '" + name + "'";
			         
			         	rowsUpdated = stmt.executeUpdate(mysqlStatment);
				}
				else
				{
			          //INSERT
			          mysqlStatment =
			             "insert into LFFP_Weekly_Totals" + 
			             " values (" +
			               weekNo   + ",'" +
			               name + "'," +
			               won + "," +
			               lost + ",'" +
			               strDateNow + "')";
	
			          rowsUpdated = stmt.executeUpdate(mysqlStatment);
	       		}
	       	}
			
//insert into temp table.  First delete, then insert

			//delete existing values
			mysqlStatment = "delete from LFFP_Weekly_Winner_Temp where Week_Num = " + weekNumber;
			rowsUpdated = stmt.executeUpdate(mysqlStatment);
			
			for(int v=0; v<tempWinners.size();v++)
			{
	            StringTokenizer st = new StringTokenizer((String)tempWinners.elementAt(v), "#");
    	        String gameNum = "";
    	        String actualWinner = "";
	            while(st.hasMoreTokens())
	            {
	                gameNum = st.nextToken();
	                actualWinner = st.nextToken();
	            }
			
				//insert new values into the table
				mysqlStatment = "insert into LFFP_Weekly_Winner_Temp values (" + weekNumber + "," + gameNum + ",'" + actualWinner + "')";
			    rowsUpdated = stmt.executeUpdate(mysqlStatment);							 					
			}			
			
      	}
      	catch (SQLException se)
       	{
    	   	out.println(mysqlStatment);
			out.println(se.toString());     
		}
      	catch(Exception e)
		{
			errMsg = "SQL Error....";
			title = "Update Failed";
			out.println(mysqlStatment);
			out.println(e.toString());
		}
		finally
		{
	        if (rs != null) rs.close();
	        if (stmt != null) stmt.close();
	        LFFPCon.close();
		}			
%>
<table width="67%" border="0">
  <tr>
  <td>
<% 
if(errMsg.equals(""))   //Successful submission
{
%>
  <p><b><i>Success</i></b>, results have been updated</p>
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
</td></tr></table>
