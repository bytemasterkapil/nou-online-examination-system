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
  <div class="container">
      <jsp:include page="header.jsp"/>
      
      
    <section class="main">
      
              <h2 style="text-align: center;color: #8B0000;">Notice Board</h2>
              <table style="margin: 0 auto">
 <thead>
    <tr>
     
      <th>News TExt</th>
      <th>Posted date</th>
     

    </tr>
 </thead>
 
 <tbody>
     <%
     DbManager db=new DbManager();
     ResultSet rs=db.select("select * from news");
     while(rs.next()){
     %>
     
     
     <tr>
         
         <td><%=rs.getString("newstext")%></td>
         <td><%=rs.getString("posteddate")%></td>
     
     
     </tr> 
    
<%

     }
%>
 </tbody>
</table>

  
        
        
        
    </section>
  </div>
</body>
</html>


<%

    }

%>