<%@ page language="java" import="java.util.*" import="java.sql.*"%>
<% 
	String role = "";
	String mysqlStatment = "";
	boolean err = false;
	String errMsg = "";

    session = null;
    // kill an existing session
    if (request.isRequestedSessionIdValid()) 
    {
        session = request.getSession(false);
        session.invalidate();
    }   
    // create a new session
    session = request.getSession(true);	
    // timeout after 60 minutes (60 seconds * 60). this is a long time but
    // there are not going to be a lot of users
    session.setMaxInactiveInterval(3600);
  
    Connection LFFPCon = null;
    Statement stmt = null;
    ResultSet rs = null;	
        
	try
	{
		String inPassword = request.getParameter("password");
		inPassword = inPassword.toUpperCase();

		// ConnectLFFP.SetLFFPConnection();
		Class.forName ("com.mysql.jdbc.Driver").newInstance ();
		String user = "LFFP";
        String password = "Whitesox12";
        String url = "jdbc:mysql://10.6.166.43:3306/LFFP";
		LFFPCon = DriverManager.getConnection(url, user, password);

		stmt = (LFFPCon).createStatement();
		
		//Get PlayerNames
		mysqlStatment = "Select Role from LFFP_Users where name = '" + request.getParameter("userName") +
		"' and password = '" + inPassword  + "'";
		
		rs = stmt.executeQuery(mysqlStatment); 
	
		while(rs.next())
		{
			role = rs.getString("Role");
			session.setAttribute("UserName",request.getParameter("userName"));
			session.setAttribute("UserRole",role);			
		}
		if(role.equals(""))
		{
			err = true;
			errMsg = "Invalid Password.  Please try again.";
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

<%
if(err)
{
 %>    
<%= errMsg %>

<%
}
else
{
 %>
<p>Welcome to the LFFP Online Website!  Please use the links above to navigate around the site.</p>
<%
}
 %>   
<br />
<p>Enjoy,</p>
<br />
<p><img border="0" src="commissioner.jpg" width="250" height="187"></p>
<p>The Commissioner</p>
