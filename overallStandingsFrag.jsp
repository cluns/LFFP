<%@ page language="java"
import="java.sql.*"
import="java.util.*" %>
      <table align="center" border="0"  cellpadding="2" width="381">
        <tr>
        	<td  colspan="3" align="left"><u>Overall Standings</u></td>
        	<td width="34" align="right"><u>TB1</u></td>
        	<td width="79" align="right"><u>TB2</u></td>
        </tr>
<%
		String mysqlStatment = "";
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
			
			mysqlStatment = "SELECT Name, Points, TB1, TB2 FROM LFFP_Overall_Standings " +
							"ORDER BY Points DESC , TB1 DESC , TB2 DESC"; 
									
			rs = stmt.executeQuery(mysqlStatment); 

			String playerName = "";
			double totPoints = 0.00;
			double TB1value = 0.00;
			double TB2value = 0.00;
			int n = 1;
			while(rs.next())
			{
				//repeatInt = n;
				playerName = rs.getString("Name");
				totPoints = rs.getDouble("Points");
				TB1value = rs.getDouble("TB1");
				TB2value = rs.getDouble("TB2");			
%>
		        <tr> 
		          <td width="46"><%= n %></td>
		          <td width="108"><%= playerName %></td>
		          <td width="91"><%= totPoints %></td>
		          <td width="34"><div align="right"><%= TB1value %></div></td>
		          <td width="79"><div align="right"><%= TB2value %></div></td>
		        </tr>
<%
				n++;
			}			
      	}
      	catch (SQLException se)
       	{
    	   	System.out.println(mysqlStatment);
			System.out.println(se.toString());     
		}
      	catch(Exception e)
		{
			System.out.println(e.toString());
		}
		finally
		{
	        if (rs != null) rs.close();
	        if (stmt != null) stmt.close();
	        LFFPCon.close();
	    }		
%>  
      </table>