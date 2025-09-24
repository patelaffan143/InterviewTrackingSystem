<%@page contentType="text/html" pageEncoding="UTF-8" import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Interview Tracking System</title>
  <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/css/bootstrap.min.css">
  <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.6.1/jquery.min.js"></script>
  <script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/js/bootstrap.min.js"></script>
  
  <style type="text/css">
    body
    {
        background-image:url(ad20.jpg);
        background-size:cover;
    }
    .btn:hover 
  {
        box-shadow: 0 0 10px 0 #9445b2 inset, 0 0 20px 2px #9445b2;
        border: 3px solid #9445b2;
  }
  .btn{
                    font-weight: 400;
                    font-weight: bold;
                    width: 130px;
                    background: #f2f2f2;
                    background: -webkit-linear-gradient(left, #9445b2,#fa4299);
                    border-radius: 50px;
             }
  b{
  text-shadow: 0 0 6px #fff, 0 0 8px #fff;
}
.wrapper{
   padding: 10px;
  background-color: rgba(0, 0, 0, 0.20);
}
  </style>
  
</head>
<body>
<%
    int cid=Integer.parseInt(request.getParameter("id"));
%>
<%!
    String name;
    String email;
    String mno;
    String ano;
    String add;
    String gen;
    String dob;
    String sscuni;
    double sscper;
    String hscdip;
    String hduni;
    double hdper;
    String gcname;
    String guni;
    double gper;
    String pcname;
    String puni;
    double pper;
    double aptip;
    
    
%>

  <div class="container-fluid">
      <h2 align="center"><font color="#a3297a" size="5"><b>Update Candidate Details</b></font></h2>
      <br>
        <form action="ecandidateinsert.jsp">
            <div class="row">
              <div class="col-lg-1"></div>
              <div class="col-lg-3"><font color="#a3297a" size="3"><b>Candidate ID</b></font></div>
              <div class="col-lg-3"><input type="text" name="txtcid" value="<%=cid%>" class="form-control"></div>
              
            </div>
<%
    //cid="'"+cid+"'";
try
    {
        Class.forName("com.mysql.jdbc.Driver");
        Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/itsproject", "root","");
        Statement st=con.createStatement();
        int f=0;
        ResultSet rs=st.executeQuery("select * from candidate where cid="+cid+"");
        rs.next();
           
            name=rs.getString(2);
            email=rs.getString(3);
            mno=rs.getString(4);
            ano=rs.getString(5);
            add=rs.getString(6);
            gen=rs.getString(7);
            dob=rs.getString(8);
            sscuni=rs.getString(9);
            sscper=rs.getDouble(10);
            hscdip=rs.getString(11);
            hduni=rs.getString(12);
            hdper=rs.getDouble(13);
            gcname=rs.getString(14);
            guni=rs.getString(15);
            gper=rs.getDouble(16);
            pcname=rs.getString(17);
            puni=rs.getString(18);
            pper=rs.getDouble(19);
            aptip=rs.getDouble(20);
            
        
    }
    catch(Exception e)
    {
        
    }
%>
            <div class="row">
              <div class="col-lg-1"></div>
              <div class="col-lg-3"><font color="#a3297a" size="4"><b>Full Name:</b></font><font color="#ff0000" size="4"><sup>*</sup></font></div>
            </div>
            <div class="row">
              <div class="col-lg-1"></div>
              <div class="col-lg-3"><font color="#a3297a" size="3"><b>First Name</b></font></div>
              <div class="col-lg-3"><font color="#a3297a" size="3"><b>Middel Name</b></font></div>
              <div class="col-lg-3"><font color="#a3297a" size="3"><b>Last Name</b></font></div>
            </div>
            <div class="row">
              <div class="col-lg-1"></div>
              <div class="col-lg-9"><input type="text" name="txtname" placeholder="Enter Fullname" class="form-control" value="<%=name%>"><p id="name"></p></div>
              <div class="col-lg-3"></div>
            </div>
            <div class="row">
              <div class="col-lg-1"></div>
              <div class="col-lg-3"><font color="#a3297a" size="3"><b>Email ID</b></font></div>
              <div class="col-lg-3"><font color="#a3297a" size="3"><b>Mobile Number</b></font></div>
              <div class="col-lg-3"><font color="#a3297a" size="3"><b>Aadhaar Number</b></font><font color="#ff0000" size="4"><sup>*</sup></font></div>
            </div>
            <div class="row">
              <div class="col-lg-1"></div>
              <div class="col-lg-3"><input type="Email" name="txtemail" placeholder="Enter Email ID" class="form-control" value="<%=email%>"><p id="email" required></p></div>
              <div class="col-lg-3"><input type="text" name="txtmobileno" placeholder="Enter Mobile Number" class="form-control" value="<%=mno%>" pattern="[6789][]0-9]{9}" title="please Enter valid phone Number"><p id="mobileno"></p></div>
              <div class="col-lg-3"><input type="text" name="txtadhno" placeholder="Enter Aadhaar Number" class="form-control" value="<%=ano%>"><p id="Aadhaarno"></p></div>
            </div>
            <div class="row">
              <div class="col-lg-1"></div>
              <div class="col-lg-3"><font color="#a3297a" size="3"><b>Address</b></font><font color="#ff0000" size="4"><sup>*</sup></font></div>
              <div class="col-lg-3"><font color="#a3297a" size="3"><b>Gender</b></font><font color="#ff0000" size="4"><sup>*</sup></font></div>
              <div class="col-lg-3"><font color="#a3297a" size="3"><b>Date of Birth</b></font><font color="#ff0000" size="4"><sup>*</sup></font></div>
            </div>
            <div class="row">
              <div class="col-lg-1"></div>
              <div class="col-lg-3"><textarea rows="2" cols="2" class="form-control" name="txtadd"><%=add%></textarea><p id="add"></p></div>
              <div class="col-lg-3">
                  <select class="form-control" name="gender" >
                    <option value="none" selected disabled hidden><%=gen%>Select an Option</option>
                    <option>Female</option>
                    <option>Male</option>
                    <option>Other</option>
                  </select>
                  <p id="gender"></p>
              </div>
              <div class="col-lg-3"><input type="Date" name="txtdob" class="form-control" value="<%=dob%>"><p id="dob"></p></div>
            </div>
            <div class="row">
              <div class="col-lg-1"></div>
              <div class="col-lg-3"><font color="#a3297a" size="4"><b>SSC Details:</b></font><font color="#ff0000" size="4"><sup>*</sup></font></div>
              <div class="col-lg-3"><font color="#a3297a" size="3"><b>Board/University</b></font><font color="#ff0000" size="4"><sup>*</sup></font></div>
              <div class="col-lg-3"><font color="#a3297a" size="3"><b>Percentage</b></font><font color="#ff0000" size="4"><sup>*</sup></font></div>
            </div>
            <div class="row">
              <div class="col-lg-1"></div>
              <div class="col-lg-3"></div>
              <div class="col-lg-3"><input type="text" name="txtuni" class="form-control" value="<%=sscuni%>" placeholder="Enter Board/University" class="form-control"><p id="university"></p></div>
            <div class="col-lg-3"><input type="text" name="txtper" placeholder="Enter Percentage" value="<%=sscper%>" class="form-control"><p id="Percentage"></p></div>
            </div>
            <div class="row">
              <div class="col-lg-1"></div>
              <div class="col-lg-3"><font color="#a3297a" size="4"><b>HSC/Diploma Details:</b></font><font color="#ff0000" size="4"><sup>*</sup></font></div>
            </div>
            <div class="row">
              <div class="col-lg-1"></div>
              <div class="col-lg-3"><font color="#a3297a" size="3"><b>Select HSC/Diploma</b></font><font color="#ff0000" size="4"><sup>*</sup></font></div>
              <div class="col-lg-3"><font color="#a3297a" size="3"><b>Board/University</b></font><font color="#ff0000" size="4"><sup>*</sup></font></div>
              <div class="col-lg-3"><font color="#a3297a" size="3"><b>Percentage</b></font><font color="#ff0000" size="4"><sup>*</sup></font></div>
            </div>
            <div class="row">
              <div class="col-lg-1"></div>
              <div class="col-lg-3">
                <select class="form-control" name="hscdip" >
                    <option value="none" selected disabled hidden><%=hscdip%>Select an Option</option>
                    <option>HSC</option>
                    <!--<option>Diploma</option>-->
                    <option>Diploma in Computer Science Engineering</option>
                    <option>Diploma in Electronics and Communication Engineering</option>
                    <option>Diploma in Mechanical Engineering</option>
                    <option>Diploma in Electrical Engineering</option>
                    <option>Diploma in Civil Engineering</option>
                    <option>Other</option>
                  </select>
                  <p id="hscdiplo"></p>
              </div>
              <div class="col-lg-3"><input type="text" name="txtunihd" class="form-control" value="<%=hduni%>" placeholder="Enter Board/University" class="form-control"><p id="universityhd"></p></div>
            <div class="col-lg-3"><input type="text" name="txtperhd" placeholder="Enter Percentage" value="<%=hdper%>" class="form-control"><p id="Percentagehd"></p></div>
            </div>
            <div class="row">
              <div class="col-lg-1"></div>
              <div class="col-lg-3"><font color="#a3297a" size="4"><b>Graduation:</b></font><font color="#ff0000" size="4"><sup>*</sup></font></div>
            </div>
            <div class="row">
              <div class="col-lg-1"></div>
              <div class="col-lg-3"><font color="#a3297a" size="3"><b>Course Name</b></font><font color="#ff0000" size="4"><sup>*</sup></font></div>
              <div class="col-lg-3"><font color="#a3297a" size="3"><b>Board/University</b></font><font color="#ff0000" size="4"><sup>*</sup></font></div>
              <div class="col-lg-3"><font color="#a3297a" size="3"><b>Percentage</b></font><font color="#ff0000" size="4"><sup>*</sup></font></div>
            </div>
            <div class="row">
              <div class="col-lg-1"></div>
              <div class="col-lg-3">
                <select class="form-control" name="coursename" >
                    <option value="none" selected disabled hidden><%=gcname%>Select an Option</option>
                    <option>BCA- Bachelor of Computer Applications</option>
                    <option>BA- Bachelor of Arts</option>
                    <option>BBA- Bachelor of Business Administration</option>
                    <option>BSC- Bachelor of Science</option>
                    <option>B.Com- Bachelor of Commerce</option>
                    <option>BCS- Bachelor of Computer Science</option>
                    <option>B.Tech- Civil Engineering</option>
                    <option>B.Tech- Computer Science and Engineering</option>
                    <option>B.Tech- Electrical and Electronics Engineering</option>
                    <option>B.Tech- Mechanical Engineering</option>
                    <option>B.Tech- Electronics & Communication</option>
                    <option>B.E- Civil Engineering</option>
                    <option>B.E- Computer Science </option>
                    <option>B.E- Electrical and Electronics Engineering</option>
                    <option>B.E- Mechanical Engineering</option>
                    <option>Other</option>
                  </select>
                  <p id="course"></p>
              </div>
              <div class="col-lg-3"><input type="text" name="txtunig" class="form-control" value="<%=guni%>" placeholder="Enter Board/University" class="form-control"><p id="universityg"></p></div>
            <div class="col-lg-3"><input type="text" name="txtperg" placeholder="Enter Percentage" value="<%=gper%>" class="form-control"><p id="Percentageg"></p></div>
            </div>
            <div class="row">
              <div class="col-lg-1"></div>
              <div class="col-lg-3"><font color="#a3297a" size="4"><b>Post Graduation:</b></font></div>
            </div>
            <div class="row">
              <div class="col-lg-1"></div>
              <div class="col-lg-3"><font color="#a3297a" size="3"><b>Course Name</b></font><font color="#ff0000" size="4"></font></div>
              <div class="col-lg-3"><font color="#a3297a" size="3"><b>Board/University</b></font><font color="#ff0000" size="4"></font></div>
              <div class="col-lg-3"><font color="#a3297a" size="3"><b>Percentage</b></font><font color="#ff0000" size="4"></font></div>
            </div>
            <div class="row">
              <div class="col-lg-1"></div>
              <div class="col-lg-3">
                <select class="form-control" name="coursenamep" >
                    <option value="none" selected disabled hidden><%=pcname%>Select an Option</option>
                    <option>MCA- Master of Computer Applications</option>
                    <option>MA- Master of Arts</option>
                    <option>MBA- Master of Business Administration</option>
                    <option>MSC- Master of Science</option>
                    <option>M.Com- Master of Commerce</option>
                    <option>MCS- Master of Computer Science</option>
                    <option>M.Tech- Civil Engineering</option>
                    <option>M.Tech- Computer Science and Engineering</option>
                    <option>M.Tech- Electrical and Electronics Engineering</option>
                    <option>M.Tech- Mechanical Engineering</option>
                    <option>M.Tech- Electronics & Communication</option>
                    <option>M.E- Civil Engineering</option>
                    <option>M.E- Computer Science </option>
                    <option>M.E- Electrical and Electronics Engineering</option>
                    <option>M.E- Mechanical Engineering</option>
                    <option>Other</option>
                  </select>
                  <p id="coursep"></p>
              </div>
              <div class="col-lg-3"><input type="text" name="txtunip" class="form-control" value="<%=puni%>" placeholder="Enter Board/University" class="form-control"><p id="universityp"></p></div>
            <div class="col-lg-3"><input type="text" name="txtperp" placeholder="Enter Percentage" value="<%=pper%>" class="form-control"><p id="Percentagep"></p></div>
            </div>
            <div class="row">
              <div class="col-lg-1"></div>
              <div class="col-lg-3"><font color="#a3297a" size="4"><b>Aptitude Marks:</b></font><font color="#ff0000" size="4"><sup>*</sup></font></div>
              <div class="col-lg-3"><font color="#a3297a" size="3"><b>Percentage</b></font><font color="#ff0000" size="4"><sup>*</sup></font></div>
              <div class="col-lg-3"></div>
            </div>
            <div class="row">
              <div class="col-lg-1"></div>
              <div class="col-lg-3"></div>
              <div class="col-lg-3"><input type="text" name="txtperapty" value="<%=aptip%>" placeholder="Enter Percentage" class="form-control">  <p id="grade"></p></div>
            </div>
            

            <br>
            <div class="row">
              <div class="col-lg-4"></div>
              <div class="col-lg-3"><input type="submit" value="Submit" class="btn btn-primary btn-lg">&nbsp;&nbsp;<a href="admindashboard.jsp" class="btn btn-primary btn-lg ">Dashboard</a></div>
               <div class="col-lg-2"></div></div>
            </div>
        </form>
      </div>
</body>
</html>