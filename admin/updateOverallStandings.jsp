<%@ page language="java" import="java.util.*" import="java.sql.*"%>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN">
<% 
	Vector totalPointsV = new Vector();
	String mysqlStatment = "";
	int year = 0;
%>	

<html>
  <head>
    <title>Update Overall Standings</title>
  </head> 
  <body>
<table width="67%" border="0">
  <tr>
  <td>
    <form methond="post" action="overallStandingsResults.jsp"><font size="4"><u><strong>
    
    LFFP Overall Standings - Update Page<br></strong></u></font><br> 
    
<table width="50%" border="1">
<tr>
	<td><strong>Name</strong></td>
	<td><strong>Points<br></strong></td>
	<td><strong>TB1</strong></td>
	<td><strong>TB2</strong></td>
</tr>
<%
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
		
		//Get TB2 Totals from LFFP_Weekly_Totals
		mysqlStatment = "SELECT name, Sum(Total_Wins) FROM LFFP_Weekly_Totals group by name";
		rs = stmt.executeQuery(mysqlStatment); 
	
		while(rs.next())
		{
			totalPointsV.addElement(rs.getObject(2));
		}
		//rs.close();
		
		//Get values of the LFFP_Overall_Standings and build the table
		mysqlStatment = "Select Name, Points, TB1, Year from LFFP_Overall_Standings order by Name";
		rs = stmt.executeQuery(mysqlStatment); 
		int i = 0;
		while(rs.next())
		{
%>
			<tr>
				<td><input type="text" value="<%= rs.getString("Name") %>" name="<%= rs.getString("Name") %>name"></td>
				<td><input type="text" value="<%= rs.getDouble("Points") %>" name="<%= rs.getString("Name") %>points"></td>
				<td><input type="text" value="<%= rs.getDouble("TB1") %>" name="<%= rs.getString("Name") %>TB1"></td>
				<td><input type="text" value="<%= (Double)totalPointsV.elementAt(i) %>" name="<%= rs.getString("Name") %>TB2"></td>
			</tr>		
<%
		year = rs.getInt("Year");
		i++;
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
<input type="hidden" name="year" value="<%= year %>">
</table> 
<p>
<input type="submit" value="Submit" name="Submit">     
</form>
</td></tr></table>    
  </body>
</html>
