<%-- 
    Document   : candidate
    Created on : 14 Feb, 2023, 10:23:13 PM
    Author     : 91982
--%>

<%@page import="java.sql.*,java.lang.*" contentType="text/html" pageEncoding="UTF-8"%>

<%
   
String name="'"+request.getParameter("txtname")+"'";
String eid="'"+request.getParameter("txtemail")+"'";
String mobno="'"+request.getParameter("txtmobileno")+"'";
String aano="'"+request.getParameter("txtadhno")+"'";
String add="'"+request.getParameter("add")+"'";
String gen="'"+request.getParameter("gender")+"'";
String dobt="'"+request.getParameter("txtdob")+"'";
String scuni="'"+request.getParameter("txtuni")+"'";
Double scper=Double.parseDouble(request.getParameter("txtper"));
String hscdiplo="'"+request.getParameter("hscdip")+"'";
String hsduni="'"+request.getParameter("txtunihd")+"'";
Double hsdper=Double.parseDouble(request.getParameter("txtperhd"));
String gconame="'"+request.getParameter("coursename")+"'";
String gauni="'"+request.getParameter("txtunig")+"'";
double gaper=Double.parseDouble(request.getParameter("txtperg"));
String pconame="'"+request.getParameter("coursenamep")+"'";
//String pouni="'"+request.getParameter("txtunip")+"'";
String pouni=request.getParameter("txtunip");
double poper;

//out.println(pconame+"&nbsp;"+pouni);
if(pconame.equalsIgnoreCase("'null'")||pconame.equalsIgnoreCase(""))
    pconame="'"+"Not Applicable"+"'";

if(pouni.equalsIgnoreCase("")||pouni.isEmpty())
    pouni="Not Applicable";
//out.println(pconame+"&nbsp;"+pouni+"&nbsp;");
try
{
 poper=Double.parseDouble(request.getParameter("txtperp"));
}
catch(Exception e)
{
    poper=0.0;
}
pouni="'"+pouni+"'";
double aptyg=Double.parseDouble(request.getParameter("txtperapty"));





try
{
    Class.forName("com.mysql.jdbc.Driver");
    Connection con =DriverManager.getConnection("jdbc:mysql://localhost:3306/itsproject","root","");
    Statement st=con.createStatement();
    String q="insert into candidate (cname,email,mobileno,ano,address,gen,dob,sscuni,sscper,hscdip,hduni,hdper,gcname,guni,gper,pcname,puni,pper,aptip) values("+name+","+eid+","+mobno+","+aano+","+add+","+gen+","+dobt+","+scuni+","+scper+","+hscdiplo+","+hsduni+","+hsdper+","+gconame+","+gauni+","+gaper+","+pconame+","+pouni+","+poper+","+aptyg+")";
    st.executeUpdate(q);
    out.println("Record Saved");
    //out.println(q);
    st.close();
    con.close();
    response.sendRedirect("admindashboard.jsp");
}
catch(Exception e)
{
    out.print(e);
}
%>
