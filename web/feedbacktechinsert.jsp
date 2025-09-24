<%-- 
    Document   : feedbacktechinsert
    Created on : 2 Apr, 2023, 9:10:44 PM
    Author     : 91982
--%>



<%@page import="java.sql.*" contentType="text/html" pageEncoding="UTF-8"%>
<%
String name="'"+request.getParameter("txtname")+"'";
String emailid="'"+request.getParameter("txteid")+"'";
String mobno="'"+request.getParameter("txtmno")+"'";
String msg="'"+request.getParameter("msg")+"'";

try
{
    Class.forName("com.mysql.jdbc.Driver");
    Connection con =DriverManager.getConnection("jdbc:mysql://localhost:3306/itsproject","root","");
    Statement st=con.createStatement();
    String q="insert into techfb (techname,emailid,mobileno,msg) values("+name+","+emailid+","+mobno+","+msg+")";
    st.executeUpdate(q);
    st.close();
    con.close();
    response.sendRedirect("techdashboard.jsp");
}
catch(Exception e)
{
    out.print(e);
}
%>
