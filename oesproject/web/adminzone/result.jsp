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
         table {
 width: 75%;
 border-collapse: collapse;

}

th, td {
 border: 1px solid black;
 padding: 8px;
 text-align: left;
}

th {
 background-color: #8B0000;
 color: #fff
}

tr:nth-child(even) {
 background-color: #f2f2f2;
}

tr:hover {
 background-color: #ddd;
}
.delbt{
    color: #fff;
    background: red;
    width: 100%
}

@media screen and (max-width: 600px) {
            table, th, td {
                width: 100%;
                display: block;
                text-align: left;
            }

            th, td {
                padding: 8px;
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
        
       
        <h2 style="text-align: center;color: #8B0000;">Result</h2>
        <br>
        <table style="margin: 0 auto">
 <thead>
    <tr>
     
      <th>Id</th>
      <th>Roll No</th>
      <th>Course Name</th>
      <th>Total mark</th>
      <th>Obtained Mark</th>
      <th>Exam Date</th>

    </tr>
 </thead>
 
 <tbody>
     
  <%
                        
                        DbManager dm=new DbManager();
               
                        String query="select * from result ";
                        ResultSet rs=dm.select(query);
                        while(rs.next())
                        {
                            %>
                            <tr>
                                <td><%=rs.getString("id")%></td>
                                <td><%=rs.getString("rollno")%></td>
                                <td><%=rs.getString("coursename")%></td>
                                <td><%=rs.getString("totalmark")%></td>
                                <td><%=rs.getString("getmark")%></td>
                                <td><%=rs.getString("examdate")%></td>
                            
                            </tr>
                        <% } %>   
     
     
     
 </tbody>
</table>
       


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