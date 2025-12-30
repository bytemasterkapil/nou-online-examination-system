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
     <link rel="stylesheet" href="../css/qb.css" type="text/css">
     <style>
         @media screen and (max-width:780px){
         .content1{
             width: 100%;
         }
         .content1 .right-side {
             width: 70%;
         }
         .content1 .right-side form{
             width: 90%;
         }
         .content1 .right-side form .column select
         {
             width: 100%;
         }
         .content1 .right-side form .input-box textArea{
             width: 100%;
         }
         }
    
    @media screen and(max-width:710px){
        .right-side .input-box input,
        .right-side .input-box textarea ,.right-side .column select{
            display: none;
        }
    }
         
     </style>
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
       <div class="outer">
      <div class="content1">
        
        <div class="right-side">
          <div class="topic-text">Please add question</div>
          <form action="admincontroller.jsp" method="post">
            <input type="hidden" name="page" value="qb">
            

              <div class="column">
                <div class="selected">
                  <select name="coursename">
                      <%
                      DbManager dm=new DbManager();
                      ResultSet rs=dm.select("select * from course");
                      while(rs.next()){
                          
                      
                      %>
                      
                      
                    <option><%=rs.getString("coursename")%></option>
                    
                    
                    <%
                    }
                    %>
    
    
                  </select>
                </div>
              </div>
            
    


            
            <div class="input-box question-box">
              <textarea placeholder="Enter your Question" name="question"></textarea>
            </div>
            
            <div class="input-box question-box">
              <textarea placeholder="Enter First Option" name="opt1"></textarea>
            </div>

            <div class="input-box question-box">
              <textarea placeholder="Enter Second Option" name="opt2"></textarea>
            </div>

            <div class="input-box question-box">
              <textarea placeholder="Enter Third Option" name="opt3"></textarea>
            </div>
            <div class="input-box question-box">
              <textarea placeholder="Enter Fourth Option" name="opt4"></textarea>
            </div>

            <div class="input-box question-box">
              <textarea placeholder="Enter Correct Option" name="correct"></textarea>
            </div>
            <a href="viewqb.jsp">

            <div class="button">
              <input type="button" value="View Question" />
            </div>
            </a>
            <div class="button">
              <input type="submit" value="Add Now"/>
            </div>
          </form>
        </div>
      </div>
    </div>

 
        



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