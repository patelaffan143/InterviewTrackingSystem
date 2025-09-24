<%-- 
    Document   : admindashboard
    Created on : 13 Feb, 2023, 9:14:20 AM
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
<body >
    <%
    String p=(String) session.getAttribute("aname");
    out.println("<br><h1 align=center><b>Admin Dashboard</b></h1>");
    out.println("<p align=center><font color=#ffcc00 size=4>Welcome&nbsp;"+p+"</font></p>");
    
 %>
 <div class="container">
     <p align="right">  <a href="asignout.jsp"  class="btn btn-primary btn-sm"><font size="3">&nbsp;&nbsp;&nbsp;Signout&nbsp;&nbsp;&nbsp;</a></p>
     <div class="form-group">
    <table class="table table-hover" align="center">

        <tr class="info">
        
        <td><a href="candidate.html"><font color="#b300b3" size="3">Add Candidate</font></a></td>
        </tr>
       <tr class="success">
            <td><a href="vedcandidates.jsp"><font color="#b300b3" size="3">View/Edit/Delete Candidate</font></a></td>
        </tr>
        <tr class="danger">
           
            <td><a href="scandidates.jsp"><font color="#b300b3" size="3">Search Candidate By Name</font></a></td>
        </tr>
        <tr class="info">
            <td><a href="techschedule.jsp"><font color="#b300b3" size="3">Schedule For Technical Round</font></a></td>
        </tr>
        <tr class="success">
            <td><a href="hrschedule.jsp"><font color="#b300b3" size="3">Schedule For HR Round</font></a></td>
        </tr>
        <tr class="danger">
            <td><a href="arcandidatetechrep.jsp"><font color="#b300b3" size="3">Approved/Rejected/Pending Candidate By Technical Report</font></a></td>
        </tr>
        <tr class="info">
            <td><a href="arcandidatehrrep.jsp"><font color="#b300b3" size="3">Approved/Rejected/Pending Candidate By HR Report</font></a></td>
        </tr>
        <tr class="success">
            <td><a href="techscandidaterep.jsp"><font color="#b300b3" size="3">Technical Selected Candidate Report</font></a></td>
        </tr>
        <tr class="danger">
            <td><a href="techwiserep.jsp"><font color="#b300b3" size="3">Technical Name Wise Report</font></a></td>
        </tr>
        <tr class="info">
            <td><a href="hrwiserep.jsp"><font color="#b300b3" size="3">HR Name Wise Report</font></a></td>
        </tr>
        <tr class="success">
            <td><a href="fscandidaterep.jsp"><font color="#b300b3" size="3">Final Selected Candidate Report</font></a></td>
        </tr>
        <tr class="danger">
            <td><a href="viewtechfb.jsp"><font color="#b300b3" size="3">View Technical Feedback</font></a></td>
        </tr>
        <tr class="info">
            <td><a href="viewhrfb.jsp"><font color="#b300b3" size="3">View HR Feedback</font></a></td>
        </tr>
        
        
    </table>
     </div>
 </div>
</body>
</html>


