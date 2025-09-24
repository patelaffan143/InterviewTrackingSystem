<%-- 
    Document   : shibhirbookingrep
    Created on : 16 Jun, 2022, 9:14:19 AM
    Author     : Rajashri
--%>

<%@page contentType="text/html" pageEncoding="UTF-8" import="java.sql.*"%>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/css/bootstrap.min.css">
  <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.6.0/jquery.min.js"></script>
  <script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/js/bootstrap.min.js"></script>
        <title>>Interview Tracking System</title>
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
    max-height: 95vh;
    width: 100%;
    overflow: auto;
    border: 1px solid #dddddd;
}

.header_fixed th {
    position: sticky;
    top: 1;
    background-color: black;
    color: #e6e7e8;
    font-size: 15px;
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
        
        <div class="header_fixed">
        <table >
            <h2><p align="center"><font color="#99004d">Approved Candidates Report</p></h2>
            <tr>
                <th>Candidate Id</th>
                <th>Candidate Name</th>
                <th>Email ID</th>
                <th>Mobile Number</th>
                <th>Aadhaar Number</th>
                <th>Technical Name</th>
            </tr>
  <%
  try
    {
        Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/itsproject","root","");
        Statement st=con.createStatement();
        tname="'"+tname+"'";
        String q="select * from techaloted where techname="+tname+" and taf=1 ";
        ResultSet rs=st.executeQuery(q);
        while(rs.next())
        {
          out.println("<tr>");
          out.println("<td>"+rs.getInt(2));
          out.println("<td>"+rs.getString(3));
          out.println("<td>"+rs.getString(4));
          out.println("<td>"+rs.getString(5));
          out.println("<td>"+rs.getString(6));
         out.println("<td>"+rs.getString(7));
          
        }
        rs.close();
        st.close();
        con.close();
                
    }catch(Exception e){
        out.println(e);
    }

  %>
        </table>
        <p align="center">
        <input type="button" onclick="document.location='techdashboard.jsp'" class="button" name="dashboard" value="Dashboard">
        </p></div>
    </body>
</html>
