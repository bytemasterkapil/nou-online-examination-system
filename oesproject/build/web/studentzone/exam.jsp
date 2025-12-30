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
      .formexam {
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
select{
    width: 100%;
    padding: 10px;
    margin-bottom: 10px;
    border: 1px solid #ccc;
}


  </style>
</head>
<body>
  <div class="container">
      <jsp:include page="header.jsp"/>
      
    <section class="main">
      <h2 style="color: blue;text-align: center;">Examination module</h2>
      <br>
      
      <div class="formexam">
    
            <form method="post" action="studentcontroller.jsp" id="" onsubmit="">
      <input type="hidden" name="page" value="exam">
      
      <select name="coursename" class="form-control">
                            
          <%
                            DbManager dm=new DbManager();
                            ResultSet rs=dm.select("select * from course");
                            while(rs.next())
                            {
                                %>
                                
                                <option><%=rs.getString("coursename")%></option>
                                <% } %>
                                </select>
                                
                                <ul style="color:#FFA500" type="circle">
                                    <li>All Questions Are Compulsory</li>
                                     <li>Each Questions Carry 1 Mark </li>
                                      <li> No negative Marking</li>
                                </ul>
                                <br>
                                
                                
      <input type="submit" value="Start Exam">
    </form>
  </div>
      
      
      
        
        
    </section>
  </div>
</body>
</html>


<%

    }

%>