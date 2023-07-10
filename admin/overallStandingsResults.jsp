<%@ page language="java" import="java.util.*" import="java.sql.*"%>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN">
<% 
	Vector namesV = new Vector();
	String mysqlStatment = "";
	int rowsUpdated = 0;
	String playerNm = "";
	boolean err = false;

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

		//Set Names Vector
		mysqlStatment = "SELECT name from LFFP_Overall_Standings order by name";
		rs = stmt.executeQuery(mysqlStatment); 
	
		while(rs.next())
		{
			namesV.addElement(rs.getString(1));
		}
		
		for(int i=0;i<namesV.size();i++)
		{
			playerNm = (String)namesV.elementAt(i);
			//set values of the LFFP_Overall_Standings and update the table
			mysqlStatment = "update LFFP_Overall_Standings " +
			"set Points = " + Double.parseDouble(request.getParameter(playerNm + "points")) + ", " +
			"TB1 =  " + Double.parseDouble(request.getParameter(playerNm +  "TB1")) + ", " +
			"TB2 =  " + Double.parseDouble(request.getParameter(playerNm + "TB2")) + ", " +
			"year =  " + Integer.parseInt(request.getParameter("year")) + 
			" where name = '" + playerNm + "'";
			rowsUpdated = stmt.executeUpdate(mysqlStatment); 
		}
	}
    catch (SQLException se)
    {
   	   	err = true;
   	   	out.println(mysqlStatment);
		out.println(se.toString());     
	}
	catch(Exception e)
	{
		err = true;
		out.println(e.toString());
	}
	finally
	{
        if (rs != null) rs.close();
        if (stmt != null) stmt.close();
        LFFPCon.close();
	}
%>


<html>
  <head>
    <title>Overall Standings - Update Results</title>
  </head> 
  <body>
<table width="67%" border="0">
  <tr>
  <td>
<p>
<p>

<%
if(err)
{
 %>    
Submit Failed!!!

<%
}
else
{
 %>
Submit was successful!! 
<%
}
 %>   
</td></tr></table> 
  </body>
</html>
