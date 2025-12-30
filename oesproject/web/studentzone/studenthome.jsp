<%-- 
    Document   : adminhome
    Created on : Sep 16, 2023, 2:38:09 PM
    Author     : kapil arya
--%>
<%@page import="java.sql.ResultSet"%>
<%@page import="dbpack.DbManager"%>
<%
    if(session.getAttribute("rollno")==null)
    
    {
        response.sendRedirect("login.jsp");
    
    
    
    }
    else
    {
     
 

%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <title>Student</title>
  <link rel="stylesheet" href="../css/student.css" type="text/css"/>
  <!-- Font Awesome Cdn Link -->
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css"/>
  <style>
      .main-top .profile{
  height:50px;
  width:100%;
  border:1px solid green;
  background-color:#FFFFFF;
  }

  .main-top .profile ul{
  text-decoration: none;
  color:#FFA700;
  }
  .main-top .profile ul li{
    text-decoration: none;
    display: inline;
/*    padding-right: 25px;
    padding-left: 12px;
    margin-right: 20px;
    margin-left: 12px;*/
    border-right:double red;
    font-size: 15px;

  }
  .main-top .profile ul li  img{
    border-radius: 50%;
    height: 30px;
    width: 30px;
    padding-top: 5px;
    
    
  }

  </style>
</head>
<body>
  <div class="container">
      <jsp:include page="header.jsp"/>
      
    <section class="main">
      <div class=main-top>
        <div class="profile">
            <%
            String rollno=session.getAttribute("rollno").toString();
            DbManager dm=new DbManager();
            ResultSet rs=dm.select("select * from studentinfo where rollno='"+rollno+"'");
            
            if(rs.next()){
                
              
                    
            %>
            
        <ul>
          
          <li style="color: #FF2907; margin-right: 20px;margin-left: 12px ;"><%=rs.getString("name")%></li><!--name-->
          <li><%=rs.getString("emailaddress")%></li><!--email-->
          <li style="margin-right: 20px;margin-left: 12px;">
              <img src="../image/student1.png" alt="profile avatar">
          </li>
          <li style="margin-right: 20px;
    margin-left: 12px;"><%=rs.getString("contactno")%></li><!--contactno-->
          <li style="margin-left: 12px"><%=rs.getString("program")%>   <%=rs.getString("branch")%></li><!--course name-->
        </ul>
            
                
         <%
            }%>


      </div>
      </div>
    </section>
  </div>
</body>
</html>


<%

    }

%>