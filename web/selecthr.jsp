<%-- 
    Document   : selecttech
    Created on : 20 Feb, 2023, 4:53:39 PM
    Author     : 91982
--%>

<%@page import="java.sql.*" contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Interview Tracking System</title>
        <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/css/bootstrap.min.css">
        <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.6.1/jquery.min.js"></script>
        <script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/js/bootstrap.min.js"></script>
        <style>
            .button 
            {
                width: 130px;
                padding-top: 10px;
                padding-bottom: 10px;
                text-align: center;
                color: #000;
                text-transform: uppercase;
                font-weight: 300;
                font-weight: bold;
                cursor: pointer;
                display: inline-block;
            }

            .button-1 
            {
                  background-color: transparent;
                  border: 3px solid #00d7c3;
                  border-radius: 50px;
                  -webkit-transition: all .15s ease-in-out;
                  transition: all .15s ease-in-out;
                  color: #fff;
            }
            .button-1:hover 
            {
                  box-shadow: 0 0 10px 0 #a3297a inset, 0 0 20px 2px #a3297a;
                  border: 3px solid #a3297a;
            }
            b{
            /*text-shadow: 0 0 6px #fff, 0 0 8px #fff;*/
          }
            .wrapper{
               padding: 10px;
              background-color: rgba(0, 0, 0, 0.20);
            }
            body{
                background: linear-gradient(125deg,#00d7c3,#e91e63,#00d7c3,#03a9f4);
               
               
            }
            
        </style>
        
    </head>
    <body>
        <%!
            String cname;
            String emailid;
            String mobno;
            String adhno;
            int cid;
         %>
        <%
                      try
                      {
                        cid=Integer.parseInt(request.getParameter("id"));
                        //out.println(cid);
                        Class.forName("com.mysql.jdbc.Driver");
                        Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/itsproject","root","");
                        Statement st=con.createStatement();
                        ResultSet rs=st.executeQuery("select cid,cname,email,mobileno,ano from candidate where cid="+cid+"");
                        rs.next();
                            cid=rs.getInt(1);
                            cname=rs.getString(2);
                            emailid=rs.getString(3);
                            mobno=rs.getString(4);
                            adhno=rs.getString(5);
                           
                      }
                      catch(Exception e)
                      {
                          out.println(e);
                      }
        
            %>
            
  <div class="container-fluid">
      <div class="row">
            
     <div class="col-lg-6">
      <h2 align="center"><font color="#a3297a" size="5"><b></b></font></h2>
      
        <form action="hralot.jsp" >
            <div class="row">
              <div class="col-lg-2"></div>
              <div class="col-lg-4"><font color="#fff" size="4"><b>Candidate Details:</b></font><font color="#ff0000" size="4"><sup>*</sup></font></div>
            </div>
            <br>
            <div class="row">
              <div class="col-lg-2"></div>
              <div class="col-lg-3"><font color="#fff" size="3"><b>Candidate ID</b></font></div>
              <div class="col-lg-5"><input type="text" name="txtid"  class="form-control" value="<%=cid%>" readonly></div>
            </div>
            <br>
            <div class="row">
              <div class="col-lg-2"></div>
              <div class="col-lg-3"><font color="#fff" size="3"><b>Name</b></font></div>
              <div class="col-lg-5"><input type="text" name="txtname"  class="form-control" value="<%=cname%>" readonly></div>
            </div>
            <br>
            <div class="row">
              <div class="col-lg-2"></div>
              <div class="col-lg-3"><font color="#fff" size="3"><b>Email ID</b></font></div>
              <div class="col-lg-5"><input type="Email" id="" name="txtemail" class="form-control" value="<%=emailid%>" readonly></div>
            </div>
            <br>
            <div class="row">
              <div class="col-lg-2"></div>
              <div class="col-lg-3"><font color="#fff" size="3"><b>Mobile Number</b></font></div>
              <div class="col-lg-5"><input type="text" name="txtmobileno" class="form-control" value="<%=mobno%>" readonly></div>
            </div>
            <br>
            <div class="row">
              <div class="col-lg-2"></div>
              <div class="col-lg-3"><font color="#fff" size="3"><b>Aadhaar Number</b></font></div>
              <div class="col-lg-5"><input type="text" name="txtadhno" class="form-control" value="<%=adhno%>" readonly></div>
            </div>
            
            
            
            <br>
            <div class="row">
              <div class="col-lg-2"></div>
              <div class="col-lg-3"><font color="#fff" size="3"><b>Select Technical</b></font></div>
              <div class="col-lg-5">
                  <%
                      try
                      {
                        
                        Class.forName("com.mysql.jdbc.Driver");
                        Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/itsproject","root","");
                        Statement st=con.createStatement();
                        ResultSet rs=st.executeQuery("select distinct(hrname) from hrreg");
                        out.println("<select name=thname class=form-control> ");
                        while(rs.next())
                        {
                            out.println("<option >"+rs.getString(1)+"</option>");
                        }
                        out.println("</select>");
                      }
                      catch(Exception e)
                      {
                          out.println(e);
                      }
        
                    %>
              </div>
            </div>
              <br>
            <div class="row">
              <div class="col-lg-2"></div>
              <div class="col-lg-3"><font color="#fff" size="3"><b>Date</b></font></div>
              <div class="col-lg-5"><input type="date" name="txtd" class="form-control"></div>
            </div>
            
            <br>
            <div class="row">
              <div class="col-lg-4"></div>
              <div class="col-lg-3"><input type="submit" class="button button-1 btn-lg " value="submit"><!--<a href="techalot.jsp?id=<%=cid%>" class="button button-1 btn-lg">Submit</a>-->&nbsp;&nbsp;</div>
               <div class="col-lg-4"><input type="button" onclick="document.location='admindashboard.jsp'" class="button button-1 btn-sm " name="dashboard" value="Dashboard"></div>
            </div>
        </form>
     </div>
               <div class="col-lg-4"><br>
                <img src="logo.png" width="500" height="500" ALT="align box" ALIGN=CENTER>
            </div>

  </div>
      </div>
</body>s
</html>
