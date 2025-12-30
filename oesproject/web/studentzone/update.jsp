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
      <style>
        /* Import Google font - Poppins */
@import url("https://fonts.googleapis.com/css2?family=Poppins:wght@200;300;400;500;600;700&display=swap");

* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
  font-family: "Poppins", sans-serif;
}
.regouter {
  position: relative;
  max-width: 700px;
  width: 100%;
  background: #fff;
  padding: 25px;
  border-radius: 12px;
  box-shadow: 0 0 15px red;
  font-size:17px;
  
      
  
  
  
}
.regouter header {
  font-size: 1.2rem;
  color: #FFA500;
  font-weight: 500;
  
}
.regouter .form {
  margin-top: 30px;
}
.form .input-box {
  width: 100%;
  margin-top: 20px;
}
.input-box label {
  color: #333;
}
.form :where(.input-box input, .select-box) {
  position: relative;
  height: 50px;
  width: 100%;
  outline: none;
  font-size: 1rem;
  color: #707070;
  margin-top: 8px;
  border: 1px solid #ddd;
  border-radius: 6px;
  padding: 0 15px;
}
.input-box input:focus {
  box-shadow: 0 1px 0 rgba(0, 0, 0, 0.1);
}
.form .column {
  display: flex;
  column-gap: 15px;
}
.form .gender-box {
  margin-top: 20px;
  
}
.gender-box h3 {
  color: #333;
  font-size: 17px;
  font-weight: 400;
  margin-bottom: 8px;
  outline: none;
  
}
.form :where(.gender-option, .gender) {
  display: flex;
  align-items: center;
  column-gap: 50px;
  flex-wrap: wrap;
}
.form .gender {
  column-gap: 5px;
}
.gender input {
  accent-color: rgb(130, 106, 251);
}
.form :where(.gender input, .gender label) {
  cursor: pointer;
}
.gender label {
  color: #707070;
}
.address :where(input, .select-box) {
  margin-top: 15px;
}
.select-box select {
  height: 100%;
  width: 100%;
  outline: none;
  border: none;
  color: #707070;
  font-size: 1rem;
}
.form button {
  height: 55px;
  width: 100%;
  color: #fff;
  font-size: 1rem;
  font-weight: 400;
  margin-top: 30px;
  border: none;
  cursor: pointer;
  transition: all 0.2s ease;
  background: rgb(130, 106, 251);
  font-size: 1rem;
  border-radius: 10px;
  
 
}
.form button:hover {
  background: rgb(88, 56, 250);
}
/*Responsive*/
@media screen and (max-width: 500px) {
  .form .column {
    flex-wrap: wrap;
  }
  .form :where(.gender-option, .gender) {
    row-gap: 15px;
  }
}
.cen{
    
    width:100%;
    display:flex;
    justify-content-center;
    
}

      
  </style>
</head>
<body>
  <div class="container">
      <jsp:include page="header.jsp"/>
      
    <section class="main">
      <h2 style="color: #8B0000;">Update Your Profile</h2>
      
      <br>
      <div class="cen">
      <section class="regouter">
          
      
      <header>Updation form</header>
      
      
      <form action="studentcontroller.jsp" method="post" class="form" id="registration" >
        <%
      String rollno=request.getParameter("rollno");
      DbManager dm=new DbManager();
      ResultSet rs=dm.select("select * from studentinfo where rollno='"+rollno+"'");
      if(rs.next()){
      
      %>
        <input type="hidden" name="page" value="update">
        <div class="input-box">
          <label>Roll No</label>
          <input type="number" placeholder="Enter your Roll No" name="rollno" id="rollno" value="<%=rs.getString("rollno")%>" readonly/>
        </div>
        <div class="input-box">
          <label>Full Name</label>
          <input type="text" placeholder="Enter full name" name="name"  id="name" value="<%=rs.getString("name")%>" />
        </div>
        <div class="column">
        <div class="input-box">
          <label>Father Name</label>
          <input type="text" placeholder="Enter Father Name" name="fname" id="fname" value="<%=rs.getString("fname")%>" />
        </div>
        <div class="input-box">
          <label>Mother Name</label>
          <input type="text" placeholder="Enter Mother Name" name="mname" id="mname" value="<%=rs.getString("mname")%>"/>
        </div>
        </div>
        
        <div class="input-box address">
          <label>Address</label>
          <input type="text" placeholder="Enter address" name="address" id="address" value="<%=rs.getString("address")%>" />
          
        </div>

          <div class="column">
        <div class="input-box">
          <label>Phone Number</label>
          <input type="number" placeholder="Enter phone number" name="contactno" id="contactno" value="<%=rs.getString("contactno")%>"/>
        </div>

        <div class="input-box">
          <label>Email Address</label>
          <input type="text" placeholder="Enter email address" name="emailaddress" id="emailaddress" value="<%=rs.getString("emailaddress")%>" />
        </div>
        </div>

        
        
        
        <button type="submit">Update</button>
      <%
      }
      %>
      </form>
    </section>
      
      </div>
      
    </section>
  </div>
</body>
</html>


<%

    }

%>