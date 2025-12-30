<%-- 
    Document   : adminhome
    Created on : Sep 16, 2023, 2:38:09 PM
    Author     : kapil arya
--%>
<%@page import="java.sql.ResultSet"%>
<%@page import="dbpack.DbManager"%>
<%
    if(session.getAttribute("adminid")==null)
    
    {
        response.sendRedirect("../login.jsp");
    
    
    
    }
    else
    {
   
%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en" dir="ltr">
  <head>
    <meta charset="UTF-8" />
    <title>Admin | NOU</title>
    
    <!-- Boxicons CDN Link -->
    <link href="https://unpkg.com/boxicons@2.0.7/css/boxicons.min.css" rel="stylesheet" type="text/css"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
     <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css"/>
     <link rel="stylesheet" href="../css/admin.css" type="text/css">
     <style>
         @media screen and (max-width: 760px) {
             .main{
                 
                
                width:100%;
                font-size: 16px;
              
                
             }
             
             .main .main-skills{
                 
            display: block;     
                 
             }  
}
@media screen and (max-width: 580px){
    .main .main-skills .card{
        
        width: 130px;
        align-items:center;
        justify-content:center;
    }
    
    
}     </style>
  </head>
  <body>
      <jsp:include page="header.jsp"/>


    <section class="home-section">
      <nav>
        <div class="sidebar-button">
          <i class="bx bx-menu sidebarBtn"></i>
          <span class="dashboard">Admin Dashboard</span>
        </div>
        <div class="search-box">
          <input type="text" placeholder="Search..." />
          <i class="bx bx-search"></i>
        </div>
        <div class="profile-details">
          <img src="../image/k2.jpg" alt="" />
          <a 
              href="../first/index.jsp">
            <span class="admin_name">Kapil Arya</span>
          </a>
          
        </div>
      </nav>

      <div class="home-content"><!--This is the main content of page-->
        
        <section class="main">
      
      <div class="main-skills">
        <div class="card">
          <i>
            <img src="../image/5850276-removebg-preview.png" alt="" height="20" width="20">
          </i>
          <h3>Student</h3>
          <p>Join Over 5k Students.</p>
          <a href="student.jsp">
          <%
          DbManager dm=new DbManager();
          ResultSet rs=dm.select("select count(*) from studentinfo");
          while(rs.next()){
       
          %>
          
          
          
              <button><%=rs.getInt(1)%></button>
          
          <%
          }
          %>
        
        </a>
        </div>
        <div class="card">
          <i>
            <img src="../image/inquiry-icon-png-22-removebg-preview.png" alt="" height="20" width="20">
          </i>
          <h3>Enquiry</h3>
          <p>get the Enquiry.</p>
          <a href="enquiry.jsp">
              <%
              ResultSet rs1=dm.select("select count(*) from enquiry");
              while(rs1.next()){
              %>
              
              <button><%=rs1.getInt(1)%></button>
              <%
              }
              %>
          </a>
        </div>
        <div class="card">
          <i class="">
            <img src="../image/780575.png" alt="" height="18" width="18">
          </i>
          <h3>News&Event</h3>
          <p>Get the news&Event.</p>
          <a href="news.jsp">
              <%
              ResultSet rs2=dm.select("select count(*) from news");
              while(rs2.next()){
              %>
              <button><%=rs2.getInt(1)%></button>
              <%
              }
              %>
          </a>
        </div>
        <div class="card">
          <i class="">
            <img src="../image/5726144-removebg-preview.png" alt="" height="18" width="18">
          </i>
          <h3>Question bank</h3>
          <p>Get the question.</p>
          <a href="qb.jsp">
              <%
              ResultSet rs3=dm.select("select count(*) from qb");
              while(rs3.next()){
              %>
              
              <button><%=rs3.getInt(1)%></button>
              <%
              }
              %>
          </a>
        </div>
      </div>
     </section>
        



      </div>
    </section>

    
    <script>
      let sidebar = document.querySelector(".sidebar");
      let sidebarBtn = document.querySelector(".sidebarBtn");
      sidebarBtn.onclick = function () {
        sidebar.classList.toggle("active");
        if (sidebar.classList.contains("active")) {
          sidebarBtn.classList.replace("bx-menu", "bx-menu-alt-right");
        } else sidebarBtn.classList.replace("bx-menu-alt-right", "bx-menu");
      };
    </script>
    <script src="../js/admin.js"></script>
  </body>
</html>







<%

    }

%>