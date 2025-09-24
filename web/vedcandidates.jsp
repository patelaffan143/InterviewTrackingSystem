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
    <div class="header_fixed">
<table >
    <br>
<p align="center">  <input type="button" onclick="document.location='admindashboard.jsp'" class="button" name="dashboard" value="Dashboard">
    </p>
<tr class="success">
    <th rowspan="2">Candidate Id</th>
    <th rowspan="2">Candidate Name</th>
    <th rowspan="2">Email</th>
    <th rowspan="2">Mobile Number</th>
    <th rowspan="2">Aadhaar Number</th>
    <th colspan="2">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; SSC Details</th>
    <th colspan="3">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; HSC/Diploma Details</th>
    <th colspan="3">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Graduation</th>
    <th colspan="3"> Post Graduation</th>
    <th rowspan="2">Aptitude Percentage</th>
    <th rowspan="2">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Edit</th>
    <th rowspan="2">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Delete</th>
</tr>
<tr class="success">
    <th>Board/University</th>
    <th>Percentage</th>
    <th>HSC/Diploma</th>
    <th>Board/University</th>
    <th>Percentage</th>
    <th>Course Name</th>
    <th>Board/University</th>
    <th>Percentage</th>
    <th>Course Name</th>
    <th>Board/University</th>
    <th>Percentage</th>
</tr>

    </div>

<%
try
    {
        Class.forName("com.mysql.jdbc.Driver");
        Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/itsproject", "root","");
        Statement st=con.createStatement();
        int f=0;
        ResultSet rs=st.executeQuery("select * from candidate");
        while(rs.next())
        {
            int p=rs.getInt(1);
            out.println("<tr>");
            out.println("<td>"+p);
            out.println("<td>"+rs.getString(2));
            out.println("<td>"+rs.getString(3));
            out.println("<td>"+rs.getString(4));
            out.println("<td>"+rs.getString(5));
            out.println("<td>"+rs.getString(9));
            out.println("<td>"+rs.getDouble(10));
            out.println("<td>"+rs.getString(11));
            out.println("<td>"+rs.getString(12));
            out.println("<td>"+rs.getDouble(13));
            out.println("<td>"+rs.getString(14));
            out.println("<td>"+rs.getString(15));
            out.println("<td>"+rs.getDouble(16));
            out.println("<td>"+rs.getString(17));
            out.println("<td>"+rs.getString(18));
            out.println("<td>"+rs.getDouble(19));
            out.println("<td>"+rs.getDouble(20));
            out.println("<td><a class='status delivered' href=ecandidate.jsp?id="+p+">&nbsp;&nbsp;&nbsp;&nbsp;Edit&nbsp;&nbsp;&nbsp;&nbsp;</a>");
            out.println("<td><a class='status cancelled' href=delcandidate.jsp?id="+p+">&nbsp;&nbsp;Delete&nbsp;&nbsp;</a>");
       
        }
    }
    catch(Exception e)
    {
        
    }
%>
    </table>
    
</body>
</html>