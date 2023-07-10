<%@ page language="java"
import="java.sql.*"
import="java.util.*" %>

<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=windows-1252">
<title>Weekly Totals</title>
</head>
<body>
<%
String weekNumber = request.getParameter("WeekNumber");

if(weekNumber == null || weekNumber.equalsIgnoreCase("empty"))
{
%>
MISSING WEEK NUMBER SELECTION. 
</body>
</html>
<%
}
else
{
   	String mysqlStatment = "";
   	String lastUpdated = "";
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

		mysqlStatment = "select Last_Update from LFFP_Weekly_Totals" + 
           " where Week_Num = " + Integer.parseInt(weekNumber);

		rs = stmt.executeQuery(mysqlStatment);
		while(rs.next())
		{
			lastUpdated = rs.getString("Last_Update");
			rs.last();
		}
		//rs.close();
					
%>


<table width="80%" border="0" cellspacing="2" cellpadding="2">
      <tr>
        
    <td colspan="2"> 
      <p><b> <font color="#0000FF" size="2" face="Georgia, Times New Roman, Times, serif"> 
        Week #<%= weekNumber %> Standings updated as of: <font color="#ff0000"><%= lastUpdated %></font></font></b></p>
		
    </td>
      </tr>
      <tr>
        <td width="37%">
          <b>
            <font size="2" face="Georgia, Times New Roman, Times, serif">
              <u>Sorted by points won</u>
            </font></b>
        </td>
        <td width="63%">
          <b>
            <font size="2" face="Georgia, Times New Roman, Times, serif">
              <u>Sorted by points lost</u>
            </font></b>
        </td>
      </tr>
      <tr>
        
    <td width="37%" valign="top"> 
      <table border="1" width="203">

<%
		mysqlStatment = "select Name, Total_Wins from LFFP_Weekly_Totals" + 
           " where Week_Num = " + Integer.parseInt(weekNumber) + " order by Total_Wins desc";
		
		rs = stmt.executeQuery(mysqlStatment); 

		String playerName = "";
		double wins = 0.00;
		double winsSave = 0.00;
		int addToN = 0;
		int n = 1;
		while(rs.next())
		{
			//repeatInt = n;
			playerName = rs.getString("Name");
			wins = rs.getDouble("Total_Wins");
			if (wins == winsSave)
			{
				n = n-1 ;
				addToN++;
			}
			else
			{
				n = n + addToN;
				addToN = 0;
				winsSave = wins;
			} 				
%>
        <tr>
          <td><%= n %></td>
          <td><%= playerName %></td>
          <td><%= wins %></td>
        </tr>
<%
			n++;
		}			
		//rs.close();
%>
      </table>
    </td>
        
    <td width="63%" valign="top"> 
      <table border="1" width="192">
			
<%
		mysqlStatment = "select Name, Total_Loses from LFFP_Weekly_Totals" + 
           " where Week_Num = " + Integer.parseInt(weekNumber) + " order by Total_Loses";
		
		rs = stmt.executeQuery(mysqlStatment); 
		
		double losses = 0.00;
		double lossesSave = 0.00;
		addToN = 0;
		n = 1;
		while(rs.next())
		{
			playerName = rs.getString("Name");				
			losses = rs.getDouble("Total_Loses");
			
			if (losses == lossesSave)
			{
				n = n-1 ;
				addToN++;
			}
			else
			{
				n = n + addToN;
				addToN = 0;
				lossesSave = losses;
			} 	
%>
        <tr>
          <td width="30"><%= n %></td>
          <td width="89"><%= playerName %></td>
          <td width="30"><%= losses %></td>
        </tr>
<%
			n++;
		}
     	}
     	catch (SQLException se)
      	{
   		   	out.println(mysqlStatment);
			out.println(se.toString());     
		}
     	catch(Exception e)
		{
			out.println(e.toString());
		}
		finally
		{
    	   	if (rs != null) rs.close();
    	   	if (stmt != null) stmt.close();
			LFFPCon.close();	
		}		
%>  
      </table>
    </td>
      </tr>
    </table>
    </body>
    </html>
<%
} 
%>