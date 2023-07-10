<%@ page language="java" import="java.sql.*" import="java.util.*" %>
<%

	String mysqlStatment = "";

	Vector players = new Vector();

    Connection LFFPCon = null;

    Statement stmt = null;

    ResultSet rs = null;



	try

	{

		//ConnectLFFP.SetLFFPConnection();

		Class.forName ("com.mysql.jdbc.Driver").newInstance ();

		String user = "LFFP";

        String password = "Whitesox12";

          //String url = "jdbc:mysql://mysql server:port/LFFP";

        String url = "jdbc:mysql://10.6.166.43:3306/LFFP";

		LFFPCon = DriverManager.getConnection(url, user, password);

		stmt = (LFFPCon).createStatement();



		//Get PlayerNames

		mysqlStatment = "Select Name from LFFP_Users order by Name";

		rs = stmt.executeQuery(mysqlStatment); 

	

		while(rs.next())

		{

			players.addElement(rs.getString("Name"));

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

	<form name="logon" method="POST" action="welcome_NEW.jsp" onsubmit="return validateLogin(document.logon)">
	 <table align="center" width="100%" border="0">
		<tr>
			<td colspan="2">Please Log on with your User Name and Password</td>
		<tr>
			<td height="50" width="104">User Name:</td>
			<td width="495">
				<select name="userName">
	            	<option value="empty" selected>----------</option>
<%					
				for(int i=0;i<players.size();i++)
				{
%>
           			<option value="<%= players.elementAt(i) %>"><%= players.elementAt(i) %></option> 		
<%	
				}
%>
	       		</select>
	    	</td>
		</tr>
		<tr>
			<td width="104">Password:</td>
			<td width="495">
				<input type="password" name="password" size="10" tabindex="2">
			</td>
		</tr>  				
		<tr>
			<td height="50" width="104">&nbsp;</td>
			<td width="495">
				<input type="image"  name="Go" src="images/login_button.gif" border="0">
			</td>
		</tr>  				
	  </table>
	</form>
