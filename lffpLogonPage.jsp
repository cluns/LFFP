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



<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN">

<html>

  <head>

    <title></title>

  </head>

 <script language="JavaScript" src="javascript/validate.js">

</script> 

  <body topmargin="0">

	<form name="logon" method="POST" action="welcome.jsp" onsubmit="return validateLogin(document.logon)">

	 <table align="center" width="100%" border="0">

		<tr>

			<td colspan="2"><font size="4"><br><br>Please Log on with your User Name and Password<br>

&nbsp;</font></td>

		<tr>

			<td width="104"><b>User Name: </b> </td>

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

          </select></td>

		</tr>

		<tr>

			<td width="104"><b><br>

						Password: </b> </td>

			<td width="495"><br>

			<input type="password" name="password" size="10" tabindex="2"></td>

		</tr>  				

		<tr>

			<td width="104"><br>

			&nbsp;</td>

			<td width="495"><br>

			<input type="image"  name="Go" src="images/login_button.gif" border="0"></td>

		</tr>  				

	  </table>

	</form>

  </body>

</html>