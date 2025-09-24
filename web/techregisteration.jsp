<%-- 
    Document   : techregisteration
    Created on : 30 Jan, 2023, 9:22:52 PM
    Author     : 91982
--%>

<%@page import="java.sql.*" contentType="text/html" pageEncoding="UTF-8"%>
<%
String name="'"+request.getParameter("txtname")+"'";
String emailid="'"+request.getParameter("txtemail")+"'";
String pass="'"+request.getParameter("txtpass")+"'";
String mobno="'"+request.getParameter("txtmobileno")+"'";
String aano="'"+request.getParameter("txtadhno")+"'";
String dob="'"+request.getParameter("txtdob")+"'";
String cadd="'"+request.getParameter("txtcadd")+"'";
String padd="'"+request.getParameter("txtpadd")+"'";
try
{
    Class.forName("com.mysql.jdbc.Driver");
    Connection con =DriverManager.getConnection("jdbc:mysql://localhost:3306/itsproject","root","");
    Statement st=con.createStatement();
    String q="insert into techreg (techname,emailid,password,mobileno,ano,dob,cadd,padd) values("+name+","+emailid+","+pass+","+mobno+","+aano+","+dob+","+cadd+","+padd+")";
    st.executeUpdate(q);
    st.close();
    con.close();
    response.sendRedirect("techlogin.html");
}
catch(Exception e)
{
    out.print(e);
}
%>
