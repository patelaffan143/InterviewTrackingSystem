<%-- 
    Document   : techalot
    Created on : 21 Feb, 2023, 2:50:08 PM
    Author     : 91982
--%>

<%@page contentType="text/html" pageEncoding="UTF-8" import="java.sql.*"%>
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
        <%!
            int cid;
        %>
        
        <%
            try
            {
                cid=Integer.parseInt(request.getParameter("txtid"));
                //int cid=Integer.parseInt(request.getParameter("id"));
                //out.println(cid);
                Class.forName("com.mysql.jdbc.Driver");
                Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/itsproject", "root","");
                Statement st=con.createStatement();
                String query="update candidate set cf=1 where cid="+cid+"";
                //out.println(query);
                st.executeUpdate(query);
                st.close();
                con.close();
                //response.sendRedirect("techschedule.jsp");
                
            }
            catch(Exception e)
            {
                out.println(e);
            }
          
         %>
         <%
            cid=Integer.parseInt(request.getParameter("txtid"));
            String name="'"+request.getParameter("txtname")+"'";
            //out.print(name);
            String eid="'"+request.getParameter("txtemail")+"'";
            String mobno="'"+request.getParameter("txtmobileno")+"'";
            String aano="'"+request.getParameter("txtadhno")+"'";
            String tname="'"+request.getParameter("thname")+"'";
            String td="'"+request.getParameter("txtd")+"'";
           
            try
            {
                Class.forName("com.mysql.jdbc.Driver");
                Connection con =DriverManager.getConnection("jdbc:mysql://localhost:3306/itsproject","root","");
                Statement st=con.createStatement();
                String q="insert into techaloted (cid,name,emailid,mobno,ano,techname,techdate) values("+cid+","+name+","+eid+","+mobno+","+aano+","+tname+","+td+")";
                st.executeUpdate(q);
                out.println("Record Saved");
                //out.println(q);
                st.close();
                con.close();
                response.sendRedirect("techschedule.jsp");
            }
            catch(Exception e)
                      {
                          out.println(e);
                      }
         %>
         
                    
        <h1></h1>
    </body>
</html>
