<%-- 
    Document   : techarcandidate
    Created on : 21 Feb, 2023, 8:37:28 PM
    Author     : 91982
--%>

<%@page contentType="text/html" pageEncoding="UTF-8" import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
	<meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/css/bootstrap.min.css">
  <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.6.1/jquery.min.js"></script>
  <script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/js/bootstrap.min.js"></script>
  <title>Interview Tracking System</title>
  <style>
  @import url('https://fonts.googleapis.com/css2?family=Roboto:ital@1&display=swap');

* {
    margin: 10px;
    padding: 0;
    box-sizing: border-box;
}
table,tr,th,td{
  border: 1px solid white;
  border-collapse: collapse;
}
body {
    width: 100%;
    display: flex;
    justify-content: center;
    font-family: 'Roboto', sans-serif;
    background-color: #adacac;
}

table {
    width: 100%;
    border-collapse: collapse;
}

.header_fixed {
    max-height: 100vh;
    width: 110%;
    overflow: auto;
    border: 1px solid #dddddd;
}

.header_fixed th {
    position: sticky;
    top: 1;
    background-color: black;
    color: #e6e7e8;
    font-size: 14px;
}

th,
td {
    border-bottom: 1px solid #dddddd;
    padding: 10px 20px;
    font-size: 14px;
}


tr:nth-child(even) {
    background-color: #dddddd;
}

tr:nth-child(odd) {
    background-color: #edeef1;
}

tr:hover td {
    color: #44b478;
    cursor: pointer;
    background-color: #ffffff;
}

.button {
    border: none;
    padding: 7px 20px;
    border-radius: 20px;
    background-color: black;
    color:white;
}
.button:hover {
  box-shadow: 0 0 5px 0 #fff inset, 0 0 10px 2px #fff;
  border: 2px solid #fff;
}
.status {
    padding: 5px;
    border-radius: 2rem;
    text-align: center;
}

.status.delivered {
    background-color: #86e49d;
    color: #006b21;

}
.status.cancelled {
    background-color: #d893a3;
    color: #b30021;
}

::-webkit-scrollbar {
    width: 6px;
}

::-webkit-scrollbar-track {
    -webkit-box-shadow: inset 0 0 6px rgba(0, 0, 0, 0.3);
}

::-webkit-scrollbar-thumb {
    -webkit-box-shadow: inset 0 0 6px rgba(0, 0, 0, 0.3);
}
        </style>
 </head>
<body>
<%!
    String tname;
 %>
 
 <div class="header_fixed">
<table>
<tr>
    <th>Candidate Id</th>
    <th>Candidate Name</th>
    <th>Email ID</th>
    <th>Mobile Number</th>
    <th>Aadhaar Number</th>
    <th>Tech Name</th>
    <th>Date</th>
    <th>Approve</th>
    <th>Reject</th>
</tr>
<%
    String thname="'"+(String) session.getAttribute("techname")+"'";
    //out.print(thname);
    try
    {
        
        Class.forName("com.mysql.jdbc.Driver");
        Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/itsproject", "root","");
        Statement st=con.createStatement();
        ResultSet rs=st.executeQuery("select techname from techreg where emailid="+thname+"  ");
        rs.next();
        tname=rs.getString(1);
       
    }
    catch(Exception e)
    {
        out.print(e);
    }
%>
<%
    tname="'"+tname+"'";
    try
    {
        
       Class.forName("com.mysql.jdbc.Driver");
        Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/itsproject", "root","");
        Statement st=con.createStatement();
        ResultSet rs=st.executeQuery("select * from techaloted where techname="+tname+" and taf=0 ");
        while(rs.next())
        {
            int p=rs.getInt(2);
            out.println("<tr>");
            out.println("<td>"+p);
            out.println("<td>"+rs.getString(3));
            out.println("<td>"+rs.getString(4));
            out.println("<td>"+rs.getString(5));
            out.println("<td>"+rs.getString(6));
            out.println("<td>"+rs.getString(7));
            out.println("<td>"+rs.getString(8));
            out.println("<td><a class='status delivered' href=approvectech.jsp?id="+p+">&nbsp;Approve&nbsp;</a>");
            out.println("<td><a class='status cancelled' href=rejectctech.jsp?id="+p+">&nbsp;&nbsp;&nbsp;Reject&nbsp;&nbsp;&nbsp;</a>");
       
        }
    }
    catch(Exception e)
    {
        out.print(e);
    }
%>
    </table>
    <p align="center">
        <input type="button" onclick="document.location='techdashboard.jsp'" class="button" name="dashboard" value="Dashboard">
        </p></div>
</body>
</html>


