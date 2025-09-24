<%-- 
    Document   : hrdashboard
    Created on : 13 Feb, 2023, 9:42:43 AM
    Author     : 91982
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
	<meta charset="utf-8">
	<meta name="viewport" content="width=device-width, initial-scale=1">
        <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/css/bootstrap.min.css">
        <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.6.3/jquery.min.js"></script>
        <script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/js/bootstrap.min.js"></script>
        <title>Interview Tracking System</title>
        <style>
             .btn{
                    background: #f2f2f2;
                    background: -webkit-linear-gradient(left, #9445b2,#fa4299);
                    border-radius: 50px;

             }
             body{
                 background-color:#008080;
             }
        </style>
</head>
<body>
    <%
    String p=(String) session.getAttribute("hrname");
    out.println("<h2 align=center><b>HR Dashboard</b></h2>");
    out.println("<p align=center><font color=#ffcc00 size=3>Welcome&nbsp;"+p+"</font></p>");
   %>
   
   
   <div class="container"> 
       <p align="right">  <a href="hrsignout.jsp"  class="btn btn-primary btn-sm"><font size="3">&nbsp;&nbsp;&nbsp;Signout&nbsp;&nbsp;&nbsp;</a></p>
   <table class="table table-hover">
        <tr class="info">
            <td><a href="hrarcandidate.jsp"><font color="#b300b3" size="3">Approve/Reject Candidates</font></a></td>
        </tr>
        <tr class="success">
            <td><a href="hracandidaterep.jsp"><font color="#b300b3" size="3">Approved Candidates Report</font></a></td>
        </tr>
        <tr class="danger">
            <td><a href="hrrcandidaterep.jsp"><font color="#b300b3" size="3">Rejected Candidates Report</font></a></td>
        </tr>
        <tr class="info">
            <td><a href="feedbackhr.jsp"><font color="#b300b3" size="3">Feedback</font></a></td>
        </tr>
        
    </table>
   </div>
   
</body>
</html>