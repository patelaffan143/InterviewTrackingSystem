<%-- 
    Document   : shibhirbookingrep
    Created on : 16 Jun, 2022, 9:14:19 AM
    Author     : Rajashri
--%>

<%@page contentType="text/html" pageEncoding="UTF-8" import="java.sql.*"%>
<%@page import="java.util.Date" %>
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
      String mydate;
  %>
  <%
    Date d=new Date();
    int dd=d.getDate();
    int mm=d.getMonth()+1  ;
    int yy=d.getYear()-100;
    String yyyy="20"+yy;
    mydate=dd+" - "+mm+" - "+yyyy;
    //out.println(mydate);
%>
        
        <div class="header_fixed">
        <table>
            <h2><p align="center"><font color="#99004d">Report for Approved/Rejected Candidates By Technical</p></h2>
            
            <p align="right" ><input type="button" onclick="document.location='admindashboard.jsp'" class="button" name="dashboard" value="Dashboard"></p>
            <tr>
                <th>Candidate Id</th>
                <th>Candidate Name</th>
                <th>Email ID</th>
                <th>Mobile Number</th>
                <th>Aadhaar Number</th>
                <th>Technical Name</th>
                <th>Status</th>
            </tr>
  <%
  try
    {
        Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/itsproject","root","");
        Statement st=con.createStatement();
        String q="select * from techaloted ";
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
            int s=rs.getInt(9);
             if(s==1)
             {
                 out.println("<td><font color=green>Approved</font>");
             }
             else if(s==2)
             {
                 out.println("<td><font color=red>Rejected</font>");
             }
             else
             {
                 out.println("<td><font color=#ffcc00>Pending</font>");
             }
            
        }
        rs.close();
        st.close();
        con.close();
                
    }catch(Exception e){
        out.println(e);
    }

  %>
        </table><br>
       
    </div>
        </body>
</html>
