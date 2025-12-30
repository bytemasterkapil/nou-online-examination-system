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
         .formnews {
  width: 500px;
  margin: 0 auto;
}

form {
  margin-top: 20px;
}

input {
  width: 100%;
  padding: 10px;
  margin-bottom: 10px;
  border: 1px solid #ccc;
}

input[type="submit"] {
  background-color: #000;
  color: #fff;
  cursor: pointer;
}


@media screen and (max-width:600px){
    .home-content .formnews{
        width: 50%;
        
    }
    
}
@media screen and (max-width:320px){
    .home-content .formnews input{
        font-size: 12px;
        
        
    }
    
}



table {
 width: 60%;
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
      <script>
          function validation(){
              var newstext=document.getElementById("newstext");
              if(newstext.value==""||newstext.value==null){
                  alert('please enter news');
                  newstext.focus();
                  
              }
              else{
                  document.getElementById("newsid").submit();
              }
          }
          document.querySelectorAll('tbody tr').forEach(row => {
 row.addEventListener('click', () => {
    const name = row.querySelector('td:nth-child(1)').textContent;
    const email = row.querySelector('td:nth-child(2)').textContent;
    const phone = row.querySelector('td:nth-child(3)').

      </script>
      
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
        <h2 style="text-align: center;color: #8B0000;">This is the news section</h2>
        <div class="formnews">
    
            <form method="post" action="admincontroller.jsp" id="newsid" onsubmit="event.preventDefault();validation();">
      <input type="hidden" name="page" value="news">
      <input type="text" name="newstext" placeholder="Please Enter News" id="newstext">
      <input type="submit" value="Add News">
    </form>
  </div>
        <br>
        <br>
        <table style="margin: 0 auto">
 <thead>
    <tr>
      <th>ID</th>
      <th>News TExt</th>
      <th>Posted date</th>
      <th>Delete</th>

    </tr>
 </thead>
 
 <tbody>
     
     <%
        DbManager dm=new DbManager();
        ResultSet rs=dm.select("select * from news");
        while(rs.next()){
     
        
     %>
     
     <tr>
         
         <td><%=rs.getString("id")%></td>
         <td><%=rs.getString("newstext")%></td>
         <td><%=rs.getString("posteddate")%></td>
         <td>
             <a href="delnews.jsp?id=<%=rs.getString("id")%>">
                 <button class="delbt">Delete</button>
             </a>
         </td>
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