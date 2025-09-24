<%-- 
    Document   : rejectctech
    Created on : 22 Feb, 2023, 6:50:20 AM
    Author     : 91982
--%>

<%@page contentType="text/html" pageEncoding="UTF-8" import="java.sql.*"%>
<%!
    int cid;
%>
<%
 try
    {
        cid=Integer.parseInt(request.getParameter("id"));
        //out.println(cid);
        Class.forName("com.mysql.jdbc.Driver");
        Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/itsproject", "root","");
        Statement st=con.createStatement();
        String query="update candidate set cf=3 where cid="+cid+"";
        out.println(query);
        st.executeUpdate(query);
        st.close();
        con.close();
        //response.sendRedirect("techarcandidate.jsp");
    }
    catch(Exception e)
    {
        out.print(e);
    }

%>
<%
 try
    {
        cid=Integer.parseInt(request.getParameter("id"));
        //out.println(cid);
        Class.forName("com.mysql.jdbc.Driver");
        Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/itsproject", "root","");
        Statement st=con.createStatement();
        String query="update techaloted set taf=2 where cid="+cid+"";
        out.println(query);
        st.executeUpdate(query);
        st.close();
        con.close();
        response.sendRedirect("techarcandidate.jsp");
    }
    catch(Exception e)
    {
        out.print(e);
    }

%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <h1>Hello World!</h1>
    </body>
</html>
