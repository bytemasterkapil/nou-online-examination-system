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
 width: 97%;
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
          <h2 style="text-align: center;color:blue;">View Students</h2>
                    <table style="margin: 0 auto">
 <thead>
    <tr>
        <th>Roll no</th>
                            <th>Name</th>
                            <th>Father name</th>
                            <th>mother name</th>
                            <th>
                                Gender
                            </th>
                            <th>Address</th>
                            <th>Program</th>
                            <th>Branch</th>
                            <th>Year</th>
                            <th>Contact no</th>
                            <th>Email address</th>
                            <th>Reg date</th>



    </tr>
 </thead>
 
 <tbody>
    
    <%
    DbManager dm=new DbManager();
    ResultSet rs=dm.select("select * from studentinfo");
    while(rs.next()){
    
    
    %>
     
     <tr>
         <td><%=rs.getString("rollno")%></td>
                            <td><%=rs.getString("name")%></td>
                            <td><%=rs.getString("fname")%></td>
                            <td><%=rs.getString("mname")%></td>
                            <td><%=rs.getString("gender")%></td>
                            <td><%=rs.getString("address")%></td>
                            <td><%=rs.getString("program")%></td>
                            <td><%=rs.getString("branch")%></td>
                            <td><%=rs.getString("year")%></td>
                            <td><%=rs.getString("contactno")%></td>
                            <td><%=rs.getString("emailaddress")%></td>
                            <td><%=rs.getString("regdate")%></td>

        
     </tr> 
    <%
    }
    %>
    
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