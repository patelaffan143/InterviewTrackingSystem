<%-- 
    Document   : techlogin
    Created on : 6 Feb, 2023, 2:18:11 PM
    Author     : 91982
--%>

<%@page import="java.sql.*" contentType="text/html" pageEncoding="UTF-8"%>
<%
try
{
    String u=request.getParameter("txtuname");
    String p=request.getParameter("txtpass");
    Class.forName("com.mysql.jdbc.Driver");
    Connection con =DriverManager.getConnection("jdbc:mysql://localhost:3306/itsproject","root","");
    Statement st=con.createStatement();
    int f=0;
    ResultSet rs=st.executeQuery("select emailid,password from techreg");
    while(rs.next())
    {
        String uu=rs.getString(1);
        String pp=rs.getString(2);
        if(u.equals(uu)&&p.equals(pp))
        {
            f=1;
            break;
        }
    }
    if(f==1)
    {
        //out.println("Match");
        session.setAttribute("techname", u);
        response.sendRedirect("techdashboard.jsp");
        
        
    }
    else
    {
        //out.println("Mismatch");
        response.sendRedirect("techlogin.html");
    }
}
catch(Exception e)
{
    out.print(e);
}
%>
