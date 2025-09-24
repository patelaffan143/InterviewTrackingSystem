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
        <div class="header_fixed">
 <form action="techwiserep.jsp">
     <h2><p align="center"><font color="#99004d"><b>Technical Name Wise Report</b></font></p></h2>
     <br><br>
            <div class="form-group">
            
            <div class="row">
                <div class="col-lg-1"></div>
                
                <div class="col-lg-3">
                    <font size="4" color="#99004d"><b>Choose Technical Name:</b></font>
                </div>
             
            
                
                <div class="col-lg-3">
                    
                    <%
                        Class.forName("com.mysql.jdbc.Driver");
                        Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/itsproject","root","");
                        Statement st=con.createStatement();
                        ResultSet rs=st.executeQuery("select distinct(techname) from techreg");
                        out.println("<select name=tname class=form-control> ");
                        out.print("<option value=none selected disabled hidden>Select an Option</option>");
                        while(rs.next())
                        {
                            out.println("<option >"+rs.getString(1)+"</option>");
                        }
                        out.println("</select>");
        
                    %>
                </div>
                <div class="col-lg-1"><input type="submit" class="button btn-lg" value="Search"></div>
                <div class="col-lg-2"><input type="button" onclick="document.location='admindashboard.jsp'" class="button" name="dashboard" value="Dashboard">
	        </div>
            </div>
            </div>
                  
        </form>
       <div class="header_fixed">
        <table >
            
            <tr>
                <th>Candidate Id</th>
                <th>Candidate Name</th>
                <th>Email ID</th>
                <th>Mobile Number</th>
                <th>Aadhaar Number</th>
                <th>Status</th>
            </tr>
  <%
  try
    {
        Connection con1=DriverManager.getConnection("jdbc:mysql://localhost:3306/itsproject","root","");
        Statement st1=con1.createStatement();
        String aa="'"+request.getParameter("tname")+"'";
        
        String q="select * from techaloted where techname="+aa+" ";
        ResultSet rs1=st1.executeQuery(q);
        while(rs1.next())
        {
          out.println("<tr>");
          out.println("<td>"+rs1.getInt(2));
          out.println("<td>"+rs1.getString(3));
          out.println("<td>"+rs1.getString(4));
          out.println("<td>"+rs1.getString(5));
          out.println("<td>"+rs1.getString(6));
            int s=rs1.getInt(9);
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
        
        rs1.close();
        st1.close();
        con1.close();
                
    }
    
     catch(Exception e){
        out.println(e);
    }

  %>
        </table><br><br>
        </div>
    </body>
</html>
