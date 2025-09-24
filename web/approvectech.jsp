<%-- 
    Document   : approvectech
    Created on : 22 Feb, 2023, 6:43:46 AM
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
        String query="update candidate set cf=2 where cid="+cid+"";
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
<%
 try
    {
        cid=Integer.parseInt(request.getParameter("id"));
        //out.println(cid);
        Class.forName("com.mysql.jdbc.Driver");
        Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/itsproject", "root","");
        Statement st=con.createStatement();
        String query="update techaloted set taf=1 where cid="+cid+"";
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

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/css/bootstrap.min.css">
        <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.6.1/jquery.min.js"></script>
        <script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/js/bootstrap.min.js"></script>
        <title>Interview Tracking System</title>
    </head>
    <body>
        <h1></h1>
    </body>
</html>
