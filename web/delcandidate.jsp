<%-- 
    Document   : candidate
    Created on : 14 Feb, 2023, 10:23:13 PM
    Author     : 91982
--%>

<%@page import="java.sql.*,java.lang.*" contentType="text/html" pageEncoding="UTF-8"%>

<%
int cid=Integer.parseInt(request.getParameter("id"));
try
{
    Class.forName("com.mysql.jdbc.Driver");
    Connection con =DriverManager.getConnection("jdbc:mysql://localhost:3306/itsproject","root","");
    Statement st=con.createStatement();
    String qq="DELETE FROM candidate WHERE cid="+cid+"";
    st.executeUpdate(qq);
    out.println("Record deleted");
    //out.println(q);
    st.close();
    con.close();
    response.sendRedirect("vedcandidates.jsp");
}
catch(Exception e)
{
    out.print(e);
}
%>
